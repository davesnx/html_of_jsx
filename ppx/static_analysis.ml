open Ppxlib

type static_part =
  | Static_str of string
  | Dynamic_string of expression
  | Dynamic_int of expression
  | Dynamic_float of expression
  | Dynamic_format of expression * (arg_label * expression) list
  | Dynamic_element of expression
  | Splice of Render_plan.t

let escape_html s =
  let len = String.length s in
  let rec find_escape i =
    if i = len then
      None
    else
      match s.[i] with
      | '&' | '<' | '>' | '\'' | '"' ->
          Some i
      | _ ->
          find_escape (i + 1)
  in
  match find_escape 0 with
  | None ->
      s
  | Some first ->
      let buf = Buffer.create (len * 2) in
      if first > 0 then Buffer.add_substring buf s 0 first;
      for i = first to len - 1 do
        match s.[i] with
        | '&' ->
            Buffer.add_string buf "&amp;"
        | '<' ->
            Buffer.add_string buf "&lt;"
        | '>' ->
            Buffer.add_string buf "&gt;"
        | '\'' ->
            Buffer.add_string buf "&apos;"
        | '"' ->
            Buffer.add_string buf "&quot;"
        | c ->
            Buffer.add_char buf c
      done;
      Buffer.contents buf

let is_self_closing_tag = JSX.is_self_closing_tag

let rec extract_literal_string expr =
  match expr.pexp_desc with
  | Pexp_constant (Pconst_string (s, _, _)) ->
      Some s
  | Pexp_constraint (inner, _) ->
      extract_literal_string inner
  | _ ->
      None

let rec extract_literal_int expr =
  match expr.pexp_desc with
  | Pexp_constant (Pconst_integer (s, None)) ->
      int_of_string_opt s
  | Pexp_constraint (inner, _) ->
      extract_literal_int inner
  | _ ->
      None

let located_error ~loc fmt =
  Printf.ksprintf
    (fun msg ->
      Ast_builder.Default.pexp_extension ~loc
        (Location.error_extensionf ~loc "[html_of_jsx] %s" msg)
    )
    fmt

let check_helper_constant ~helper ~expected ~ok expr =
  match expr.pexp_desc with
  | Pexp_constant c when not (ok c) ->
      located_error ~loc:expr.pexp_loc "JSX.%s expects %s." helper expected
  | _ ->
      expr

let rec extract_literal_bool expr =
  match expr.pexp_desc with
  | Pexp_construct ({ txt = Lident "true"; _ }, None) ->
      Some true
  | Pexp_construct ({ txt = Lident "false"; _ }, None) ->
      Some false
  | Pexp_constraint (inner, _) ->
      extract_literal_bool inner
  | _ ->
      None

let extract_jsx_string_arg expr =
  match expr.pexp_desc with
  | Pexp_apply
      ( {
          pexp_desc =
            Pexp_ident { txt = Ldot (Lident "JSX", ("text" | "string")); _ };
          _;
        },
        [ (Nolabel, arg) ]
      ) ->
      Some arg
  | _ ->
      None

let extract_jsx_int_arg expr =
  match expr.pexp_desc with
  | Pexp_apply
      ( { pexp_desc = Pexp_ident { txt = Ldot (Lident "JSX", "int"); _ }; _ },
        [ (Nolabel, arg) ]
      ) ->
      Some arg
  | _ ->
      None

let extract_jsx_float_arg expr =
  match expr.pexp_desc with
  | Pexp_apply
      ( { pexp_desc = Pexp_ident { txt = Ldot (Lident "JSX", "float"); _ }; _ },
        [ (Nolabel, arg) ]
      ) ->
      Some arg
  | _ ->
      None

