open Ppxlib
open Ast_builder.Default
module List = ListLabels

let issues_url = "https://github.com/davesnx/html_of_jsx/issues"

(* Flags to control optimizations *)
let disable_static_optimization = ref false

exception Error of expression

let raise_errorf ~loc fmt =
  let open Ast_builder.Default in
  Printf.ksprintf
    (fun msg ->
      let expr =
        pexp_extension ~loc
          (Location.error_extensionf ~loc "[html_of_jsx] %s" msg)
      in
      raise (Error expr)
    )
    fmt

let rec unwrap_children ~f children = function
  | { pexp_desc = Pexp_construct ({ txt = Lident "[]"; _ }, None); _ } ->
      List.rev children
  | {
      pexp_desc =
        Pexp_construct
          ( { txt = Lident "::"; _ },
            Some { pexp_desc = Pexp_tuple [ child; next ]; _ }
          );
      _;
    } ->
      unwrap_children ~f (f child :: children) next
  | e ->
      raise_errorf ~loc:e.pexp_loc "children prop should be a list"

let is_jsx = function
  | { attr_name = { txt = "JSX"; _ }; _ } ->
      true
  | _ ->
      false

let has_jsx_attr attrs = List.exists ~f:is_jsx attrs

let is_element_application args =
  let has_unit =
    List.exists args ~f:(function
      | ( Nolabel,
          { pexp_desc = Pexp_construct ({ txt = Lident "()"; _ }, None); _ } )
        ->
          true
      | _ ->
          false
      )
  in
  let has_children =
    List.exists args ~f:(function
      | (Labelled "children" | Optional "children"), _ ->
          true
      | _ ->
          false
      )
  in
  has_unit && has_children

let rewrite_component ~loc tag args children =
  let component = pexp_ident ~loc tag in
  let props =
    match children with
    | None ->
        args
    | Some [ children ] ->
        (Labelled "children", children) :: args
    | Some children ->
        (Labelled "children", [%expr JSX.list [%e elist ~loc children]]) :: args
  in
  pexp_apply ~loc component props

let validate_attr ~loc id name =
  match Html.findByName id name with
  | Ok p ->
      p
  | Error `ElementNotFound ->
      raise_errorf ~loc
        {|HTML tag '%s' doesn't exist.

If this is not correct, please open an issue at %s|}
        id issues_url
  | Error (`AttributeNotFound suggestion) ->
      let suggestion =
        match suggestion with
        | Some suggestion ->
            Printf.sprintf "Hint: Maybe you mean '%s'?\n" suggestion
        | None ->
            ""
      in

      raise_errorf ~loc
        {|The attribute '%s' is not valid on a '%s' element.
%s
If this is not correct, please open an issue at %s.|}
        name id suggestion issues_url

let build_polyvariant_type ~loc options =
  let row_fields =
    List.map options ~f:(fun (opt : Html_attributes.polyvariant) ->
        {
          prf_desc = Rtag ({ loc; txt = opt.type_ }, true, []);
          prf_loc = loc;
          prf_attributes = [];
        }
    )
  in
  ptyp_variant ~loc row_fields Closed None

let add_attribute_type_constraint ~loc ~is_optional
    (type_ : Html_attributes.kind) value =
  match (type_, is_optional) with
  | String, true ->
      [%expr ([%e value] : string option)]
  | String, false ->
      [%expr ([%e value] : string)]
  | Int, false ->
      [%expr ([%e value] : int)]
  | Int, true ->
      [%expr ([%e value] : int option)]
  | Bool, false ->
      [%expr ([%e value] : bool)]
  | Bool, true ->
      [%expr ([%e value] : bool option)]
  | BooleanishString, false ->
      [%expr ([%e value] : bool)]
  | BooleanishString, true ->
      [%expr ([%e value] : bool option)]
  | Polyvariant options, false ->
      let poly_type = build_polyvariant_type ~loc options in
      pexp_constraint ~loc value poly_type
  | Polyvariant options, true ->
      let poly_type = build_polyvariant_type ~loc options in
      let option_type =
        ptyp_constr ~loc { loc; txt = Lident "option" } [ poly_type ]
      in
      pexp_constraint ~loc value option_type

