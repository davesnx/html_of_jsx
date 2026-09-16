#!/bin/bash
# Benchmark entry point for the autoresearch loop.
# Prints METRIC name=value lines. Primary metric: total_us (lower is better).
set -euo pipefail
cd "$(dirname "$0")"

# Fast rejection: the whole tree must compile (PPX, lib, tests, bench).
dune build --root . @all 2>&1

# Pin to one core so candidates are compared on the same hardware thread.
CORE="${AUTORESEARCH_CORE:-7}"
taskset -c "$CORE" ./_build/default/experiments/harness/harness.exe "$@"
