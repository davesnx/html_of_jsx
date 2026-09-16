# Worklog: html_of_jsx render performance

Session: 2026-09-16, branch `autoresearch/render-perf-2026-09-16`, base `f3039e2`.
Coordinator worktree: `.workplace/worktrees/autoresearch/coordinator`.
Candidate worktrees: `.workplace/worktrees/autoresearch/batch-<N>/candidate-<M>`.
Patches: `.workplace/worktrees/autoresearch/patches/`.

## Data summary

Harness: `experiments/harness/harness.ml`, nine dynamic scenarios from
`bench/scenarios`, median of 9 timed batches (~100 ms each) per scenario,
pinned to core 7. `total_us` = sum of medians. Digest of rendered HTML per
scenario gates correctness.

## Key Insights

- Generated code for dynamic-attribute elements is call-heavy (18 Buffer
  calls for `<div id class>`).
- Component boundaries cost a Buffer + two full copies of the child HTML.
- Optional attributes are dropped when mixed with dynamic labelled
  attributes (correctness bug, `static_analysis.ml` `analyze_attributes`).

## Next Ideas

See `autoresearch.ideas.md`.

## Runs

### Run 1, batch 0: baseline - total_us=833.1 (KEEP)
- Timestamp: 2026-09-16 22:20
- Base: f3039e2
- Candidate: baseline
- Files: none
- Result: total_us 833.1 (median of 824.2, 828.7, 837.5, 880.1);
  table 162, ecommerce 180, blog 114, props_heavy 137, wide_tree 107,
  deep_tree 89, form 18, dashboard 17, shallow_tree 7; minor_words 303k,
  major_words 416k; table_prebuilt 0.002
- Insight: blog is the noisy scenario (112-149). Others within 1%.
- Next: batch 1 with coalesced static fragments, digit writer for ints,
  writer-closure elements.

### Run 2, batch 1: coalesce-static-fragments - total_us=790.4 (RUNNER_UP)
- Timestamp: 2026-09-16 22:43
- Base: c2de07e
- Candidate: sha256:36db772b422d3f240191cb65194012a7545420caca6cb5c91ce4293d62878719
- Files: ppx/ppx.ml, ppx/static_analysis.ml, test/Test_reason.re, cram lower.t, static-opt.t
- Result: 790.4 (-5.1% vs baseline); props_heavy 137 -> 125, form 18 -> 15,
  table 162 -> 151, wide_tree 107 -> 103. Allocation unchanged.
  Quiet runs 790.4, 788.6, 772.4; two runs disturbed by concurrent builds.
- Insight: `<div id class>` goes from 18 Buffer calls to 5. Gains are on
  attribute-heavy scenarios. Also unifies the optional/dynamic attribute
  paths and fixes the dropped-optional-attribute bug.
- Next: rebase onto the writer-closure winner (batch 2).

### Run 3, batch 1: write-int-digits - total_us=788.1 (RUNNER_UP)
- Timestamp: 2026-09-16 22:43
- Base: c2de07e
- Candidate: sha256:aa686e994ede0955cc6492b828c2b5c0dddafba574d0e78a674d6bed7fde1cab
- Files: lib/JSX.ml, lib/JSX.mli, ppx/ppx.ml, test/Test_without_transformation.ml, cram lower.t, static-opt.t
- Result: 788.1 (-5.4%); table 162 -> 145, dashboard 17.4 -> 16.1,
  shallow 7.3 -> 6.1. Quiet runs 788.0, 781.9, 788.1.
- Insight: micro-loop 3-digit int: Int.to_string 44 ns, digit writer 11 ns,
  Bytes fill 15 ns. Int.to_string is C snprintf.
- Next: rebase onto the writer-closure winner (batch 2); make the inner
  loop a top-level function to avoid a closure per call.

### Run 4, batch 1: writer-closures - total_us=661.2 (KEEP, aac5bd8)
- Timestamp: 2026-09-16 22:43
- Base: c2de07e
- Candidate: sha256:8ff427ea6c3b32ff3c3cc05a1b8def27982dba11767d76439ec0f44b521e5819
- Files: lib/JSX.ml, lib/JSX.mli, ppx/ppx.ml, test/Test_mlx.mlx, cram component.t, lower.t, static-opt.t, upper.t
- Result: 661.2 (-20.6%); runs 661.2, 637.4, coordinator remeasure 676.2.
  ecommerce 180 -> 135, blog 114 -> 81, deep_tree 89 -> 29, dashboard
  17 -> 14. minor_words 303k -> 111k, major_words 416k -> 243k.
  table_prebuilt_us 0.002 -> 123 (expected: writes deferred to render).