let polyvariant_to_string_match ~loc options scrutinee =
  let poly_type = build_polyvariant_type ~loc options in
  let constrained = pexp_constraint ~loc scrutinee poly_type in
  let cases =
    List.map options ~f:(fun (opt : Html_attributes.polyvariant) ->
        case
          ~lhs:(ppat_variant ~loc opt.type_ None)
          ~guard:None ~rhs:(estring ~loc opt.jsxName)
    )
  in
  let match_expr = pexp_match ~loc constrained cases in
  {
    match_expr with
    pexp_attributes =
      {
        attr_name = { loc; txt = "warning" };
        attr_payload = PStr [ pstr_eval ~loc (estring ~loc "-8") [] ];
        attr_loc = loc;
      }
      :: match_expr.pexp_attributes;
  }

(* Returns an expression of type [attribute] when [is_optional] is false,
   and of type [attribute option] when [is_optional] is true. *)
let make_attribute ~loc ~is_optional ~prop attribute_name attribute_value =
  let open Html_attributes in
  match (prop, is_optional) with
  | Rich_attribute { type_ = String; _ }, false
  | Attribute { type_ = String; _ }, false ->
      [%expr [%e attribute_name], `String [%e attribute_value]]
  | Rich_attribute { type_ = String; _ }, true
  | Attribute { type_ = String; _ }, true ->
      [%expr
        Stdlib.Option.map
          (fun v -> ([%e attribute_name], `String v))
          [%e attribute_value]]
  | Rich_attribute { type_ = Int; _ }, false
  | Attribute { type_ = Int; _ }, false ->
      [%expr [%e attribute_name], `Int [%e attribute_value]]
  | Rich_attribute { type_ = Int; _ }, true | Attribute { type_ = Int; _ }, true
    ->
      [%expr
        Stdlib.Option.map
          (fun v -> ([%e attribute_name], `Int v))
          [%e attribute_value]]
  | Rich_attribute { type_ = Bool; _ }, false
  | Attribute { type_ = Bool; _ }, false ->
      [%expr [%e attribute_name], `Bool [%e attribute_value]]
  | Rich_attribute { type_ = Bool; _ }, true
  | Attribute { type_ = Bool; _ }, true ->
      [%expr
        Stdlib.Option.map
          (fun v -> ([%e attribute_name], `Bool v))
          [%e attribute_value]]
  (* BooleanishString needs to transform bool into string *)
  | Rich_attribute { type_ = BooleanishString; _ }, false
  | Attribute { type_ = BooleanishString; _ }, false ->
      [%expr
        [%e attribute_name], `String (Stdlib.Bool.to_string [%e attribute_value])]
  | Rich_attribute { type_ = BooleanishString; _ }, true
  | Attribute { type_ = BooleanishString; _ }, true ->
      [%expr
        Stdlib.Option.map
          (fun v -> ([%e attribute_name], `String (Stdlib.Bool.to_string v)))
          [%e attribute_value]]
  | Rich_attribute { type_ = Polyvariant options; _ }, false
  | Attribute { type_ = Polyvariant options; _ }, false ->
      let match_expr =
        polyvariant_to_string_match ~loc options attribute_value
      in
      [%expr [%e attribute_name], `String [%e match_expr]]
  | Rich_attribute { type_ = Polyvariant options; _ }, true
  | Attribute { type_ = Polyvariant options; _ }, true ->
      let match_expr = polyvariant_to_string_match ~loc options [%expr v] in
      [%expr
        Stdlib.Option.map
          (fun v -> ([%e attribute_name], `String [%e match_expr]))
          [%e attribute_value]]
  | Event _, false ->
      [%expr [%e attribute_name], `String [%e attribute_value]]
  | Event _, true ->
      [%expr
        Stdlib.Option.map
          (fun v -> ([%e attribute_name], `String v))
          [%e attribute_value]]

let is_optional = function Optional _ -> true | _ -> false

(* When [wrap_some] is true the resulting list has type [attribute option
   list] (optional attributes produce [None] when absent), so non-optional
   attributes are wrapped in [Some]. When false, the list is a plain
   [attribute list] with no wrapping and no runtime filtering. *)
let transform_labelled ~loc:_parentLoc ~tag_name ~wrap_some props
    (prop_label, value) =
  let loc = props.pexp_loc in
  match prop_label with
  | Nolabel ->
      props
  | Optional name | Labelled name ->
      let is_optional = is_optional prop_label in
      let attribute = validate_attr ~loc tag_name name in
      let attribute_type =
        match attribute with
        | Rich_attribute { type_; _ } ->
            type_
        | Attribute { type_; _ } ->
            type_
        | Event _ ->
            String
      in
      let attribute_name = Html.getName attribute in
      let attribute_name_expr = estring ~loc attribute_name in
      let attribute_value =
        add_attribute_type_constraint ~loc ~is_optional attribute_type value
      in
      let attribute_final =
        make_attribute ~loc ~is_optional ~prop:attribute attribute_name_expr
          attribute_value
      in
      let cell =
        if is_optional then
          (* Already an [attribute option] *)
          attribute_final
        else if wrap_some then
          [%expr Some [%e attribute_final]]
        else
          attribute_final
      in
      [%expr [%e cell] :: [%e props]]

