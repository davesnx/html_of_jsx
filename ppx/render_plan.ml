open Ppxlib
open Ast_builder.Default

type binding = pattern * expression

type op = Literal of string | Element of expression | Code of expression

type t = { loc : Location.t; bindings : binding list; ops : op list }

type lowered = Plain of expression | Writer of t

let buffer_name = "__html_buf"
let buffer ~loc = evar ~loc buffer_name
let sink_name = "__html_sink"

let literal s = ([], [ Literal s ])

let create ~loc chunks =
  let bindings = List.concat_map fst chunks in
  let ops = List.concat_map snd chunks in
  Writer { loc; bindings; ops }

let with_bindings ~loc bindings body =
  List.fold_right
    (fun (pat, expr) acc ->
      [%expr
        let [%p pat] = [%e expr] in
        [%e acc]]
    )
    bindings body

let merge_literals ops =
  let flush literals rest =
    match literals with
    | [] ->
        rest
    | [ s ] ->
        Literal s :: rest
    | _ ->
        Literal (String.concat "" literals) :: rest
  in
  let rec loop literals rest = function
    | [] ->
        flush literals rest
    | Literal "" :: ops ->
        loop literals rest ops
    | Literal s :: ops ->
        loop (s :: literals) rest ops
    | op :: ops ->
        loop [] (op :: flush literals rest) ops
  in
  loop [] [] (List.rev ops)

let body ~loc ops =
  let buf = buffer ~loc in
  let emit = function
    | Literal s ->
        [%expr Stdlib.Buffer.add_string [%e buf] [%e estring ~loc s]]
    | Element e ->
        [%expr JSX.write_child [%e evar ~loc sink_name] [%e e]]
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
  | Writer { loc; bindings; ops } -> (
      match merge_literals ops with
      | [] ->
          [%expr JSX.unsafe ""]
      | [ Literal s ] ->
          [%expr JSX.unsafe [%e estring ~loc s]]
      | ops ->
          let size =
            List.fold_left
              (fun n -> function
                | Literal s ->
                    n + String.length s
                | Element _ | Code _ ->
                    n + 64
                )
              0 ops
          in
          let closure =
            pexp_fun ~loc Nolabel None (pvar ~loc sink_name)
              (pexp_fun ~loc Nolabel None (pvar ~loc buffer_name) (body ~loc ops)
              )
          in
          with_bindings ~loc bindings
            [%expr JSX.sink_writer [%e eint ~loc size] [%e closure]]
    )
