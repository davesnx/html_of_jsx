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
  | "acronym"
  | "b"
  | "bdi"
  | "bdo"
  | "big"
  | "br"
  | "button"
  | "cite"
  | "code"
  | "data"
  | "del"
  | "dfn"
  | "em"
  | "embed"
  | "font"
  | "i"
  | "img"
  | "input"
  | "ins"
  | "kbd"
  | "label"
  | "map"
  | "mark"
  | "meter"
  | "nobr"
  | "object"
  | "output"
  | "picture"
  | "progress"
  | "q"
  | "ruby"
  | "s"
  | "samp"
  | "select"
  | "slot"
  | "small"
  | "span"
  | "strike"
  | "strong"
  | "sub"
  | "sup"
  | "textarea"
  | "time"
  | "tspan"
  | "tt"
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
  | Writer of { size : int; write : sink -> Buffer.t -> unit }

and sink = { out : Buffer.t; chunk_size : int; emit : string -> unit }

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
let sink_writer size write = Writer { size; write }

let[@inline always] flush_if_full sink =
  if Buffer.length sink.out >= sink.chunk_size then (
    sink.emit (Buffer.contents sink.out);
    Buffer.clear sink.out
  )

let writer size write =
  sink_writer size (fun sink buf ->
      write buf;
      flush_if_full sink
  )

let rec write_attributes out = function
  | [] ->
      ()
  | attr :: rest ->
      write_attribute out attr;
      write_attributes out rest

let rec write_children sink = function
  | [] ->
      ()
  | x :: xs ->
      write_child sink x;
      write_children sink xs

and write_child sink element =
  let out = sink.out in
  match element with
  | Null ->
      ()
  | Writer w ->
      flush_if_full sink;
      w.write sink out
  | List list ->
      write_children sink list
  | Node { tag; attributes; _ } when is_self_closing_tag tag ->
      Buffer.add_char out '<';
      Buffer.add_string out tag;
      write_attributes out attributes;
      Buffer.add_string out " />";
      flush_if_full sink
  | Node { tag; attributes; children } ->
      if tag = "html" then Buffer.add_string out "<!DOCTYPE html>";
      Buffer.add_char out '<';
      Buffer.add_string out tag;
      write_attributes out attributes;
      Buffer.add_char out '>';
      flush_if_full sink;
      write_children sink children;
      Buffer.add_string out "</";
      Buffer.add_string out tag;
      Buffer.add_char out '>';
      flush_if_full sink
  | String text ->
      escape out text;
      flush_if_full sink
  | Unsafe text ->
      Buffer.add_string out text;
      flush_if_full sink
  | Int i ->
      write_int out i;
      flush_if_full sink
  | Float f ->
      Buffer.add_string out (Float.to_string f);
      flush_if_full sink
  | Array arr ->
      for i = 0 to Array.length arr - 1 do
        write_child sink (Array.unsafe_get arr i)
      done

let write out element =
  write_child { out; chunk_size = max_int; emit = ignore } element

(* Writers may render recursively or concurrently. Only a completed render
   can return its buffer to the slot. *)
let max_cached_output = 256 * 1024
let render_spare = Spare_slot.create ()
let channel_spare = Spare_slot.create ()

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
  let slot = Spare_slot.get render_spare in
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
        let slot = Spare_slot.get render_spare in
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
  let slot = Spare_slot.get channel_spare in
  let spare = take_buffer slot 256 in
  let out = Option.get spare in
  write out element;
  Buffer.output_buffer chan out;
  if Buffer.length out <= max_cached_output then (
    Buffer.clear out;
    Atomic.set slot spare
  )

