(* https://github.com/facebook/react/blob/97d75c9c8bcddb0daed1ed062101c7f5e9b825f4/packages/react-dom-bindings/src/shared/omittedCloseTags.js *)
let is_self_closing_tag = function
  | "area"
  | "base"
  | "br"
  | "col"
  | "embed"
  | "hr"
  | "img"
  | "input"
  | "link"
  | "meta"
  | "param"
  | "source"
  | "track"
  | "wbr"
  | "menuitem" ->
      true
  | _ ->
      false

let is_verbatim_tag = function
  | "pre" | "textarea" | "script" | "style" ->
      true
  | _ ->
      false

let is_inline_tag = function
  | "a"
  | "abbr"
  | "b"
  | "bdi"
  | "bdo"
  | "br"
  | "button"
  | "cite"
  | "code"
  | "data"
  | "del"
  | "dfn"
  | "em"
  | "embed"
  | "i"
  | "img"
  | "input"
  | "ins"
  | "kbd"
  | "label"
  | "mark"
  | "meter"
  | "output"
  | "progress"
  | "q"
  | "s"
  | "samp"
  | "select"
  | "small"
  | "span"
  | "strong"
  | "sub"
  | "sup"
  | "textarea"
  | "time"
  | "u"
  | "var"
  | "wbr" ->
      true
  | _ ->
      false

(* Escapes by copying runs of clean characters in bulk with
   [Buffer.add_substring] and only splicing in entities where needed. Clean
   strings are copied with a single [add_substring].

   These are top-level functions taking all state as arguments on purpose:
   inner recursive functions would capture [buf]/[s] and allocate a closure
   on every [escape] call, which is on the hot path of every dynamic
   string. *)
let rec escape_loop buf s length run_start i =
  if i = length then (
    if length > run_start then
      Buffer.add_substring buf s run_start (length - run_start)
  ) else
    match String.unsafe_get s i with
    | '&' ->
        escape_entity buf s length run_start i "&amp;"
    | '<' ->
        escape_entity buf s length run_start i "&lt;"
    | '>' ->
        escape_entity buf s length run_start i "&gt;"
    | '\'' ->
        escape_entity buf s length run_start i "&apos;"
    | '"' ->
        escape_entity buf s length run_start i "&quot;"
    | _ ->
        escape_loop buf s length run_start (i + 1)

and escape_entity buf s length run_start i entity =
  if i > run_start then Buffer.add_substring buf s run_start (i - run_start);
  Buffer.add_string buf entity;
  escape_loop buf s length (i + 1) (i + 1)

(* XOR turns matching bytes into zeros. Subtracting one sets their high
   bits; mask out bytes that already had a high bit. Borrows can flag an
   adjacent byte too, so only use the result to skip entire clean words. *)
let[@inline always] matching_bytes word c =
  let ones = 0x0101010101010101L in
  let repeated = Int64.mul (Int64.of_int (Char.code c)) ones in
  Int64.sub (Int64.logxor word repeated) ones

let rec skip_clean_words s limit i =
  if i > limit then
    i
  else
    let open Int64 in
    let word = String.get_int64_ne s i in
    let quotes = logor (matching_bytes word '"') (matching_bytes word '\'') in
    let angles = logor (matching_bytes word '<') (matching_bytes word '>') in
    let special = logor (logor quotes angles) (matching_bytes word '&') in
    if logand special (logand (lognot word) 0x8080808080808080L) = 0L then
      skip_clean_words s limit (i + 8)
    else
      i

let[@inline always] clean_prefix s length =
  if length >= 8 && Sys.backend_type = Sys.Native then
    skip_clean_words s (length - 8) 0
  else
    0

let escape buf s =
  let length = String.length s in
  escape_loop buf s length 0 (clean_prefix s length)

let rec first_escape s length i =
  if i = length then
    i
  else
    match String.unsafe_get s i with
    | '&' | '<' | '>' | '\'' | '"' ->
        i
    | _ ->
        first_escape s length (i + 1)

let rec write_int_digits buf n =
  if n <= -10 then (
    write_int_digits buf (n / 10);
    Buffer.add_char buf (Char.chr (Char.code '0' - (n mod 10)))
  ) else
    Buffer.add_char buf (Char.chr (Char.code '0' - n))

let write_int buf n =
  if n < 0 then Buffer.add_char buf '-';
  write_int_digits buf
    ( if n < 0 then
        n
      else
        -n
    )

type attribute =
  string * [ `Bool of bool | `Int of int | `Float of float | `String of string ]

let rec is_valid_attribute_name_from name length i =
  i = length
  ||
  match String.unsafe_get name i with
  | '\000' .. ' ' | '\127' | '"' | '\'' | '>' | '/' | '=' ->
      false
  | _ ->
      is_valid_attribute_name_from name length (i + 1)

let check_attribute_name name =
  let length = String.length name in
  if length = 0 || not (is_valid_attribute_name_from name length 0) then
    invalid_arg (Printf.sprintf "JSX: invalid attribute name %S" name)

let write_attribute out (attr : attribute) =
  check_attribute_name (fst attr);
  let write_name_and_eq name =
    Buffer.add_char out ' ';
    Buffer.add_string out name;
    Buffer.add_char out '=';
    Buffer.add_char out '"'
  in
  match attr with
  | _name, `Bool false ->
      (* false attributes don't get rendered *)
      ()
  | name, `Bool true ->
      (* true attributes render only the attribute name *)
      Buffer.add_char out ' ';
      Buffer.add_string out name
  | name, `String value ->
      write_name_and_eq name;
      escape out value;
      Buffer.add_char out '"'
  | name, `Int value ->
      write_name_and_eq name;
      write_int out value;
      Buffer.add_char out '"'
  | name, `Float value ->
      write_name_and_eq name;
      Buffer.add_string out (Float.to_string value);
      Buffer.add_char out '"'

type element =
  | Null
  | String of string
  | Int of int
  | Float of float
  | Unsafe of string (* text without encoding *)
  | Node of {
      tag : string;
      attributes : attribute list;
      children : element list;
    }
  | List of element list
  | Array of element array
  | Writer of { size : int; write : Buffer.t -> unit }

let string txt = String txt
let text = string
let format fmt = Printf.ksprintf string fmt
let unsafe txt = Unsafe txt
let null = Null
let int i = Int i
let float f = Float f
let list arr = List arr
let array arr = Array arr
let fragment ~(children : element) () = children
let node tag attributes children = Node { tag; attributes; children }
let writer size write = Writer { size; write }

let rec write_attributes out = function
  | [] ->
      ()
  | attr :: rest ->
      write_attribute out attr;
      write_attributes out rest

let rec write_list out = function
  | [] ->
      ()
  | x :: xs ->
      write out x;
      write_list out xs

and write out = function
  | Null ->
      ()
  | Writer w ->
      w.write out
  | List list ->
      write_list out list
  | Node { tag; attributes; _ } when is_self_closing_tag tag ->
      Buffer.add_char out '<';
      Buffer.add_string out tag;
      write_attributes out attributes;
      Buffer.add_string out " />"
  | Node { tag; attributes; children } ->
      if tag = "html" then Buffer.add_string out "<!DOCTYPE html>";
      Buffer.add_char out '<';
      Buffer.add_string out tag;
      write_attributes out attributes;
      Buffer.add_char out '>';
      write_list out children;
      Buffer.add_string out "</";
      Buffer.add_string out tag;
      Buffer.add_char out '>'
  | String text ->
      escape out text
  | Unsafe text ->
      Buffer.add_string out text
  | Int i ->
      write_int out i
  | Float f ->
      Buffer.add_string out (Float.to_string f)
  | Array arr ->
      for i = 0 to Array.length arr - 1 do
        write out (Array.unsafe_get arr i)
      done

(* Writers may render recursively or concurrently. Only a completed render
   can return its buffer to the slot. *)
let max_cached_output = 256 * 1024

let take_buffer slot size =
  let cached =
    if size <= max_cached_output then
      Atomic.exchange slot None
    else
      None
  in
  match cached with Some _ -> cached | None -> Some (Buffer.create size)

let finish_render slot size spare =
  let out = Option.get spare in
  let html = Buffer.contents out in
  if size <= max_cached_output && String.length html <= max_cached_output then (
    Buffer.clear out;
    Atomic.set slot spare
  );
  html

(* Unrelated pages can share a hint. Require two similar large results before
   preallocating, and keep only their sizes, independently of buffer checkout. *)
type size_estimate = { hint : int; peak : int; confirmed : bool; missed : bool }

let last_size : size_estimate option Atomic.t = Atomic.make None
let max_estimate = 8 * 1024 * 1024

let update_estimate previous hint length =
  let next =
    if length <= max_cached_output then
      match previous with
      | Some e when e.hint <> hint && not e.missed ->
          Some { e with missed = true }
      | _ ->
          None
    else if length > max_estimate then
      None
    else
      match previous with
      | Some e when e.hint = hint && abs (length - e.peak) <= e.peak / 4 ->
          if e.confirmed && (not e.missed) && length <= e.peak then
            previous
          else
            Some
              {
                hint;
                peak = max length e.peak;
                confirmed = true;
                missed = false;
              }
      | _ ->
          Some { hint; peak = length; confirmed = false; missed = false }
  in
  if next != previous then
    ignore (Atomic.compare_and_set last_size previous next)

let render_buffered hint element =
  let previous = Atomic.get last_size in
  let capacity =
    match previous with
    | Some e when e.confirmed && e.hint = hint ->
        min max_estimate (e.peak + (e.peak / 32))
    | _ ->
        hint
  in
  let slot = Spare_slot.get () in
  let spare = take_buffer slot capacity in
  write (Option.get spare) element;
  let html = finish_render slot capacity spare in
  if hint <= max_cached_output then
    update_estimate previous hint (String.length html);
  html

let render element =
  match element with
  | Null ->
      ""
  | Writer w ->
      render_buffered w.size element
  | Unsafe out ->
      (* The ppx compiles most elements down to [Unsafe html], render is a
         no-op in that case: return the string without copying. *)
      out
  | String text ->
      let length = String.length text in
      let i = first_escape text length (clean_prefix text length) in
      if i = length then
        text
      else
        let size = length + 16 in
        let slot = Spare_slot.get () in
        let spare = take_buffer slot size in
        escape_loop (Option.get spare) text length 0 i;
        finish_render slot size spare
  | Int i ->
      Int.to_string i
  | Float f ->
      Float.to_string f
  | element ->
      render_buffered 256 element

let render_to_channel (chan : out_channel) element =
  let out = Buffer.create 256 in
  write out element;
  Buffer.output_buffer chan out

let render_streaming ?(chunk_size = 4096) (write_fn : string -> unit) element =
  if chunk_size <= 0 then
    invalid_arg
      (Printf.sprintf
         "JSX.render_streaming: chunk_size must be positive, got %d" chunk_size
      );
  let out = Buffer.create chunk_size in
  let flush_if_full () =
    if Buffer.length out >= chunk_size then (
      write_fn (Buffer.contents out);
      Buffer.clear out
    )
  in
  (* Mirrors [write], with flush points after leaves and tag boundaries so
     chunks are emitted as soon as [chunk_size] bytes are available instead
     of buffering the whole document. *)
  let rec go element =
    match element with
    | Null ->
        ()
    | Writer w ->
        w.write out;
        flush_if_full ()
    | List list ->
        List.iter go list
    | Array arr ->
        Array.iter go arr
    | String text ->
        escape out text;
        flush_if_full ()
    | Unsafe text ->
        Buffer.add_string out text;
        flush_if_full ()
    | Int i ->
        write_int out i;
        flush_if_full ()
    | Float f ->
        Buffer.add_string out (Float.to_string f);
        flush_if_full ()
    | Node { tag; attributes; _ } when is_self_closing_tag tag ->
        Buffer.add_char out '<';
        Buffer.add_string out tag;
        List.iter (write_attribute out) attributes;
        Buffer.add_string out " />";
        flush_if_full ()
    | Node { tag; attributes; children } ->
        if tag = "html" then Buffer.add_string out "<!DOCTYPE html>";
        Buffer.add_char out '<';
        Buffer.add_string out tag;
        List.iter (write_attribute out) attributes;
        Buffer.add_char out '>';
        flush_if_full ();
        List.iter go children;
        Buffer.add_string out "</";
        Buffer.add_string out tag;
        Buffer.add_char out '>';
        flush_if_full ()
  in
  go element;
  if Buffer.length out > 0 then write_fn (Buffer.contents out)

module Pretty = struct
  type doc = { node : node; flat_width : int option }

  and node =
    | Empty
    | Text of string
    | Soft_line
    | Hard_line
    | Concat of doc list
    | Nest of int * doc
    | Group of doc

  type mode = Flat | Broken

  type frame = Doc of int * mode * doc | Docs of int * mode * doc list

  type layout =
    | End
    | Invalid
    | Emit_text of string * layout Lazy.t
    | Emit_line of int * layout Lazy.t

  let saturating_add left right =
    if left > max_int - right then
      max_int
    else
      left + right

  let add_flat_width left right =
    match (left, right) with
    | Some left, Some right ->
        Some (saturating_add left right)
    | None, _ | _, None ->
        None

  let empty = { node = Empty; flat_width = Some 0 }

  let text value =
    if value = "" then
      empty
    else
      { node = Text value; flat_width = Some (String.length value) }

  let raw value =
    if value = "" then
      empty
    else if String.contains value '\n' then
      { node = Text value; flat_width = None }
    else
      { node = Text value; flat_width = Some (String.length value) }

  let break = { node = Soft_line; flat_width = Some 0 }
  let hard_line = { node = Hard_line; flat_width = None }

  let concat docs =
    match docs with
    | [] ->
        empty
    | [ doc ] ->
        doc
    | docs ->
        let flat_width =
          List.fold_left
            (fun width doc -> add_flat_width width doc.flat_width)
            (Some 0) docs
        in
        { node = Concat docs; flat_width }

  let nest amount doc =
    if amount = 0 then
      doc
    else
      { node = Nest (amount, doc); flat_width = doc.flat_width }

  let group doc = { node = Group doc; flat_width = doc.flat_width }

  let remaining_width width column =
    if column > width then
      -1
    else
      width - column

  let rec select width column frames =
    match frames with
    | [] ->
        lazy End
    | Doc (indent, mode, doc) :: rest -> (
        match doc.node with
        | Empty ->
            select width column rest
        | Text value ->
            lazy
              (Emit_text
                 ( value,
                   select width
                     (saturating_add column (String.length value))
                     rest
                 )
              )
        | Soft_line when mode = Flat ->
            select width column rest
        | Soft_line ->
            lazy (Emit_line (indent, select width indent rest))
        | Hard_line when mode = Flat ->
            lazy Invalid
        | Hard_line ->
            lazy (Emit_line (indent, select width indent rest))
        | Concat docs ->
            select width column (Docs (indent, mode, docs) :: rest)
        | Nest (amount, child) ->
            select width column
              (Doc (saturating_add indent amount, mode, child) :: rest)
        | Group child when mode = Flat ->
            select width column (Doc (indent, Flat, child) :: rest)
        | Group child -> (
            let broken () =
              select width column (Doc (indent, Broken, child) :: rest)
            in
            let remaining = remaining_width width column in
            match child.flat_width with
            | None ->
                broken ()
            | Some flat_width when flat_width > remaining ->
                broken ()
            | Some _ ->
                (* Include the continuation so adjacent groups and fragments
                   cannot make a locally fitting group overflow the line. *)
                let candidate =
                  select width column (Doc (indent, Flat, child) :: rest)
                in
                if fits remaining candidate then
                  candidate
                else
                  broken ()
          )
      )
    | Docs (_, _, []) :: rest ->
        select width column rest
    | Docs (indent, mode, doc :: docs) :: rest ->
        select width column
          (Doc (indent, mode, doc) :: Docs (indent, mode, docs) :: rest)

  and fits remaining layout =
    if remaining < 0 then
      false
    else
      match Lazy.force layout with
      | Invalid ->
          false
      | End | Emit_line _ ->
          true
      | Emit_text (value, rest) ->
          let length = String.length value in
          length <= remaining && fits (remaining - length) rest

  let format ~width doc =
    let out = Buffer.create 256 in
    let layout = ref (select width 0 [ Doc (0, Broken, doc) ]) in
    let finished = ref false in
    while not !finished do
      match Lazy.force !layout with
      | End ->
          finished := true
      | Invalid ->
          assert false
      | Emit_text (value, rest) ->
          Buffer.add_string out value;
          layout := rest
      | Emit_line (indent, rest) ->
          Buffer.add_char out '\n';
          Buffer.add_string out (String.make indent ' ');
          layout := rest
    done;
    Buffer.contents out
end

let pp ?(width = 80) element =
  let open Pretty in
  let map_docs f values = List.rev (List.rev_map f values) in
  let separate separator = function
    | [] ->
        []
    | doc :: docs ->
        List.fold_left
          (fun result doc -> doc :: separator :: result)
          [ doc ] docs
        |> List.rev
  in
  let escape_to_string s =
    let buf = Buffer.create (String.length s) in
    escape buf s;
    Buffer.contents buf
  in
  let text_with_newlines s =
    concat (separate hard_line (map_docs text (String.split_on_char '\n' s)))
  in
  let is_text_like = function
    | String _ | Int _ | Float _ | Unsafe _ | Null | Writer _ ->
        true
    | Node _ | List _ | Array _ ->
        false
  in
  let doc_of_attribute (attr : attribute) =
    check_attribute_name (fst attr);
    match attr with
    | _, `Bool false ->
        empty
    | name, `Bool true ->
        text (" " ^ name)
    | name, `String value ->
        text (" " ^ name ^ "=\"" ^ escape_to_string value ^ "\"")
    | name, `Int value ->
        text (" " ^ name ^ "=\"" ^ Int.to_string value ^ "\"")
    | name, `Float value ->
        text (" " ^ name ^ "=\"" ^ Float.to_string value ^ "\"")
  in
  let doc_of_attributes attrs = concat (map_docs doc_of_attribute attrs) in
  let rec has_text_content = function
    | Null | Node _ ->
        false
    | String _ | Int _ | Float _ | Unsafe _ | Writer _ ->
        true
    | List elements ->
        List.exists has_text_content elements
    | Array arr ->
        Array.exists has_text_content arr
  in
  let rec is_inline_content = function
    | Null ->
        false
    | Node { tag; _ } ->
        is_inline_tag tag
    | String _ | Int _ | Float _ | Unsafe _ | Writer _ ->
        true
    | List elements ->
        List.exists is_inline_content elements
    | Array arr ->
        Array.exists is_inline_content arr
  in
  let rec doc_of = function
    | Null ->
        empty
    | String s ->
        text_with_newlines (escape_to_string s)
    | Int i ->
        text (Int.to_string i)
    | Float f ->
        text (Float.to_string f)
    | Unsafe s ->
        raw s
    | Writer _ as w ->
        raw (render w)
    | List elements ->
        doc_of_children elements
    | Array arr ->
        doc_of_children (Array.to_list arr)
    | Node { tag; _ } as element when is_verbatim_tag tag || is_inline_tag tag
      ->
        raw (render element)
    | Node { tag; attributes; _ } when is_self_closing_tag tag ->
        concat [ text ("<" ^ tag); doc_of_attributes attributes; text " />" ]
    | Node { tag; attributes; children } -> (
        let prefix =
          if tag = "html" then
            concat [ text "<!DOCTYPE html>"; hard_line ]
          else
            empty
        in
        let open_tag =
          concat [ text ("<" ^ tag); doc_of_attributes attributes; text ">" ]
        in
        let close_tag = text ("</" ^ tag ^ ">") in
        match children with
        | [] ->
            concat [ prefix; open_tag; close_tag ]
        | _
          when List.for_all is_text_like children
               || List.exists has_text_content children ->
            concat [ prefix; open_tag; doc_of_children children; close_tag ]
        | _ ->
            let children_doc = doc_of_block_children children in
            concat
              [
                prefix;
                group
                  (concat
                     [
                       open_tag;
                       nest 2 (concat [ break; children_doc ]);
                       break;
                       close_tag;
                     ]
                  );
              ]
      )
  and doc_of_children elements = concat (map_docs doc_of elements)
  and doc_of_block_children elements =
    let elements =
      List.filter (function Null -> false | _ -> true) elements
    in
    match elements with
    | [] ->
        empty
    | first :: rest ->
        let _, docs =
          List.fold_left
            (fun (previous, docs) el ->
              let docs =
                if is_inline_content previous && is_inline_content el then
                  doc_of el :: docs
                else
                  doc_of el :: break :: docs
              in
              (el, docs)
            )
            (first, [ doc_of first ])
            rest
        in
        concat (List.rev docs)
  in
  format ~width (doc_of element)
