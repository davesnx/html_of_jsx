open Ppxlib
open Ast_builder.Default
open Render_plan

module Names = Map.Make (String)

type row = {
  prefix : string;
  alternate : string;
  suffix : string;
  period : int;
  residue : int;
}

let digit_pairs =
  String.init 200 (fun offset ->
      let n = offset / 2 in
      let digit =
        if offset mod 2 = 0 then
          n / 10
        else
          n mod 10
      in
      Char.chr (Char.code '0' + digit)
  )

(* Only the index varies. Count its digits by decade, then fill backwards
   so decimal digits need neither a temporary string nor a reversal. *)
let generate ~loc ~count ~before ~after ~fallback row =
  let { prefix; alternate; suffix; period; residue } = row in
  let str = estring ~loc and int = eint ~loc in
  let outer = String.length before + String.length after in
  let width s = String.length s + String.length suffix in
  let max_width = max (width prefix) (width alternate) + 20 in
  let first =
    if residue = 0 then
      prefix
    else
      alternate
  in
  [%expr
    if
      let n = [%e count] in
      Stdlib.(
        n < 0
        || n > (Sys.max_string_length - [%e int outer]) / [%e int max_width]
      )
    then
      [%e fallback]
    else
      let __html_count = [%e count] in
      let open! Stdlib in
      if __html_count = 0 then
        JSX.unsafe [%e str (before ^ after)]
      else
        let selected =
          if __html_count <= [%e int residue] then
            0
          else
            1 + ((__html_count - 1 - [%e int residue]) / [%e int period])
        in
        let rec digits threshold acc =
          if threshold >= __html_count then
            acc
          else
            digits (threshold * 10) (acc + (__html_count - threshold))
        in
        let length =
          [%e int outer]
          + (selected * [%e int (width prefix)])
          + ((__html_count - selected) * [%e int (width alternate)])
          + digits 10 __html_count
        in
        let bytes = Bytes.create length in
        let pos = ref length in
        let literal s =
          let n = String.length s in
          pos := !pos - n;
          Bytes.blit_string s 0 bytes !pos n
        in
        let rec number n =
          if n < 10 then (
            decr pos;
            Bytes.set bytes !pos (Char.chr (Char.code '0' + n))
          ) else
            let q = n / 100 in
            let pair =
              String.get_uint16_ne [%e str digit_pairs] (2 * (n mod 100))
            in
            pos := !pos - 2;
            Bytes.set_uint16_ne bytes !pos pair;
            if q > 0 then number q
        in
        literal [%e str (suffix ^ after)];
        for i = __html_count - 1 downto 1 do
          number i;
          literal
            ( if i mod [%e int period] = [%e int residue] then
                [%e str (suffix ^ prefix)]
              else
                [%e str (suffix ^ alternate)]
            )
        done;
        number 0;
        literal [%e str (before ^ first)];
        assert (!pos = 0);
        JSX.unsafe (Bytes.unsafe_to_string bytes)]

type template =
  | Range
  | Fixed of string * string
  | Conditional of {
      label : string;
      yes : string;
      no : string;
      suffix : string;
    }

let variable = function
  | { ppat_desc = Ppat_var { txt; _ }; _ } ->
      Some txt
  | _ ->
      None

let ident = function
  | { pexp_desc = Pexp_ident { txt = Lident name; _ }; _ } ->
      Some name
  | _ ->
      None

let ( let* ) = Option.bind

let parameter = function
  | { pparam_desc = Pparam_val (label, None, pat); _ } -> (
      match pat with
      | [%pat? ()] when label = Nolabel ->
          Some (Nolabel, "")
      | _ ->
          Option.map (fun name -> (label, name)) (variable pat)
    )
  | _ ->
      None

let range params = function
  | [%expr
      List.init
        ([%e? stop] - [%e? start])
        (fun [%p? index] -> [%e? base] + [%e? offset])] -> (
      match params with
      | [ (Nolabel, a); (Nolabel, b) ] ->
          let* i = variable index in
          if
            a <> b && a <> i
            && ident start = Some a
            && ident base = Some a
            && ident stop = Some b
            && ident offset = Some i
          then
            Some Range
          else
            None
      | _ ->
          None
    )
  | _ ->
      None

let template params plan =
  let* child = List.assoc_opt (Labelled "children") params in
  match (plan.bindings, plan.ops) with
  | [ (_, v) ], [ Literal prefix; Element _; Literal suffix ]
    when ident v = Some child
         && List.length params = 2
         && List.mem (Nolabel, "") params ->
      Some (Fixed (prefix, suffix))
  | ( [ (_, test); (_, v) ],
      [ Literal a; Select (_, yes, no); Literal b; Element _; Literal suffix ] )
    when ident v = Some child
         && List.length params = 3
         && List.mem (Nolabel, "") params ->
      let* flag = ident test in
      let* label =
        List.find_map
          (function
            | Labelled label, name when name = flag && name <> child ->
                Some label
            | _ ->
                None
            )
          params
      in
      Some (Conditional { label; yes = a ^ yes ^ b; no = a ^ no ^ b; suffix })
  | _ ->
      None

let is_index i = function
  | [%expr JSX.int [%e? x]]
  | [%expr JSX.string (string_of_int [%e? x])]
  | [%expr JSX.string @@ string_of_int [%e? x]] ->
      ident x = Some i
  | _ ->
      false