let format_arg conversion arg =
  match (conversion, arg.pexp_desc, arg.pexp_attributes) with
  | 's', Pexp_constant (Pconst_string (s, _, _)), [] ->
      Static_str (escape_html s)
  | 'c', Pexp_constant (Pconst_char c), [] ->
      Static_str (escape_html (String.make 1 c))
  | ('d' | 'i'), Pexp_constant (Pconst_integer (s, None)), [] -> (
      match int_of_string_opt s with
      | Some n ->
          Static_str (string_of_int n)
      | None ->
          Dynamic_int arg
    )
  | 's', _, _ ->
      Dynamic_string arg
  | 'c', _, _ ->
      let loc = arg.pexp_loc in
      Dynamic_string [%expr Stdlib.String.make 1 [%e arg]]
  | _, _, _ ->
      Dynamic_int arg

let simple_format_parts fmt args =
  let len = String.length fmt in
  let buf = Buffer.create len in
  let flush parts =
    let text = Buffer.contents buf in
    Buffer.clear buf;
    Static_str (escape_html text) :: parts
  in
  let rec loop i args parts =
    if i >= len then
      match args with [] -> Some (List.rev (flush parts)) | _ -> None
    else if fmt.[i] <> '%' then (
      Buffer.add_char buf fmt.[i];
      loop (i + 1) args parts
    ) else if i + 1 >= len then
      None
    else
      match (fmt.[i + 1], args) with
      | '%', _ ->
          Buffer.add_char buf '%';
          loop (i + 2) args parts
      | (('s' | 'c' | 'd' | 'i') as conversion), (Nolabel, arg) :: rest ->
          loop (i + 2) rest (format_arg conversion arg :: flush parts)
      | _ ->
          None
  in
  loop 0 args []

let extract_jsx_text_literal expr =
  match extract_jsx_string_arg expr with
  | Some arg ->
      extract_literal_string arg
  | None ->
      None

type static_attr_value =
  | Static_string of string
  | Static_int of int
  | Static_bool of bool

let extract_static_attr_value expr =
  match extract_literal_string expr with
  | Some s ->
      Some (Static_string s)
  | None -> (
      match extract_literal_int expr with
      | Some i ->
          Some (Static_int i)
      | None -> (
          match extract_literal_bool expr with
          | Some b ->
              Some (Static_bool b)
          | None ->
              None
        )
    )

let render_attr_value = function
  | Static_string s ->
      escape_html s
  | Static_int i ->
      string_of_int i
  | Static_bool true ->
      "true"
  | Static_bool false ->
      "false"

type attr_render_info = {
  html_name : string;
  is_boolean : bool;
  kind : Html_attributes.kind;
}

type parsed_attr =
  | Static_attr of attr_render_info * static_attr_value
  | Optional_attr of attr_render_info * expression
  | Dynamic_attr of attr_render_info * expression

type attr_validation_result = Valid_attr of attr_render_info | Invalid_attr

let validate_attr_for_static ~tag_name jsx_name =
  match Html.findByName tag_name jsx_name with
  | Error _ ->
      Invalid_attr
  | Ok prop ->
      let html_name = Html.getName prop in
      let kind =
        match prop with
        | Html_attributes.Attribute { type_; _ }
        | Html_attributes.Rich_attribute { type_; _ } ->
            type_
        | Html_attributes.Event _ ->
            Html_attributes.String
      in
      let is_boolean = kind = Html_attributes.Bool in
      Valid_attr { html_name; is_boolean; kind }

let render_static_attr_with_info info value =
  match value with
  | Static_bool false when info.is_boolean ->
      ""
  | Static_bool true when info.is_boolean ->
      " " ^ info.html_name
  | _ ->
      let value_str = render_attr_value value in
      Printf.sprintf " %s=\"%s\"" info.html_name value_str

let kind_expectation = function
  | Html_attributes.String ->
      "a string"
  | Html_attributes.Int ->
      "an int"
  | Html_attributes.Bool | Html_attributes.BooleanishString ->
      "a bool"
  | Html_attributes.Polyvariant options ->
      "one of "
      ^ String.concat " | "
          (List.map
             (fun (opt : Html_attributes.polyvariant) -> "`" ^ opt.type_)
             options
          )

type attr_analysis_result = Ok of parsed_attr option | Invalid