let transform_attributes ~loc ~tag_name attrs =
  let has_optional =
    List.exists attrs ~f:(fun (label, _) -> is_optional label)
  in
  let attrs_expr =
    List.rev attrs
    |> List.fold_left
         ~f:(transform_labelled ~loc ~tag_name ~wrap_some:has_optional)
         ~init:[%expr []]
  in
  match attrs_expr with
  | [%expr []] ->
      [%expr []]
  | attrs_expr when has_optional ->
      (* Optional attributes are represented as [None] when absent, filter
         them out at runtime *)
      [%expr Stdlib.List.filter_map Stdlib.Fun.id [%e attrs_expr]]
  | attrs_expr ->
      attrs_expr

let default_buffer_size = 256
let buffer_var_name = "__html_buf"
let generated_var_prefix = "__html_v"
let var_counter = ref 0

let fresh_var ~loc () =
  incr var_counter;
  let name = Printf.sprintf "%s%d" generated_var_prefix !var_counter in
  (ppat_var ~loc { loc; txt = name }, pexp_ident ~loc { loc; txt = Lident name })

type binding = pattern * expression

let generate_dynamic_format_code ~loc ~buf_ident fmt args =
  let callback = [%expr JSX.escape [%e buf_ident]] in
  let base = [%expr Stdlib.Printf.ksprintf [%e callback] [%e fmt]] in
  pexp_apply ~loc base args

(* Buffer splicing: detect a child expression that is exactly the code shape
   this ppx generates for a dynamic element:

     let __html_v1 = <expr1> in
     ...
     JSX.writer <int> (fun __html_buf -> <ops>)

   When a parent element writes such a child with [JSX.write __html_buf child],
   the child's closure is called through one more indirection. Since every
   generated closure names its parameter [buffer_var_name], the parent can
   drop the [JSX.writer] wrapper and the [fun], move the child's bindings into
   its own let-chain at the child's position (so they still evaluate at the
   same point, in the same order) and splice <ops> into its own body: every
   reference to __html_buf inside <ops> then resolves to the parent's buffer.

   Returns [Some (estimated_size, bindings, ops)], or [None] when the
   expression is not exactly this generated shape. *)
let match_spliceable_buffer_expr (expr : expression) :
    (int * binding list * expression) option =
  let rec split_let_chain acc (e : expression) =
    match e.pexp_desc with
    | Pexp_let (Nonrecursive, [ { pvb_pat; pvb_expr; _ } ], body) ->
        split_let_chain ((pvb_pat, pvb_expr) :: acc) body
    | _ ->
        (List.rev acc, e)
  in
  let bindings, final = split_let_chain [] expr in
  let is_generated_binding ((pat : pattern), _) =
    match pat.ppat_desc with
    | Ppat_var { txt; _ } ->
        Stdlib.String.starts_with txt ~prefix:generated_var_prefix
    | _ ->
        false
  in
  if not (List.for_all bindings ~f:is_generated_binding) then
    None
  else
    match final.pexp_desc with
    | Pexp_apply
        ( {
            pexp_desc = Pexp_ident { txt = Ldot (Lident "JSX", "writer"); _ };
            _;
          },
          [
            ( Nolabel,
              { pexp_desc = Pexp_constant (Pconst_integer (size, None)); _ }
            );
            (Nolabel, closure);
          ]
        ) -> (
        match closure.pexp_desc with
        | Pexp_function
            ( [ { pparam_desc = Pparam_val (Nolabel, None, buf_pat); _ } ],
              None,
              Pfunction_body ops
            ) -> (
            match (int_of_string_opt size, buf_pat.ppat_desc) with
            | Some size, Ppat_var { txt = pat_name; _ }
              when String.equal pat_name buffer_var_name ->
                Some (size, bindings, ops)
            | _ ->
                None
          )
        | _ ->
            None
      )
    | _ ->
        None