let periodic i = function
  | [%expr [%e? x] mod [%e? period] == [%e? residue]]
  | [%expr [%e? x] mod [%e? period] = [%e? residue]]
    when ident x = Some i ->
      let* period = Static_analysis.extract_literal_int period in
      let* residue = Static_analysis.extract_literal_int residue in
      if period > 0 && residue >= 0 && residue < period then
        Some (period, residue)
      else
        None
  | _ ->
      None

let fixed prefix suffix =
  { prefix; alternate = prefix; suffix; period = 1; residue = 0 }

let row env i body =
  if is_index i body then
    Some (fixed "" "")
  else
    match body.pexp_desc with
    | Pexp_apply (fn, args) -> (
        let* name = ident fn in
        let* template = Names.find_opt name env in
        let* child = List.assoc_opt (Labelled "children") args in
        let* unit = List.assoc_opt Nolabel args in
        match unit with
        | [%expr ()] when name <> i && is_index i child -> (
            match template with
            | Fixed (prefix, suffix) when List.length args = 2 ->
                Some (fixed prefix suffix)
            | Conditional { label; yes; no; suffix } when List.length args = 3
              ->
                let* flag = List.assoc_opt (Labelled label) args in
                let* period, residue = periodic i flag in
                Some { prefix = yes; alternate = no; suffix; period; residue }
            | _ ->
                None
          )
        | _ ->
            None
      )
    | _ ->
        None

let collection env e =
  let* items =
    match e with
    | [%expr JSX.list [%e? items]] | [%expr [%e? items] |> JSX.list] ->
        Some items
    | _ ->
        None
  in
  match items with
  | [%expr List.init [%e? count] (fun [%p? param] -> [%e? body])] ->
      Some (count, param, body)
  | [%expr List.map (fun [%p? param] -> [%e? body]) ([%e? f] 0 [%e? count])] ->
      let* name = ident f in
      if Names.find_opt name env = Some Range then
        Some (count, param, body)
      else
        None
  | _ ->
      None

let specialize env params plan fallback =
  match (plan.bindings, plan.ops) with
  | [ (_, expr) ], [ Literal before; Element _; Literal after ] ->
      let* count, param, body = collection env expr in
      let* name = ident count in
      let* i = variable param in
      if
        (not (List.exists (fun (_, p) -> p = name) params))
        || i = "string_of_int"
      then
        None
      else
        let* row = row env i body in
        Some (generate ~loc:plan.loc ~count ~before ~after ~fallback row)
  | _ ->
      None

let intrinsic name =
  List.mem name [ "string_of_int"; "mod"; "=="; "="; "+"; "-"; "@@"; "|>" ]

let function_binding ~lower env vb =
  let rec visit params e =
    match e.pexp_desc with
    | Pexp_function (args, None, Pfunction_body body) ->
        let names = List.filter_map parameter args in
        if
          List.length names <> List.length args
          || List.exists (fun (_, p) -> intrinsic p) names
        then
          None
        else
          let* definition, body = visit (List.rev_append names params) body in
          let pexp_desc = Pexp_function (args, None, Pfunction_body body) in
          Some (definition, { e with pexp_desc })
    | _ when params = [] ->
        None
    | _ -> (
        let params = List.rev params in
        let lowered = lower e in
        let fallback = emit lowered in
        match lowered with
        | Plain _ ->
            Some (range params e, fallback)
        | Writer plan ->
            let env =
              List.fold_left (fun env (_, p) -> Names.remove p env) env params
            in
            let fast = specialize env params plan fallback in
            Some (template params plan, Option.value ~default:fallback fast)
      )
  in
  let* definition, pvb_expr = visit [] vb.pvb_expr in
  Some (definition, { vb with pvb_expr })

(* Only follow simple, nonrecursive bindings in a known lexical environment.
   An open, include, destructuring binding or functor can change name resolution. *)
let map_structure ~lower ~map_item items =
  let rec walk env = function
    | [] ->
        []
    | item :: rest as items -> (
        let next env desc = { item with pstr_desc = desc } :: walk env rest in
        let ordinary () =
          let item = map_item item in
          item :: walk env rest
        in
        match item.pstr_desc with
        | Pstr_value
            ( Nonrecursive,
              [
                ( { pvb_pat = { ppat_desc = Ppat_var { txt = name; _ }; _ }; _ }
                  as vb
                );
              ]
            )
          when not (intrinsic name) ->
            let definition, item =
              match function_binding ~lower env vb with
              | None ->
                  (None, map_item item)
              | Some (definition, vb) ->
                  ( definition,
                    { item with pstr_desc = Pstr_value (Nonrecursive, [ vb ]) }
                  )
            in
            let env =
              match definition with
              | Some d ->
                  Names.add name d env
              | None ->
                  Names.remove name env
            in
            item :: walk env rest
        | Pstr_module
            ({ pmb_name = { txt = Some name; _ }; pmb_expr = m; _ } as mb)
          when not (List.mem name [ "List"; "JSX"; "Stdlib" ]) -> (
            match m.pmod_desc with
            | Pmod_structure inner ->
                let pmb_expr =
                  { m with pmod_desc = Pmod_structure (walk env inner) }
                in
                next env (Pstr_module { mb with pmb_expr })
            | _ ->
                ordinary ()
          )
        | Pstr_type _ | Pstr_attribute _ | Pstr_exception _ | Pstr_eval _ ->
            ordinary ()
        | _ ->
            List.map map_item items
      )
  in
  walk Names.empty items