- Insight: component boundaries were the dominant cost (Buffer + contents
  copy + add_string copy per call). Hoisting user expressions into lets
  keeps eager evaluation; only the writes move into the closure. The
  splicer now merges let-chains, so literal trees still become one closure.
  Requires ppxlib >= 0.36 (matches `Pexp_function` with a params list);
  dune-project says >= 0.25.
- Next: batch 2 = coalescing and write_int rebased on aac5bd8, plus an
  adaptive initial capacity in `render` to kill the doubling chain.

### Run 5, batch 2: coalesce-static-fragments-rebased - total_us=607.7 (RUNNER_UP)
- Timestamp: 2026-09-16 22:55
- Base: aac5bd8
- Candidate: sha256:86ff98ea6eb959e29bdb12ed37fb15746f8b18baa980c71561fa166723c7c674
- Files: ppx/ppx.ml, ppx/static_analysis.ml, test/Test_reason.re, cram lower.t, static-opt.t
- Result: 607.7 (-8.1% vs 661.2); runs 607.7, 609.1, worker 602.6.
- Insight: on writer closures the Buffer call count matters more (no more
  per-element buffer cost to hide behind). Net -273 lines.
- Next: combination test with the batch winner (files are disjoint).

### Run 6, batch 2: write-int-digits-rebased - total_us=623.3 (RUNNER_UP)
- Timestamp: 2026-09-16 22:55
- Base: aac5bd8
- Candidate: sha256:b446876c22d74443e6d2c6b26580c39ae46379dcae5dd401dae42457899f72b6
- Files: lib/JSX.ml, lib/JSX.mli, ppx/ppx.ml, test/Test_without_transformation.ml, cram lower.t, static-opt.t
- Result: 623.3 (-5.7%); runs 622.3, 625.6, 623.3. table 149 -> 137.
- Insight: stable 5-6% in two batches; loses to bigger structural wins.
- Next: re-apply in batch 3.

### Run 7, batch 2: adaptive-render-capacity - total_us=499.8 (KEEP, 62e75c7)
- Timestamp: 2026-09-16 22:58
- Base: aac5bd8
- Candidate: sha256:3c715d91341b26d9762c3dbdf931284c19fdf6d2d85e71cf0d1ed2cc35a22dbc
- Files: lib/JSX.ml, test/Test_without_transformation.ml
- Result: 499.8 (-24.4% vs 661.2); runs 501.2, 499.8, 495.6, coordinator
  507.7. major_words 243k -> 122k. ecommerce 135 -> 98, blog 81 -> 58,
  table 149 -> 112. mixed_us 160 -> 176 (3 KB page after a 137 KB page
  allocates 137 KB; the 137 KB page after the 3 KB one doubles again).
- Insight: the outer buffer's doubling chain (major-heap allocations plus
  memcpy) was the largest remaining cost, larger than estimated. The
  harness renders one page type in a loop, which is the best case for a
  last-size hint; the new `mixed` monitor exposes the mixed-traffic cost.
  Committed together with the mixed-monitor harness change (the
  `git apply --3way` had staged the patch, so the first commit took both).
- Next: key the hint by call site (batch 3).

### Run 8, batch 2: combo adaptive-capacity + coalesce - total_us=470.4 (KEEP, 8899e5f)
- Timestamp: 2026-09-16 23:00
- Base: 62e75c7
- Candidate: sha256:86ff98ea... (run 5 patch, applied on 62e75c7)
- Files: ppx/ppx.ml, ppx/static_analysis.ml, test/Test_reason.re, cram lower.t, static-opt.t
- Result: alternating with the best on the same core: combo 470.4, 470.0,
  475.6 vs best 510.2, 507.5, 507.0 (-7.3%). Coordinator gate 485.7.
- Insight: machine load (loadavg 120-150 on 512 cores) shifts absolute
  numbers by 10-50% between minutes; only alternating same-window
  comparisons are trustworthy. Earlier non-alternating runs made the combo
  look equal to the best.
- Next: segment 1 with `mixed` in the primary metric.

### Run 9, batch 0 (segment 1): baseline-segment1 - total_us=654.5 (KEEP, 4775dea)
- Timestamp: 2026-09-16 23:03
- Base: 4775dea
- Candidate: baseline
- Files: experiments/harness/harness.ml, experiments/expected_digests.txt
- Result: total_us now = nine scenarios + mixed: 654.5, 654.7, 650.6.
  mixed 175.5, table 109.6, shallow 4.8, minor 124k, major 215k.
- Insight: segment 1 exists so a per-call-site hint can win on the primary
  metric by fixing mixed_us while leaving the single-page scenarios equal.
- Next: batch 3 = write_int (third rebase), keyed render hint,
  closure-free `write`.