let analyze_attribute ~tag_name (label, expr) : attr_analysis_result =
  match label with
  | Nolabel ->
      Ok None
  | Optional name -> (
      match validate_attr_for_static ~tag_name name with
      | Invalid_attr ->
          Invalid
      | Valid_attr info ->
          Ok (Some (Optional_attr (info, expr)))
    )
  | Labelled name -> (
      match validate_attr_for_static ~tag_name name with
      | Invalid_attr ->
          Invalid
      | Valid_attr info -> (
          let mismatch () =
            Ok
              (Some
                 (Dynamic_attr
                    ( info,
                      located_error ~loc:expr.pexp_loc
                        "The attribute '%s' expects %s." name
                        (kind_expectation info.kind)
                    )
                 )
              )
          in
          match (info.kind, expr.pexp_desc, extract_static_attr_value expr) with
          | Html_attributes.Polyvariant options, Pexp_variant (tag, None), _
            -> (
              match
                List.find_opt
                  (fun (opt : Html_attributes.polyvariant) -> opt.type_ = tag)
                  options
              with
              | Some opt ->
                  Ok (Some (Static_attr (info, Static_string opt.jsxName)))
              | None ->
                  mismatch ()
            )
          | Html_attributes.Polyvariant _, Pexp_variant (_, Some _), _
          | Html_attributes.Polyvariant _, _, Some _ ->
              mismatch ()
          | Html_attributes.String, _, Some (Static_string _ as value)
          | Html_attributes.Int, _, Some (Static_int _ as value)
          | ( (Html_attributes.Bool | Html_attributes.BooleanishString),
              _,
              Some (Static_bool _ as value) ) ->
              Ok (Some (Static_attr (info, value)))
          | _, _, Some _ ->
              mismatch ()
          | Html_attributes.Int, Pexp_constant (Pconst_integer (_, None)), None
            ->
              Ok (Some (Dynamic_attr (info, expr)))
          | _, Pexp_constant _, None ->
              mismatch ()
          | _, _, None ->
              Ok (Some (Dynamic_attr (info, expr)))
        )
    )

type attr_item =
  | Static_item of string
  | Preescaped_item of expression
  | Optional_item of attr_render_info * expression
  | Dynamic_item of attr_render_info * expression

let dynamic_item info expr =
  let fallback = Dynamic_item (info, expr) in
  let select a b rebuild =
    match (a.pexp_desc, b.pexp_desc, a.pexp_attributes, b.pexp_attributes) with
    | ( Pexp_constant (Pconst_string (s, _, _)),
        Pexp_constant (Pconst_string (t, _, _)),
        [],
        [] ) ->
        let attr e value =
          Ast_builder.Default.estring ~loc:e.pexp_loc
            (render_static_attr_with_info info (Static_string value))
        in
        Preescaped_item { expr with pexp_desc = rebuild (attr a s) (attr b t) }
    | _ ->
        fallback
  in
  match (info.kind, expr.pexp_desc, expr.pexp_attributes) with
  | Html_attributes.String, Pexp_ifthenelse (test, yes, Some no), [] ->
      select yes no (fun a b -> Pexp_ifthenelse (test, a, Some b))
  | Html_attributes.String, Pexp_match (test, [ left; right ]), [] ->
      select left.pc_rhs right.pc_rhs (fun a b ->
          Pexp_match
            (test, [ { left with pc_rhs = a }; { right with pc_rhs = b } ])
      )
  | _ ->
      fallback

type attrs_analysis =
  | All_static of string
  | Has_attrs of attr_item list
  | Validation_failed

let analyze_attributes ~tag_name attrs =
  let add_static s = function
    | Static_item prev :: items ->
        Static_item (prev ^ s) :: items
    | items ->
        Static_item s :: items
  in
  let rec loop items = function
    | [] -> (
        match items with
        | [] ->
            All_static ""
        | [ Static_item s ] ->
            All_static s
        | items ->
            Has_attrs (List.rev items)
      )
    | attr :: rest -> (
        match analyze_attribute ~tag_name attr with
        | Invalid ->
            Validation_failed
        | Ok None ->
            loop items rest
        | Ok (Some (Static_attr (info, value))) ->
            loop
              (add_static (render_static_attr_with_info info value) items)
              rest
        | Ok (Some (Optional_attr (info, expr))) ->
            loop (Optional_item (info, expr) :: items) rest
        | Ok (Some (Dynamic_attr (info, expr))) ->
            loop (dynamic_item info expr :: items) rest
      )
  in
  loop [] attrs

