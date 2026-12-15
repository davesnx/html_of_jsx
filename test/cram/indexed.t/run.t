Only the pure template gets a single output allocation.

  $ ../ppx.sh --output ml input.re > optimized.ml
  $ awk '/^let / { fn = $2 } /Bytes.create/ { print fn }' optimized.ml
  page

  $ ../ppx.sh --output ml --flags=-disable-static-opt input.re > disabled.ml
  $ awk '/Bytes.create/' disabled.ml
