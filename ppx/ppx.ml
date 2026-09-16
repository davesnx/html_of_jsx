open Ppxlib
open Ast_builder.Default
module List = ListLabels

let issues_url = "https://github.com/davesnx/html_of_jsx/issues"

(* Flags to control optimizations *)
let disable_static_optimization = ref false

(* There's no pexp_list on Ppxlib since is not a constructor of the Parsetree *)
let pexp_list ~loc xs =
  List.fold_left (List.rev xs) ~init:[%expr []] ~f:(fun xs x ->
      [%expr [%e x] :: [%e xs]]
  )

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

let rewrite_component ~loc tag args children =
  let component = pexp_ident ~loc tag in
  let props =
    match children with
    | None ->
        args
    | Some [ children ] ->
        (Labelled "children", children) :: args
    | Some children ->
        (Labelled "children", [%expr JSX.list [%e pexp_list ~loc children]])
        :: args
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
      [%expr [%e attribute_name], `String (Bool.to_string [%e attribute_value])]
  | Rich_attribute { type_ = BooleanishString; _ }, true
  | Attribute { type_ = BooleanishString; _ }, true ->
      [%expr
        Stdlib.Option.map
          (fun v -> ([%e attribute_name], `String (Bool.to_string v)))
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

(* Fresh, globally-unique variable names for hoisted user expressions. Using a
   single counter (rather than resetting per element) guarantees nested
   splices never shadow each other, which is stronger than required but
   simplest to get right. *)
let var_counter = ref 0

let fresh_var ~loc () =
  incr var_counter;
  let name = Printf.sprintf "__html_v%d" !var_counter in
  (ppat_var ~loc { loc; txt = name }, pexp_ident ~loc { loc; txt = Lident name })

(* One user expression to evaluate eagerly, before the writer closure runs. *)
type binding = pattern * expression

let generate_dynamic_format_code ~loc ~buf_ident fmt args =
  let callback = [%expr JSX.escape [%e buf_ident]] in
  let base = [%expr Printf.ksprintf [%e callback] [%e fmt]] in
  pexp_apply ~loc base args