let render_streaming ?(chunk_size = 4096) (write_fn : string -> unit) element =
  if chunk_size <= 0 then
    invalid_arg
      (Printf.sprintf
         "JSX.render_streaming: chunk_size must be positive, got %d" chunk_size
      );
  let out = Buffer.create chunk_size in
  write_child { out; chunk_size; emit = write_fn } element;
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

  let is_inline_level tag =
    match String.lowercase_ascii tag with
    | "audio" | "canvas" | "iframe" | "math" | "noscript" | "svg" | "video" ->
        true
    | tag ->
        is_inline_tag tag

  type tree =
    | Text_run of doc
    | Split_verbatim of doc
    | Atom of { inline : bool; doc : doc }
    | Block of { tag : string; open_tag : doc; children : tree list }
    | Doctype

  type open_element = {
    name : string;
    start : int;
    content_start : int;
    outer : tree list;
  }

  let doctype = "<!DOCTYPE html>"

  let has_raw_content = function
    | "script"
    | "style"
    | "textarea"
    | "title"
    | "iframe"
    | "noembed"
    | "noframes" ->
        true
    | _ ->
        false

  let is_unsupported_tag = function
    | "plaintext" | "xmp" | "listing" ->
        true
    | _ ->
        false

  let is_space = function
    | ' ' | '\t' | '\n' | '\r' | '\012' ->
        true
    | _ ->
        false

  let is_attribute_name_char = function
    | '\000' .. ' ' | '\127' | '"' | '\'' | '>' | '/' | '=' ->
        false
    | _ ->
        true

  let is_letter = function 'a' .. 'z' | 'A' .. 'Z' -> true | _ -> false

  let is_tag_name_char = function
    | '0' .. '9' | '-' | '_' | ':' | '.' ->
        true
    | c ->
        is_letter c

  let rec is_svg_content = function
    | [] ->
        false
    | { name; _ } :: rest -> (
        match String.lowercase_ascii name with
        | "svg" ->
            true
        | "foreignobject" | "desc" | "title" ->
            false
        | _ ->
            is_svg_content rest
      )

  let mentions_verbatim_tag html =
    List.exists
      (fun part ->
        let length = String.length part in
        let rec name_end i =
          if i < length && is_tag_name_char part.[i] then
            name_end (i + 1)
          else
            i
        in
        is_verbatim_tag (String.lowercase_ascii (String.sub part 0 (name_end 0)))
      )
      (String.split_on_char '<' html)

  let ends_inside_tag html =
    let length = String.length html in
    let rec outside i =
      match String.index_from_opt html i '<' with
      | None ->
          false
      | Some i ->
          inside (i + 1)
    and inside i =
      if i >= length then
        true
      else
        match html.[i] with
        | '>' ->
            outside (i + 1)
        | ('"' | '\'') as quote when html.[i - 1] = '=' -> (
            match String.index_from_opt html (i + 1) quote with
            | None ->
                true
            | Some i ->
                inside (i + 1)
          )
        | _ ->
            inside (i + 1)
    in
    outside 0

  let parse s =
    let length = String.length s in
    let slice start stop = String.sub s start (stop - start) in
    let starts_with prefix i =
      let n = String.length prefix in
      i + n <= length && String.sub s i n = prefix
    in
    let rec skip accepts i =
      if i < length && accepts s.[i] then
        skip accepts (i + 1)
      else
        i
    in
    let rec tag_end i =
      let j = skip is_space i in
      if starts_with ">" j then
        Some (j + 1, false)
      else if starts_with "/>" j then
        Some (j + 2, true)
      else
        let name_end = skip is_attribute_name_char j in
        if j = i || name_end = j then
          None
        else if starts_with "=\"" name_end || starts_with "='" name_end then
          Option.bind
            (String.index_from_opt s (name_end + 2) s.[name_end + 1])
            (fun quote -> tag_end (quote + 1))
        else if starts_with "=" name_end then
          None
        else
          tag_end name_end
    in
    let rec raw_content_end name i =
      match String.index_from_opt s i '<' with
      | None ->
          None
      | Some j ->
          let close = "</" ^ name in
          let n = String.length close in
          if starts_with (close ^ ">") j then
            Some (j + n + 1)
          else if
            starts_with "<!--" j
            || j + n <= length
               && String.lowercase_ascii (String.sub s j n)
                  = String.lowercase_ascii close
          then
            None
          else
            raw_content_end name (j + 1)
    in
    let atom tag start stop =
      Atom { inline = is_inline_level tag; doc = raw (slice start stop) }
    in
    let rec content i siblings stack =
      if i = length then
        if stack = [] then
          Some (List.rev siblings)
        else
          None
      else if s.[i] <> '<' then
        let stop =
          Option.value (String.index_from_opt s i '<') ~default:length
        in
        content stop (Text_run (raw (slice i stop)) :: siblings) stack
      else if starts_with "</" i then
        close i siblings stack
      else if starts_with (doctype ^ "<html") i then
        content (i + String.length doctype) (Doctype :: siblings) stack
      else
        open_ i siblings stack
    and close i children = function
      | { name; start; content_start; outer } :: stack
        when starts_with ("</" ^ name ^ ">") i ->
          let stop = i + String.length name + 3 in
          let tag = String.lowercase_ascii name in
          let tree =
            if is_inline_tag tag || is_verbatim_tag tag then
              atom tag start stop
            else
              Block
                {
                  tag = name;
                  open_tag = text (slice start content_start);
                  children = List.rev children;
                }
          in
          content stop (tree :: outer) stack
      | _ ->
          None
    and open_ start siblings stack =
      let name_end = skip is_tag_name_char (start + 1) in
      let name = slice (start + 1) name_end in
      let tag = String.lowercase_ascii name in
      if name = "" || (not (is_letter name.[0])) || is_unsupported_tag tag then
        None
      else
        match tag_end name_end with
        | None ->
            None
        | Some (stop, self_closed) ->
            if
              is_self_closing_tag tag
              || (self_closed && (tag = "svg" || is_svg_content stack))
            then
              content stop (atom tag start stop :: siblings) stack
            else if self_closed then
              None
            else if has_raw_content tag then
              Option.bind (raw_content_end name stop) (fun stop ->
                  content stop (atom tag start stop :: siblings) stack
              )
            else
              content stop []
                ({ name; start; content_start = stop; outer = siblings }
                :: stack
                )
    in
    content 0 [] []
