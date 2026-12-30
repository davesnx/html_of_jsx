  $ ../ppx.sh --output re input.re
  let switch_role = JSX.unsafe("<div role=\"switch\"></div>");
  $ ../ppx.sh --output re --flags="-disable-static-opt" input.re | grep 'switch_ =>'
        | `switch_ => "switch"
  $ ../ppx.sh --output re dynamic.re | grep -c 'switch_ =>'
  1
  $ ../ppx.sh --output re --flags="-disable-static-opt" dynamic.re | grep -c 'switch_ =>'
  1
  $ ../ppx.sh --output re quoted.re | grep -c '__html_poly'
  0
  [1]
