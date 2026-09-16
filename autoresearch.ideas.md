# Ideas backlog

Ordered by expected gain. Remove entries once tried (record the result in
`experiments/worklog.md`).

Tried in batch 1: writer closures (kept), coalesce static fragments and
write_int (runner-ups, being rebased in batch 2). Batch 2 also tries the
adaptive `render` capacity below.

- **Outer buffer growth**: the outermost element doubles from a few KB to
  256 KB (Table). Batch 2 tries a process-wide last-render-size hint in
  `render`. Alternatives: per-call-site size memo (`ref` hoisted to the
  structure level by the PPX), or a chunked output type that concatenates
  once at the end.
- **Render cache on `Writer`** (semantics, not primary metric): a mutable
  `rendered : string option` field filled by the top-level `render` would
  make repeated renders of the same element value free again
  (`table_prebuilt_us` back to ~0) at one extra word per writer. For the
  author to decide; it does not move `total_us`.
- **`write_int` without a closure**: the batch 1 version allocates a small
  closure per call (`let rec go` captures `buf`); a top-level `go buf n`
  avoids it, like `escape_loop`.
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