let generate_part_code ~loc ~buf_ident part : binding list * expression =
  match part with
  | Static_analysis.Static_str s ->
      let s_expr = estring ~loc s in
      ([], [%expr Stdlib.Buffer.add_string [%e buf_ident] [%e s_expr]])
  | Static_analysis.Dynamic_string expr ->
      let pat, ident = fresh_var ~loc () in
      ([ (pat, expr) ], [%expr JSX.escape [%e buf_ident] [%e ident]])
  | Static_analysis.Dynamic_int expr ->
      (* Ints cannot produce escapable characters, skip JSX.escape *)
      let pat, ident = fresh_var ~loc () in
      ([ (pat, expr) ], [%expr JSX.write_int [%e buf_ident] [%e ident]])
  | Static_analysis.Dynamic_float expr ->
      (* Float.to_string cannot produce escapable characters, skip JSX.escape *)
      let pat, ident = fresh_var ~loc () in
      ( [ (pat, expr) ],
        [%expr
          Stdlib.Buffer.add_string [%e buf_ident]
            (Stdlib.Float.to_string [%e ident])]
      )
  | Static_analysis.Dynamic_format (fmt, args) ->
      let bindings, new_args =
        List.fold_left args ~init:([], [])
          ~f:(fun (bindings, new_args) (label, arg_expr) ->
            let pat, ident = fresh_var ~loc () in
            ((pat, arg_expr) :: bindings, (label, ident) :: new_args)
        )
      in
      ( List.rev bindings,
        generate_dynamic_format_code ~loc ~buf_ident fmt (List.rev new_args)
      )
  | Static_analysis.Dynamic_element expr -> (
      match match_spliceable_buffer_expr expr with
      | Some (_size, bindings, ops) ->
          (bindings, ops)
      | None ->
          let pat, ident = fresh_var ~loc () in
          ([ (pat, expr) ], [%expr JSX.write [%e buf_ident] [%e ident]])
    )

(* Extra buffer size gained by splicing children: a spliceable child
   contributes its own estimated size instead of the [reserved] bytes the
   caller already accounts for per dynamic part. *)
let extra_splice_size ~reserved parts =
  List.fold_left parts ~init:0 ~f:(fun acc part ->
      match part with
      | Static_analysis.Dynamic_element expr -> (
          match match_spliceable_buffer_expr expr with
          | Some (size, _bindings, _ops) ->
              acc + max 0 (size - reserved)
          | None ->
              acc
        )
      | _ ->
          acc
  )

let combine_codes codes =
  let bindings =
    List.fold_right codes ~init:[] ~f:(fun (b, _) acc -> b @ acc)
  in
  let ops = List.map ~f:snd codes in
  (bindings, ops)

let with_bindings ~loc bindings body =
  List.fold_right bindings ~init:body ~f:(fun (pat, expr) acc ->
      [%expr
        let [%p pat] = [%e expr] in
        [%e acc]]
  )

let inline_write ~loc out element =
  match match_spliceable_buffer_expr element with
  | Some (_, bindings, ops) ->
      let buf_pat = ppat_var ~loc { loc; txt = buffer_var_name } in
      with_bindings ~loc bindings
        [%expr
          let [%p buf_pat] = [%e out] in
          [%e ops]]
  | None -> (
      match Static_analysis.extract_jsx_unsafe_literal element with
      | Some html ->
          [%expr Stdlib.Buffer.add_string [%e out] [%e estring ~loc html]]
      | None ->
          [%expr JSX.write [%e out] [%e element]]
    )

let wrap_in_writer ~loc ~buf_pat ~bindings ~ops ~buffer_size_expr =
  let body =
    List.fold_right ops ~init:[%expr ()] ~f:(fun op acc ->
        [%expr
          [%e op];
          [%e acc]]
    )
  in
  let closure = pexp_fun ~loc Nolabel None buf_pat body in
  let writer_call = [%expr JSX.writer [%e buffer_size_expr] [%e closure]] in
  with_bindings ~loc bindings writer_call

let generate_buffer_code ~loc ~parts ~static_size ~dynamic_count =
  let buf_var = "__html_buf" in
  let buf_ident = pexp_ident ~loc { loc; txt = Lident buf_var } in
  let buf_pat = ppat_var ~loc { loc; txt = buf_var } in
  (* Estimate buffer size: static + 64 bytes per dynamic part, plus the
     estimated size of spliced children *)
  let estimated_size =
    static_size + (dynamic_count * 64) + extra_splice_size ~reserved:64 parts
  in
  let buffer_size =
    if estimated_size > 0 then
      estimated_size
    else
      default_buffer_size
  in
  let buffer_size_expr = eint ~loc buffer_size in
  let codes = List.map ~f:(generate_part_code ~loc ~buf_ident) parts in
  let bindings, ops = combine_codes codes in
  wrap_in_writer ~loc ~buf_pat ~bindings ~ops ~buffer_size_expr