(* Buffer splicing: detect a child expression that is exactly the code shape
   this ppx generates for a dynamic element:

     let __html_v1 = <expr1> in
     let __html_v2 = <expr2> in
     ...
     JSX.writer <int> (fun __html_buf -> <ops>)

   When a parent element writes such a child with [JSX.write __html_buf child],
   the child builds its own writer closure and [JSX.write] just calls it
   through one more indirection. Since the parameter name of every generated
   closure is the same ([buffer_var_name]), we can drop the [JSX.writer]
   wrapper and the [fun] and splice the child's lets and ops directly into the
   parent's own let-chain and closure body: every reference to __html_buf
   inside <ops> then resolves to the parent's buffer, and the child's hoisted
   expressions are evaluated at the same relative point the parent would have
   evaluated the child itself.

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
  match final.pexp_desc with
  | Pexp_apply
      ( { pexp_desc = Pexp_ident { txt = Ldot (Lident "JSX", "writer"); _ }; _ },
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

(* Generate the buffer operation for a single static/dynamic part. Shared by
   all codegen paths (buffer, dynamic attrs and optional attrs). Returns the
   bindings to hoist before the closure and the write op to run inside it. *)
let generate_part_code ~loc ~buf_ident part : binding list * expression =
  match part with
  | Static_analysis.Static_str s ->
      let s_expr = estring ~loc s in
      ([], [%expr Buffer.add_string [%e buf_ident] [%e s_expr]])
  | Static_analysis.Dynamic_string expr ->
      let pat, ident = fresh_var ~loc () in
      ([ (pat, expr) ], [%expr JSX.escape [%e buf_ident] [%e ident]])
  | Static_analysis.Dynamic_int expr ->
      (* Int.to_string cannot produce escapable characters, skip JSX.escape *)
      let pat, ident = fresh_var ~loc () in
      ( [ (pat, expr) ],
        [%expr Buffer.add_string [%e buf_ident] (Int.to_string [%e ident])]
      )
  | Static_analysis.Dynamic_float expr ->
      (* Float.to_string cannot produce escapable characters, skip JSX.escape *)
      let pat, ident = fresh_var ~loc () in
      ( [ (pat, expr) ],
        [%expr Buffer.add_string [%e buf_ident] (Float.to_string [%e ident])]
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
          (* Splice the child's bindings and ops directly into the parent's,
             skipping the intermediate closure and JSX.write indirection. *)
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

(* Combine the (bindings, op) pairs for a sequence of parts, in evaluation
   order, into the overall bindings list and the ops sequence. *)
let combine_codes codes =
  let bindings =
    List.fold_right codes ~init:[] ~f:(fun (b, _) acc -> b @ acc)
  in
  let ops = List.map ~f:snd codes in
  (bindings, ops)

(* Wrap [ops] (a list of unit-typed write operations) in a [JSX.writer]
   closure over [buf_pat], then wrap that in the [bindings] let-chain so every
   hoisted user expression still evaluates eagerly, in source order, exactly
   as it did when it was written inline in the ops sequence. *)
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
  List.fold_right bindings ~init:writer_call ~f:(fun (pat, expr) acc ->
      [%expr
        let [%p pat] = [%e expr] in
        [%e acc]]
  )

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

let generate_dynamic_attrs_code ~loc analysis =
  let tag_name, static_attrs, dynamic_attrs, children_parts, is_self_closing =
    match analysis with
    | Static_analysis.Dynamic_attrs_children
        {
          tag_name;
          static_attrs;
          dynamic_attrs;
          children_parts;
          is_self_closing;
        } ->
        (tag_name, static_attrs, dynamic_attrs, children_parts, is_self_closing)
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
  let static_size =
    String.length tag_name + String.length static_attrs + static_children_size
    +
    if is_self_closing then
      4
    else
      5 + String.length tag_name
  in
  let estimated_size =
    static_size
    + ((List.length dynamic_attrs + dynamic_children_count) * 64)
    + extra_splice_size ~reserved:64 children_parts
  in
  let buffer_size =
    if estimated_size > 0 then
      estimated_size
    else
      default_buffer_size
  in
  let buffer_size_expr = eint ~loc buffer_size in
  let tag_name_expr = estring ~loc tag_name in
  let static_attrs_expr = estring ~loc static_attrs in

  (* Generate opening tag start *)
  let open_tag_start =
    [%expr
      Buffer.add_char [%e buf_ident] '<';
      Buffer.add_string [%e buf_ident] [%e tag_name_expr];
      Buffer.add_string [%e buf_ident] [%e static_attrs_expr]]
  in

  (* Generate code for each dynamic attribute: the attribute's own expression
     is hoisted into a binding (evaluated eagerly, same as before), the op
     writes from that binding instead of from the raw expression. *)
  let generate_dynamic_attr_code
      ((info : Static_analysis.attr_render_info), expr) :
      binding list * expression =
    let html_name_expr = estring ~loc info.html_name in
    let pat, ident = fresh_var ~loc () in
    let op =
      match info.is_boolean with
      | true ->
          (* Boolean attributes *)
          [%expr
            if [%e ident] then (
              Buffer.add_char [%e buf_ident] ' ';
              Buffer.add_string [%e buf_ident] [%e html_name_expr]
            )]
      | false ->
          (* String/int attributes *)
          let value_escape_code =
            match info.kind with
            | Html_attributes.String ->
                [%expr JSX.escape [%e buf_ident] [%e ident]]
            | Html_attributes.Int ->
                [%expr
                  Buffer.add_string [%e buf_ident] (Int.to_string [%e ident])]
            | Html_attributes.Bool ->
                [%expr
                  Buffer.add_string [%e buf_ident] (Bool.to_string [%e ident])]
            | Html_attributes.BooleanishString ->
                [%expr
                  Buffer.add_string [%e buf_ident] (Bool.to_string [%e ident])]
            | Html_attributes.Polyvariant options ->
                let match_expr =
                  polyvariant_to_string_match ~loc options ident
                in
                [%expr Buffer.add_string [%e buf_ident] [%e match_expr]]
          in
          [%expr
            Buffer.add_char [%e buf_ident] ' ';
            Buffer.add_string [%e buf_ident] [%e html_name_expr];
            Buffer.add_string [%e buf_ident] "=\"";
            [%e value_escape_code];
            Buffer.add_char [%e buf_ident] '"']
    in
    ([ (pat, expr) ], op)
  in

  let dynamic_attr_codes =
    List.map ~f:generate_dynamic_attr_code dynamic_attrs
  in

  let children_codes =
    List.map ~f:(generate_part_code ~loc ~buf_ident) children_parts
  in

  (* Generate opening tag end *)
  let open_tag_end =
    if is_self_closing then
      [%expr Buffer.add_string [%e buf_ident] " />"]
    else
      [%expr Buffer.add_char [%e buf_ident] '>']
  in

  (* Generate closing tag *)
  let close_tag =
    if is_self_closing then
      [%expr ()]
    else
      [%expr
        Buffer.add_string [%e buf_ident] "</";
        Buffer.add_string [%e buf_ident] [%e tag_name_expr];
        Buffer.add_char [%e buf_ident] '>']
  in

  (* Combine all operations, in evaluation order *)
  let all_codes =
    (([], open_tag_start) :: dynamic_attr_codes)
    @ [ ([], open_tag_end) ]
    @
    if is_self_closing then
      [ ([], close_tag) ]
    else
      children_codes @ [ ([], close_tag) ]
  in
  let bindings, ops = combine_codes all_codes in
  wrap_in_writer ~loc ~buf_pat ~bindings ~ops ~buffer_size_expr

let generate_optional_attrs_code ~loc analysis =
  let tag_name, static_attrs, optional_attrs, children_parts, is_self_closing =
    match analysis with
    | Static_analysis.Has_optional_attrs
        {
          tag_name;
          static_attrs;
          optional_attrs;
          children_parts;
          is_self_closing;
        } ->
        (tag_name, static_attrs, optional_attrs, children_parts, is_self_closing)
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
  let static_size =
    String.length tag_name + String.length static_attrs + static_children_size
    +
    if is_self_closing then
      4
    else
      5 + String.length tag_name
  in
  let estimated_size =
    static_size
    + (List.length optional_attrs * 64)
    + extra_splice_size ~reserved:0 children_parts
  in
  let buffer_size =
    if estimated_size > 0 then
      estimated_size
    else
      default_buffer_size
  in
  let buffer_size_expr = eint ~loc buffer_size in
  let tag_name_expr = estring ~loc tag_name in
  let static_attrs_expr = estring ~loc static_attrs in

  (* Generate opening tag start (without closing >) *)
  let open_tag_start =
    [%expr
      Buffer.add_char [%e buf_ident] '<';
      Buffer.add_string [%e buf_ident] [%e tag_name_expr];
      Buffer.add_string [%e buf_ident] [%e static_attrs_expr]]
  in

  (* Generate opening tag end (closing > or />) *)
  let open_tag_end =
    if is_self_closing then
      [%expr Buffer.add_string [%e buf_ident] " />"]
    else
      [%expr Buffer.add_char [%e buf_ident] '>']
  in

  (* Generate code for each optional attribute: hoist the option-valued
     expression itself, then match on the hoisted binding. *)
  let generate_optional_attr_code
      ((info : Static_analysis.attr_render_info), expr) :
      binding list * expression =
    let html_name_expr = estring ~loc info.html_name in
    let pat, ident = fresh_var ~loc () in
    let op =
      match info.is_boolean with
      | true ->
          (* Boolean attributes: add attribute name if Some true *)
          [%expr
            match [%e ident] with
            | Some true ->
                Buffer.add_char [%e buf_ident] ' ';
                Buffer.add_string [%e buf_ident] [%e html_name_expr]
            | Some false | None ->
                ()]
      | false ->
          (* String/int attributes: add attribute with value if Some *)
          let value_escape_code =
            match info.kind with
            | Html_attributes.String ->
                [%expr JSX.escape [%e buf_ident] v]
            | Html_attributes.Int ->
                [%expr Buffer.add_string [%e buf_ident] (Int.to_string v)]
            | Html_attributes.Bool ->
                [%expr Buffer.add_string [%e buf_ident] (Bool.to_string v)]
            | Html_attributes.BooleanishString ->
                [%expr Buffer.add_string [%e buf_ident] (Bool.to_string v)]
            | Html_attributes.Polyvariant options ->
                let match_expr =
                  polyvariant_to_string_match ~loc options [%expr v]
                in
                [%expr Buffer.add_string [%e buf_ident] [%e match_expr]]
          in
          [%expr
            match [%e ident] with
            | Some v ->
                Buffer.add_char [%e buf_ident] ' ';
                Buffer.add_string [%e buf_ident] [%e html_name_expr];
                Buffer.add_string [%e buf_ident] "=\"";
                [%e value_escape_code];
                Buffer.add_char [%e buf_ident] '"'
            | None ->
                ()]
    in
    ([ (pat, expr) ], op)
  in

  let optional_attr_codes =
    List.map ~f:generate_optional_attr_code optional_attrs
  in

  (* Generate code for children *)
  let children_codes =
    List.map ~f:(generate_part_code ~loc ~buf_ident) children_parts
  in

  (* Generate closing tag *)
  let close_tag =
    if is_self_closing then
      [%expr Buffer.add_string [%e buf_ident] " />"]
    else
      [%expr
        Buffer.add_string [%e buf_ident] "</";
        Buffer.add_string [%e buf_ident] [%e tag_name_expr];
        Buffer.add_char [%e buf_ident] '>']
  in

  (* Combine all operations: open tag start, optional attrs, open tag end, children, close tag *)
  let all_codes =
    if is_self_closing then
      (* Self-closing tags: open tag start, optional attrs, open tag end (which includes />) *)
      (([], open_tag_start) :: optional_attr_codes) @ [ ([], open_tag_end) ]
    else
      (* Regular tags: open tag start, optional attrs, open tag end (>), children, close tag *)
      (([], open_tag_start) :: optional_attr_codes)
      @ [ ([], open_tag_end) ]
      @ children_codes
      @ [ ([], close_tag) ]
  in
  let bindings, ops = combine_codes all_codes in
  wrap_in_writer ~loc ~buf_pat ~bindings ~ops ~buffer_size_expr

let rewrite_node_unoptimized ~loc tag_name args children =
  let dom_node_name = estring ~loc tag_name in
  let attributes = transform_attributes ~loc ~tag_name args in
  match children with
  | Some children ->
      let childrens = pexp_list ~loc children in
      [%expr JSX.node [%e dom_node_name] [%e attributes] [%e childrens]]
  | None ->
      [%expr JSX.node [%e dom_node_name] [%e attributes] []]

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
  | Static_analysis.Has_optional_attrs _ as optional_data ->
      generate_optional_attrs_code ~loc optional_data
  | Static_analysis.Dynamic_attrs_children _ as dynamic_data ->
      generate_dynamic_attrs_code ~loc dynamic_data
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

let reverse_pexp_list ~loc expr =
  let rec go acc = function
    | [%expr []] ->
        acc
    | [%expr [%e? hd] :: [%e? tl]] ->
        go [%expr [%e hd] :: [%e acc]] tl
    | expr ->
        expr
  in
  go [%expr []] expr

let list_have_tail expr =
  match expr with
  | Pexp_construct
      ({ txt = Lident "::"; _ }, Some { pexp_desc = Pexp_tuple _; _ })
  | Pexp_construct ({ txt = Lident "[]"; _ }, None) ->
      false
  | _ ->
      true

let transform_items_of_list ~loc ~mapper children =
  let rec run_mapper children accum =
    match children with
    | [%expr []] ->
        reverse_pexp_list ~loc accum
    | [%expr [%e? v] :: [%e? acc]] when list_have_tail acc.pexp_desc ->
        [%expr [%e mapper#expression v]]
    | [%expr [%e? v] :: [%e? acc]] ->
        run_mapper acc [%expr [%e mapper#expression v] :: [%e accum]]
    | notAList ->
        mapper#expression notAList
  in
  run_mapper children [%expr []]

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
          when has_jsx_attr expr.pexp_attributes -> (
            let children, rest_of_args =
              split_args ~mapper:self#expression args
            in
            match tag.pexp_desc with
            (* div() [@JSX] *)
            | Pexp_ident { txt = Lident name; loc = name_loc }
              when Html.is_html_element name || Html.is_svg_element name ->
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
        | Pexp_apply (_tag, _props) when has_jsx_attr expr.pexp_attributes ->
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
                optimize_fragment ~loc ~mapper:self expr
          )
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
