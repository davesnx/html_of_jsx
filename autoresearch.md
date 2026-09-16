# Autoresearch: html_of_jsx render performance

## Objective

Reduce the time to construct and render HTML for the realistic scenarios in
`bench/scenarios` (Table, Blog, E-commerce, Dashboard, Form, Props heavy,
Deep/Wide/Shallow trees). With the PPX static optimization, element
construction *is* rendering, so each scenario builds its tree inside the
timed function. Two levers are in scope:

- compile-time: what the PPX emits (`ppx/static_analysis.ml`, `ppx/ppx.ml`)
- run-time: what the emitted code calls (`lib/JSX.ml`, `lib/JSX.mli`)

Prior work (sancho.dev "Making html_of_jsx 10x faster"): static collapse to
`JSX.unsafe` literals, Buffer codegen for dynamic holes, `JSX.escape` with
bulk `add_substring`, buffer splicing of nested generated elements. Rejected
there: exact buffer-size precomputation, removing the `element` type,
inlining `escape`, replacing `Buffer` with raw `Bytes`.

## Metrics

- **Primary**: `total_us` (microseconds, lower is better): sum of per-scenario
  median render latency over the nine dynamic scenarios.
- **Secondary**: `<scenario>_us` for each scenario, `minor_words` and
  `major_words` (allocation per render, summed), `table_prebuilt_us` and
  `trivial_us` (monitor: today ~0 because render of a prebuilt or static tree
  is a pointer return; a lazy-render design would make them non-zero).

## How to Run

`./autoresearch.sh` builds the tree (`dune build --root . @all`) and runs
`experiments/harness/harness.exe` pinned to one core (`AUTORESEARCH_CORE`,
default 7). About 9 seconds. Outputs `METRIC name=value` lines plus
`CHECK scenario=md5 len=n` lines.

`./autoresearch.checks.sh` runs `@all`, `@runtest`, `@fmt`, and diffs the
rendered-HTML digests against `experiments/expected_digests.txt`.

All dune calls need `--root .` because this worktree lives under the main
checkout's directory tree.

## Files in Scope

- `ppx/static_analysis.ml`: classifies attributes and children into static
  and dynamic parts; produces `element_analysis`.
- `ppx/ppx.ml`: code generation for each analysis result (buffer, dynamic
  attrs, optional attrs, fragments), buffer splicing, size estimates.
- `lib/JSX.ml`, `lib/JSX.mli`: runtime element type, `escape`, `write`,
  `render*`, `pp`.
- `test/**`: tests may be added; cram expectations in `test/cram/*.t/run.t`
  may be re-promoted only when the change is intentional generated-code
  shape and rendered HTML is unchanged.

## Off Limits

- `bench/**` (scenarios and the CI benchmark must stay comparable).
- `experiments/expected_digests.txt` (rendered HTML must not change).
- `dune-project`, opam files, dependencies, CI config.
- Public API removals. Additions to `JSX.mli` for PPX-generated code are
  acceptable and must be documented as such.

## Constraints

- Rendered HTML byte-identical for every scenario (digest gate).
- `dune build @all`, `dune build @runtest`, `dune build @fmt` pass.
- OCaml >= 4.14 compatible (CI tests 4.14.2 and 5.4.0; no local 4.14 switch,
  so avoid post-4.14 stdlib functions; `Domain` and effects are out).
- No new dependencies.
- Keep the `-disable-static-opt` runtime path working.
- Workers do not commit; only the coordinator writes git history.

## Stop Conditions

- Target: none
- Maximum experiments: 30
- Plateau: 3 consecutive batches without improvement
- Time budget: 120 minutes
- Parallel experiments: 3

## Baseline (f3039e2, OCaml 5.5.0, no flambda, dev profile)