type attrs_part =
  | Lit of string
  | Child of Static_analysis.static_part
  | Code of binding list * expression

let rec coalesce_attrs_parts = function
  | Lit a :: Lit b :: rest ->
      coalesce_attrs_parts (Lit (a ^ b) :: rest)
  | x :: rest ->
      x :: coalesce_attrs_parts rest
  | [] ->
      []

let generate_attrs_part ~loc ~buf_ident = function
  | Lit "" ->
      None
  | Lit s ->
      Some
        ([], [%expr Stdlib.Buffer.add_string [%e buf_ident] [%e estring ~loc s]])
  | Child part ->
      Some (generate_part_code ~loc ~buf_ident part)
  | Code (bindings, e) ->
      Some (bindings, e)

let attr_value_write_code ~loc ~buf_ident
    (info : Static_analysis.attr_render_info) value_expr =
  match info.kind with
  | Html_attributes.String ->
      [%expr JSX.escape [%e buf_ident] [%e value_expr]]
  | Html_attributes.Int ->
      [%expr JSX.write_int [%e buf_ident] [%e value_expr]]
  | Html_attributes.Bool | Html_attributes.BooleanishString ->
      [%expr
        Stdlib.Buffer.add_string [%e buf_ident]
          (Stdlib.Bool.to_string [%e value_expr])]
  | Html_attributes.Polyvariant options ->
      let match_expr = polyvariant_to_string_match ~loc options value_expr in
      [%expr Stdlib.Buffer.add_string [%e buf_ident] [%e match_expr]]

let attr_item_parts ~loc ~buf_ident (item : Static_analysis.attr_item) =
  let pat, ident = fresh_var ~loc () in
  match item with
  | Static_analysis.Static_item s ->
      [ Lit s ]
  | Static_analysis.Dynamic_item (info, expr) when info.is_boolean ->
      let html_name_expr = estring ~loc (" " ^ info.html_name) in
      [
        Code
          ( [ (pat, expr) ],
            [%expr
              if [%e ident] then
                Stdlib.Buffer.add_string [%e buf_ident] [%e html_name_expr]]
          );
      ]
  | Static_analysis.Dynamic_item (info, expr) ->
      [
        Lit (Printf.sprintf " %s=\"" info.html_name);
        Code ([ (pat, expr) ], attr_value_write_code ~loc ~buf_ident info ident);
        Lit "\"";
      ]
  | Static_analysis.Optional_item (info, expr) when info.is_boolean ->
      let html_name_expr = estring ~loc (" " ^ info.html_name) in
      [
        Code
          ( [ (pat, expr) ],
            [%expr
              match [%e ident] with
              | Some true ->
                  Stdlib.Buffer.add_string [%e buf_ident] [%e html_name_expr]
              | Some false | None ->
                  ()]
          );
      ]
  | Static_analysis.Optional_item (info, expr) ->
      let name_prefix_expr =
        estring ~loc (Printf.sprintf " %s=\"" info.html_name)
      in
      let value_write = attr_value_write_code ~loc ~buf_ident info [%expr v] in
      [
        Code
          ( [ (pat, expr) ],
            [%expr
              match [%e ident] with
              | Some v ->
                  Stdlib.Buffer.add_string [%e buf_ident] [%e name_prefix_expr];
                  [%e value_write];
                  Stdlib.Buffer.add_char [%e buf_ident] '"'
              | None ->
                  ()]
          );
      ]

