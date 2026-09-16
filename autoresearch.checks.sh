#!/bin/bash
# Correctness gate for the autoresearch loop. Runs after every passing
# benchmark; a candidate cannot be kept when this fails.
set -euo pipefail
cd "$(dirname "$0")"

# Repository checks: build everything, unit + cram tests, formatting.
dune build --root . @all
dune build --root . @runtest
dune build --root . @fmt

# Rendered HTML must be byte-identical to the baseline for every scenario.
./_build/default/experiments/harness/harness.exe --digests-only \
  | diff - experiments/expected_digests.txt