| scenario | us | minor words |
|---|---|---|
| table | 162 | 58k |
| ecommerce | 180 | 60k |
| blog | 114 (noisy: 112-149) | 42k |
| props_heavy | 137 | 68k |
| wide_tree | 107 | 38k |
| deep_tree | 89 | 14k |
| form | 18 | 10k |
| dashboard | 17 | 7k |
| shallow_tree | 7 | 6k |
| **total_us** | **833** | 303k minor, 416k major |

Noise: four pinned runs gave 824, 829, 838, 880. MAD about 5 us (0.6%).
Treat changes under about 2% as inconclusive and re-run.

## Where the time goes (reading the generated code)

- Every element with a dynamic attribute emits 3 Buffer calls for `<tag` +
  static attrs (one of them often `add_string ""`), 5 per dynamic attribute,
  1 for `>`, 3 for `</tag>`. `<div id class>` is 18 calls where 5 suffice.
- Every component call boundary (`table_row`, `status_badge`) allocates a
  Buffer, copies it to a string (`Buffer.contents`), wraps it in `Unsafe`,
  and the parent copies the string again with `add_string`.
- The outermost buffer grows by doubling to 256 KB for Table; the resize
  chain plus the final `Buffer.contents` are major-heap allocations (416k
  major words per render across scenarios).
- `Int.to_string` goes through C `snprintf`; Table renders 200 ints.
- Bug found while reading: `analyze_attributes` drops optional attributes
  (`?id`) when the same element also has a non-literal labelled attribute.
  `<div ?id class_=cls />` renders without `id`. Not a perf item; recorded
  in the plan.

## What's Been Tried

Batch 1 (base c2de07e, baseline 833 us):

- **Writer closures** (KEPT, aac5bd8, 661 us, -21%). `Writer of {size; write}`
  element; the PPX hoists every user expression into `let __html_vN` in
  evaluation order and returns `JSX.writer size (fun __html_buf -> ops)`;
  the splicer merges child let-chains and ops into the parent. Removes the
  Buffer, `Buffer.contents` copy and `add_string` copy at every component
  boundary. minor_words 303k -> 111k. Trade-off: rendering the same
  element value twice re-runs the writes (`table_prebuilt_us` 0 -> 123).
  Needs ppxlib >= 0.36 for the `Pexp_function` match.
- **Coalesce static fragments** (runner-up, 790 us, -5%). One
  `Buffer.add_string` per run of static text in the dynamic/optional
  attribute codegen; unifies both attribute paths and fixes the dropped
  optional attribute bug. To be rebased onto the winner.
- **write_int digit writer** (runner-up, 788 us, -5%). Replaces
  `Int.to_string` (C snprintf, ~44 ns) with a digit loop (~11 ns). To be
  rebased onto the winner.

Measurement lesson: runs taken while another worktree compiles show +30%
spikes on single scenarios. Measure only when workers are idle.

Batch 2 (base aac5bd8, best 661 us):

- **Adaptive render capacity** (KEPT, 62e75c7, 500 us, -24%). `render`
  uses `max w.size last_render_size` (an `Atomic.t`) as the initial buffer
  capacity and records the actual length afterwards. Removes the outer
  buffer's doubling chain (major_words 243k -> 122k). Cost: with
  alternating page sizes the hint is wrong every time (`mixed_us` 160 ->
  176). The harness loops one page type, which is this change's best case.
- **Coalesce static fragments, rebased** (runner-up 608 us, then KEPT as a
  combination on top of the capacity hint: 8899e5f, 470 vs 507 us in
  alternating runs, -7%). Also fixes the dropped optional attribute bug.
- **write_int, rebased** (runner-up, 623 us, -6%). Re-applied in batch 3.

Segment 1 (from 4775dea): `total_us` now also includes the `mixed`
scenario (Table then Shallow, alternating), so a hint that handles mixed
traffic can win on the primary metric. Baseline 654.5 us.

Measurement lesson 2: the host is shared (loadavg 120-150 on 512 cores);
absolute numbers drift 10-50% between minutes. Decide only from runs that
alternate candidate and current best on the same core in the same window.