let generate_attrs_code ~loc analysis =
  let tag_name, attr_items, children_parts, is_self_closing =
    match analysis with
    | Static_analysis.Dynamic_attrs_children
        { tag_name; attr_items; children_parts; is_self_closing } ->
        (tag_name, attr_items, children_parts, is_self_closing)
    | _ ->
        assert false
  in
  let buf_var = "__html_buf" in
  let buf_ident = pexp_ident ~loc { loc; txt = Lident buf_var } in
  let buf_pat = ppat_var ~loc { loc; txt = buf_var } in
  let static_children_size =
    List.fold_left children_parts ~init:0 ~f:(fun acc part ->
        match part with
        | Static_analysis.Static_str s ->
            acc + String.length s
        | _ ->
            acc
    )
  in
  let dynamic_children_count =
    List.fold_left children_parts ~init:0 ~f:(fun acc part ->
        match part with Static_analysis.Static_str _ -> acc | _ -> acc + 1
    )
  in
  let static_attrs_size =
    List.fold_left attr_items ~init:0 ~f:(fun acc item ->
        match item with
        | Static_analysis.Static_item s ->
            acc + String.length s
        | _ ->
            acc
    )
  in
  let dynamic_attrs_count =
    List.fold_left attr_items ~init:0 ~f:(fun acc item ->
        match item with Static_analysis.Static_item _ -> acc | _ -> acc + 1
    )
  in
  let static_size =
    String.length tag_name + static_attrs_size + static_children_size
    +
    if is_self_closing then
      4
    else
      5 + String.length tag_name
  in
  let estimated_size =
    static_size
    + ((dynamic_attrs_count + dynamic_children_count) * 64)
    + extra_splice_size ~reserved:64 children_parts
  in
  let buffer_size =
    if estimated_size > 0 then
      estimated_size
    else
      default_buffer_size
  in
  let buffer_size_expr = eint ~loc buffer_size in

  let attr_parts =
    List.concat_map ~f:(attr_item_parts ~loc ~buf_ident) attr_items
  in
  let children_as_parts =
    List.map children_parts ~f:(function
      | Static_analysis.Static_str s ->
          Lit s
      | other ->
          Child other
      )
  in
  let all_parts =
    Lit (Static_analysis.maybe_add_doctype tag_name ("<" ^ tag_name))
    :: attr_parts
    @ [
        Lit
          ( if is_self_closing then
              " />"
            else
              ">"
          );
      ]
    @
    if is_self_closing then
      []
    else
      children_as_parts @ [ Lit ("</" ^ tag_name ^ ">") ]
  in
  let codes =
    List.filter_map
      ~f:(generate_attrs_part ~loc ~buf_ident)
      (coalesce_attrs_parts all_parts)
  in
  let bindings, ops = combine_codes codes in
  wrap_in_writer ~loc ~buf_pat ~bindings ~ops ~buffer_size_expr

let rec is_pure_expr expr =
  match expr.pexp_desc with
  | Pexp_constant _ | Pexp_ident _ | Pexp_variant (_, None) ->
      true
  | Pexp_apply
      ( {
          pexp_desc =
            Pexp_ident
              {
                txt =
                  Ldot
                    ( Lident "JSX",
                      ("string" | "text" | "int" | "float" | "unsafe")
                    );
                _;
              };
          _;
        },
        [ (Nolabel, arg) ]
      ) ->
      is_pure_expr arg
  | _ ->
      false

let bind_in_order ~loc exprs =
  let impure_count =
    List.length (List.filter exprs ~f:(fun e -> not (is_pure_expr e)))
  in
  let bindings, idents =
    List.fold_left exprs ~init:([], []) ~f:(fun (bindings, idents) expr ->
        if impure_count < 2 || is_pure_expr expr then
          (bindings, expr :: idents)
        else
          let pat, ident = fresh_var ~loc () in
          ((pat, expr) :: bindings, ident :: idents)
    )
  in
  (List.rev bindings, List.rev idents)

let rewrite_node_unoptimized ~loc tag_name args children =
  let dom_node_name = estring ~loc tag_name in
  let args = List.filter args ~f:(fun (label, _) -> label <> Nolabel) in
  let children_exprs = Option.value children ~default:[] in
  let bindings, idents =
    bind_in_order ~loc (List.map args ~f:snd @ children_exprs)
  in
  let args =
    List.map2 args
      (List.filteri idents ~f:(fun i _ -> i < List.length args))
      ~f:(fun (label, _) ident -> (label, ident))
  in
  let children_idents =
    List.filteri idents ~f:(fun i _ -> i >= List.length args)
  in
  let attributes = transform_attributes ~loc ~tag_name args in
  let childrens = elist ~loc children_idents in
  let node =
    [%expr JSX.node [%e dom_node_name] [%e attributes] [%e childrens]]
  in
  List.fold_right bindings ~init:node ~f:(fun (pat, expr) acc ->
      [%expr
        let [%p pat] = [%e expr] in
        [%e acc]]
  )