let extract_jsx_unsafe_literal expr =
  match expr.pexp_desc with
  | Pexp_apply
      ( { pexp_desc = Pexp_ident { txt = Ldot (Lident "JSX", "unsafe"); _ }; _ },
        [ (Nolabel, arg) ]
      ) ->
      extract_literal_string arg
  | _ ->
      None

let extract_jsx_int_literal expr =
  match extract_jsx_int_arg expr with
  | Some arg ->
      extract_literal_int arg
  | None ->
      None

let extract_jsx_float_literal expr =
  match expr.pexp_desc with
  | Pexp_apply
      ( { pexp_desc = Pexp_ident { txt = Ldot (Lident "JSX", "float"); _ }; _ },
        [ (Nolabel, arg) ]
      ) -> (
      match arg.pexp_desc with
      | Pexp_constant (Pconst_float (s, _)) ->
          Some (float_of_string s)
      | Pexp_constraint (inner, _) -> (
          match inner.pexp_desc with
          | Pexp_constant (Pconst_float (s, _)) ->
              Some (float_of_string s)
          | _ ->
              None
        )
      | _ ->
          None
    )
  | _ ->
      None

let analyze_expression (expr : expression) : static_part =
  List.find_map
    (fun fn -> fn ())
    [
      (fun () ->
        extract_jsx_unsafe_literal expr |> Option.map (fun s -> Static_str s)
      );
      (fun () ->
        extract_jsx_text_literal expr
        |> Option.map (fun s -> Static_str (escape_html s))
      );
      (fun () ->
        extract_literal_string expr
        |> Option.map (fun s -> Static_str (escape_html s))
      );
      (fun () ->
        extract_jsx_int_literal expr
        |> Option.map (fun i -> Static_str (string_of_int i))
      );
      (fun () ->
        extract_jsx_float_literal expr
        |> Option.map (fun f -> Static_str (Float.to_string f))
      );
      (fun () ->
        extract_jsx_string_arg expr
        |> Option.map (fun e ->
            Dynamic_string
              (check_helper_constant ~helper:"string" ~expected:"a string"
                 ~ok:(function Pconst_string _ -> true | _ -> false)
                 e
              )
        )
      );
      (fun () ->
        extract_jsx_int_arg expr
        |> Option.map (fun e ->
            Dynamic_int
              (check_helper_constant ~helper:"int" ~expected:"an int"
                 ~ok:(function Pconst_integer (_, None) -> true | _ -> false)
                 e
              )
        )
      );
      (fun () ->
        extract_jsx_float_arg expr
        |> Option.map (fun e ->
            Dynamic_float
              (check_helper_constant ~helper:"float" ~expected:"a float"
                 ~ok:(function Pconst_float _ -> true | _ -> false)
                 e
              )
        )
      );
    ]
  |> Option.value ~default:(Dynamic_element expr)

let analyze_child = function
  | Render_plan.Plain expr -> (
      match expr.pexp_desc with
      | Pexp_apply
          ( {
              pexp_desc = Pexp_ident { txt = Ldot (Lident "JSX", "format"); _ };
              _;
            },
            (Nolabel, fmt) :: args
          ) -> (
          match (fmt.pexp_desc, fmt.pexp_attributes) with
          | Pexp_constant (Pconst_string (s, _, _)), [] ->
              simple_format_parts s args
              |> Option.value ~default:[ Dynamic_format (fmt, args) ]
          | _ ->
              [ Dynamic_format (fmt, args) ]
        )
      | _ ->
          [ analyze_expression expr ]
    )
  | Render_plan.Writer plan ->
      [ Splice plan ]

let maybe_add_doctype tag_name html =
  if tag_name = "html" then
    "<!DOCTYPE html>" ^ html
  else
    html
