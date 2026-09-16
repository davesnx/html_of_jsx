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