let rewrite_node_optimized ~loc tag_name args children =
  let analysis =
    Static_analysis.analyze_element ~tag_name ~attrs:args ~children
  in

  match analysis with
  | Static_analysis.Fully_static html ->
      let html_with_doctype = Static_analysis.maybe_add_doctype tag_name html in
      let html_expr = estring ~loc html_with_doctype in
      [%expr JSX.unsafe [%e html_expr]]
  | Static_analysis.Needs_buffer { parts; static_size; dynamic_count } ->
      generate_buffer_code ~loc ~parts ~static_size ~dynamic_count
  | Static_analysis.Dynamic_attrs_children _ as attrs_data ->
      generate_attrs_code ~loc attrs_data
  | Static_analysis.Cannot_optimize ->
      rewrite_node_unoptimized ~loc tag_name args children

let rewrite_node ~loc tag_name args children =
  if !disable_static_optimization then
    rewrite_node_unoptimized ~loc tag_name args children
  else
    rewrite_node_optimized ~loc tag_name args children

let split_args ~mapper args =
  let children = ref (Location.none, []) in
  let rest =
    List.filter_map args ~f:(function
      | Labelled "children", children_expression ->
          let children' =
            unwrap_children []
              ~f:(fun e ->
                let expression =
                  match e.pexp_desc with
                  | Pexp_constant (Pconst_string _) ->
                      let loc = e.pexp_loc in
                      [%expr JSX.string [%e e]]
                  | _ ->
                      e
                in
                mapper expression
              )
              children_expression
          in
          children := (children_expression.pexp_loc, children');
          None
      | arg_label, expression ->
          Some (arg_label, mapper expression)
      )
  in
  let children_prop =
    match !children with _, [] -> None | _loc, children -> Some children
  in
  (children_prop, rest)

let rec transform_items_of_list ~loc ~mapper children =
  match children with
  | [%expr []] ->
      [%expr []]
  | [%expr [%e? v] :: [%e? rest]] ->
      [%expr
        [%e mapper#expression v]
        :: [%e transform_items_of_list ~loc ~mapper rest]]
  | tail ->
      mapper#expression tail

(* Extract children from a list expression for analysis *)
let extract_children_from_list expr =
  let rec extract acc = function
    | { pexp_desc = Pexp_construct ({ txt = Lident "[]"; _ }, None); _ } ->
        List.rev acc
    | {
        pexp_desc =
          Pexp_construct
            ( { txt = Lident "::"; _ },
              Some { pexp_desc = Pexp_tuple [ child; next ]; _ }
            );
        _;
      } ->
        extract (child :: acc) next
    | _ ->
        []
  in
  extract [] expr

let rewrite_fragment_unoptimized ~loc ~mapper children_expr =
  match extract_children_from_list children_expr with
  | [] ->
      [%expr JSX.list [%e transform_items_of_list ~loc ~mapper children_expr]]
  | children ->
      let children =
        List.map children ~f:(fun e ->
            let expression =
              match e.pexp_desc with
              | Pexp_constant (Pconst_string _) ->
                  let loc = e.pexp_loc in
                  [%expr JSX.string [%e e]]
              | _ ->
                  e
            in
            mapper#expression expression
        )
      in
      let bindings, idents = bind_in_order ~loc children in
      let node = [%expr JSX.list [%e elist ~loc idents]] in
      List.fold_right bindings ~init:node ~f:(fun (pat, expr) acc ->
          [%expr
            let [%p pat] = [%e expr] in
            [%e acc]]
      )

(* Analyze fragment children and generate optimized code. Each child is
   classified with [Static_analysis.analyze_child], so constant children
   collapse into static strings (with proper escaping for [JSX.string]) and
   dynamic children get the same buffer codegen as element children,
   including buffer splicing of nested generated elements. *)
let optimize_fragment ~loc ~mapper children_expr =
  match extract_children_from_list children_expr with
  | [] -> (
      match children_expr.pexp_desc with
      | Pexp_construct ({ txt = Lident "[]"; _ }, None) ->
          [%expr JSX.list []]
      | _ ->
          (* Not a literal list (e.g. it has an expression tail): keep the
             runtime JSX.list *)
          let transformed_children =
            transform_items_of_list ~loc ~mapper children_expr
          in
          [%expr JSX.list [%e transformed_children]]
    )
  | children -> (
      let parts =
        List.map children ~f:(fun child ->
            Static_analysis.analyze_child (mapper#expression child)
        )
        |> Static_analysis.coalesce_static_parts
      in
      match parts with
      | [ Static_analysis.Static_str s ] ->
          (* Fully static fragment: collapse to a constant string *)
          [%expr JSX.unsafe [%e estring ~loc s]]
      | parts ->
          let static_size = Static_analysis.static_size_of_parts parts in
          let dynamic_count = Static_analysis.dynamic_count_of_parts parts in
          generate_buffer_code ~loc ~parts ~static_size ~dynamic_count
    )

let rewrite_jsx =
  object (self)
    inherit Ast_traverse.map as super

    method! expression expr =
      try
        match expr.pexp_desc with
        | Pexp_apply (({ pexp_desc = Pexp_ident _; _ } as tag), args)
          when has_jsx_attr expr.pexp_attributes && is_element_application args
          -> (
            let children, rest_of_args =
              split_args ~mapper:self#expression args
            in
            match tag.pexp_desc with
            (* div() [@JSX] *)
            | Pexp_ident { txt = Lident name; loc = name_loc }
              when Html.is_html_element name || Html.is_svg_element name ->
                if
                  Static_analysis.is_self_closing_tag name
                  && Option.is_some children
                then
                  raise_errorf ~loc:expr.pexp_loc
                    "<%s> is a void element and cannot have children" name;
                rewrite_node ~loc:name_loc name rest_of_args children
            (* Reason adds `createElement` as default when an uppercase is found,
               we change it back to make *)
            (* Foo.createElement() [@JSX] *)
            | Pexp_ident
                { txt = Ldot (modulePath, ("createElement" | "make")); loc } ->
                let id = { loc; txt = Ldot (modulePath, "make") } in
                rewrite_component ~loc:tag.pexp_loc id rest_of_args children
            (* local_function() [@JSX] *)
            | Pexp_ident id ->
                rewrite_component ~loc:tag.pexp_loc id rest_of_args children
            | _ ->
                assert false
          )
        (* div() [@JSX] *)
        | Pexp_apply (_tag, props)
          when has_jsx_attr expr.pexp_attributes && is_element_application props
          ->
            raise_errorf ~loc:expr.pexp_loc "tag should be an identifier"
        (* <> </> is represented as a list in the Parsetree with [@JSX] *)
        | Pexp_construct
            ({ txt = Lident "::"; loc }, Some { pexp_desc = Pexp_tuple _; _ })
        | Pexp_construct ({ txt = Lident "[]"; loc }, None) -> (
            let jsx_attr, rest_attributes =
              List.partition ~f:is_jsx expr.pexp_attributes
            in
            match (jsx_attr, rest_attributes) with
            | [], _ ->
                super#expression expr
            | _, _rest_attributes ->
                if !disable_static_optimization then
                  rewrite_fragment_unoptimized ~loc ~mapper:self expr
                else
                  optimize_fragment ~loc ~mapper:self expr
          )
        (* <>...xs</> is any other expression with [@JSX]: a list of elements *)
        | _ when has_jsx_attr expr.pexp_attributes ->
            let loc = expr.pexp_loc in
            let list_expr =
              {
                expr with
                pexp_attributes =
                  List.filter ~f:(fun a -> not (is_jsx a)) expr.pexp_attributes;
              }
            in
            [%expr JSX.list [%e self#expression list_expr]]
        | Pexp_apply
            ( {
                pexp_desc = Pexp_ident { txt = Ldot (Lident "JSX", "write"); _ };
                _;
              },
              [
                ( Nolabel,
                  ({ pexp_desc = Pexp_ident { txt = Lident name; _ }; _ } as out)
                );
                (Nolabel, element);
              ]
            )
          when (not !disable_static_optimization)
               && has_jsx_attr element.pexp_attributes
               && not (String.starts_with ~prefix:generated_var_prefix name) ->
            inline_write ~loc:expr.pexp_loc out (self#expression element)
        | _ ->
            super#expression expr
      with Error err -> [%expr [%e err]]
  end

let () =
  let driver_args =
    [
      ( "Enable htmx attributes in HTML and SVG elements",
        "-htmx",
        Arg.Unit (fun () -> Extra_attributes.set Htmx)
      );
      ( "Enable Alpine.js attributes in HTML and SVG elements",
        "-alpinejs",
        Arg.Unit (fun () -> Extra_attributes.set Alpinejs)
      );
      ( "Enable react attributes in HTML and SVG elements",
        "-react",
        Arg.Unit (fun () -> Extra_attributes.set React)
      );
      ( "Disable static HTML optimization (use JSX.node for all elements)",
        "-disable-static-opt",
        Arg.Unit (fun () -> disable_static_optimization := true)
      );
    ]
  in

  List.iter
    ~f:(fun (doc, key, spec) -> Driver.add_arg key spec ~doc)
    driver_args;

  Driver.register_transformation "html_of_jsx.ppx"
    ~preprocess_impl:rewrite_jsx#structure
