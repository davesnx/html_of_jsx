# Ideas backlog

Ordered by expected gain. Remove entries once tried (record the result in
`experiments/worklog.md`).

- **Writer closures** (runtime + ppx): add `Writer of (Buffer.t -> unit)`
  (or a record with a size hint) to `element`. The PPX hoists every dynamic
  sub-expression into `let` bindings in source order (keeps eager
  evaluation and exceptions at construction time), then returns
  `JSX.writer (fun __html_buf -> ops)`. Parents splice the closure body
  when the shape matches; `write`/`render` call the closure with the parent
  buffer. Removes one Buffer, one `Buffer.contents` copy and one
  `add_string` copy per component boundary. Trade-off: rendering the same
  element twice re-runs the writes (`table_prebuilt_us` goes from 0 to the
  write cost).
- **Coalesce static fragments in dynamic-attrs and optional-attrs codegen**:
  represent the open tag as parts (`Static_str "<div id=\""`,
  dynamic value, `Static_str "\" class=\""`, ...) and reuse
  `coalesce_static_parts`. Also merges `>` with static children and the
  close tag. Natural place to fix the optional+dynamic attribute drop.
- **Digit writer for ints**: `JSX.write_int buf i` writing digits into the
  buffer instead of `Buffer.add_string buf (Int.to_string i)` (C snprintf).
  Use it in `Dynamic_int`, `Int` attributes, and the runtime `write`.
- **Outer buffer growth**: the outermost element doubles from a few KB to
  256 KB (Table). Options: per-call-site size memo (`ref` hoisted to the
  structure level by the PPX), larger reserve for non-spliceable element
  children (`JSX.array`, `JSX.list`, component calls), or a chunked output
  type that concatenates once at the end.
- **Escape scan with a lookup table or 8-byte SWAR**: replace the 5-way
  character match with a 256-entry table or word-at-a-time test. Only
  matters for text-heavy scenarios (Blog).
- **`JSX.list (List.map f xs)` child**: emit `List.iter` writing each
  mapped element directly instead of allocating the intermediate list.
  Small.
- **Custom output buffer** replacing `Stdlib.Buffer` with an inlinable
  record; the blog found raw `Bytes` slower, so only worth it together with
  zero-copy `contents` when the estimate is exact. Changes the public
  `escape`/`write` signatures.
