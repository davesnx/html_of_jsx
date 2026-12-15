open Ppxlib
open Ast_builder.Default

type binding = pattern * expression

type op =
  | Literal of string
  | Select of expression * string * string
  | Element of expression
  | Code of expression

type t = {
  loc : Location.t;
  size : int;
  bindings : binding list;
  ops : op list;
}

type lowered = Plain of expression | Writer of t

let buffer_name = "__html_buf"
let buffer ~loc = evar ~loc buffer_name

let create ~loc ~size chunks =
  let bindings = List.concat_map fst chunks in
  let append op acc =
    match (op, acc) with
    | Literal "", _ ->
        acc
    | Literal a, Literal b :: rest ->
        Literal (a ^ b) :: rest
    | _ ->
        op :: acc
  in
  let ops =
    List.fold_right
      (fun (_, ops) acc -> List.fold_right append ops acc)
      chunks []
  in
  Writer { loc; size; bindings; ops }

let with_bindings ~loc bindings body =
  List.fold_right
    (fun (pat, expr) acc ->
      [%expr
        let [%p pat] = [%e expr] in
        [%e acc]]
    )
    bindings body

let body { loc; ops; _ } =
  let buf = buffer ~loc in
  let append e = [%expr Stdlib.Buffer.add_string [%e buf] [%e e]] in
  let emit = function
    | Literal s ->
        append (estring ~loc s)
    | Select (test, yes, no) ->
        append
          [%expr
            if [%e test] then
              [%e estring ~loc yes]
            else
              [%e estring ~loc no]]
    | Element e ->
        [%expr JSX.write [%e buf] [%e e]]
    | Code e ->
        e
  in
  List.fold_right
    (fun op rest ->
      [%expr
        [%e emit op];
        [%e rest]]
    )
    ops [%expr ()]

let emit = function
  | Plain e ->
      e
  | Writer ({ loc; bindings; size; _ } as plan) ->
      let closure =
        pexp_fun ~loc Nolabel None (pvar ~loc buffer_name) (body plan)
      in
      with_bindings ~loc bindings
        [%expr JSX.writer [%e eint ~loc size] [%e closure]]