end

let pp ?(width = 80) element =
  let open Pretty in
  let map_docs f values = List.rev (List.rev_map f values) in
  let escape_to_string s =
    let buf = Buffer.create (String.length s) in
    escape buf s;
    Buffer.contents buf
  in
  let text_with_newlines s =
    match map_docs text (String.split_on_char '\n' s) with
    | [] ->
        empty
    | first :: rest ->
        concat (first :: List.concat_map (fun doc -> [ hard_line; doc ]) rest)
  in
  let open_tag tag attributes =
    let buf = Buffer.create 64 in
    Buffer.add_char buf '<';
    Buffer.add_string buf tag;
    write_attributes buf attributes;
    Buffer.add_char buf '>';
    text (Buffer.contents buf)
  in
  let trees_of_markup html =
    match parse html with
    | Some (_ :: _ as trees) ->
        trees
    | Some [] ->
        [ Text_run empty ]
    | None when mentions_verbatim_tag html || ends_inside_tag html ->
        [ Split_verbatim (raw html) ]
    | None ->
        [ Text_run (raw html) ]
  in
  let rec trees_of = function
    | Null ->
        []
    | String s ->
        [ Text_run (text_with_newlines (escape_to_string s)) ]
    | Int i ->
        [ Text_run (text (Int.to_string i)) ]
    | Float f ->
        [ Text_run (text (Float.to_string f)) ]
    | Unsafe html ->
        trees_of_markup html
    | Writer _ as writer ->
        trees_of_markup (render writer)
    | List elements ->
        List.concat_map trees_of elements
    | Array elements ->
        List.concat_map trees_of (Array.to_list elements)
    | Node { tag; _ } as element
      when is_verbatim_tag tag || is_inline_tag tag || is_self_closing_tag tag
      ->
        [ Atom { inline = is_inline_tag tag; doc = raw (render element) } ]
    | Node { tag; attributes; children } ->
        let open_tag = open_tag tag attributes in
        let children = List.concat_map trees_of children in
        let block = Block { tag; open_tag; children } in
        if tag = "html" then
          [ Doctype; block ]
        else
          [ block ]
  in
  let is_text = function Text_run _ | Split_verbatim _ -> true | _ -> false in
  let is_split_verbatim = function Split_verbatim _ -> true | _ -> false in
  let is_inline = function
    | Text_run _ | Split_verbatim _ ->
        true
    | Atom { inline; _ } ->
        inline
    | Block { tag; _ } ->
        is_inline_level tag
    | Doctype ->
        false
  in
  let rec unbroken_doc_of = function
    | Text_run doc | Split_verbatim doc | Atom { doc; _ } ->
        doc
    | Doctype ->
        text doctype
    | Block { tag; open_tag; children } ->
        concat
          [
            open_tag;
            concat (map_docs unbroken_doc_of children);
            text ("</" ^ tag ^ ">");
          ]
  in
  let rec doc_of = function
    | Text_run doc | Split_verbatim doc | Atom { doc; _ } ->
        doc
    | Doctype ->
        concat [ text doctype; hard_line ]
    | Block { tag; open_tag; children } -> (
        let close_tag = text ("</" ^ tag ^ ">") in
        match children with
        | first :: rest when not (List.exists is_text children) ->
            group
              (concat
                 [
                   open_tag;
                   nest 2 (concat [ break; doc_of_block_children first rest ]);
                   break;
                   close_tag;
                 ]
              )
        | _ ->
            concat [ open_tag; doc_of_children children; close_tag ]
      )
  and doc_of_children children =
    if List.exists is_split_verbatim children then
      concat (map_docs unbroken_doc_of children)
    else
      concat (map_docs doc_of children)
  and doc_of_block_children first rest =
    let _, docs =
      List.fold_left
        (fun (previous, docs) tree ->
          let docs =
            if is_inline previous && is_inline tree then
              doc_of tree :: docs
            else
              doc_of tree :: break :: docs
          in
          (tree, docs)
        )
        (first, [ doc_of first ])
        rest
    in
    concat (List.rev docs)
  in
  format ~width (doc_of_children (trees_of element))
