let failures = ref 0

let compare_cases ~suite opt noopt =
  List.iter2
    (fun (name, opt_html, expected) (name', noopt_html, _) ->
      assert (name = name');
      if opt_html <> noopt_html then (
        incr failures;
        Printf.printf "MISMATCH %s/%s\n  optimized:   %s\n  unoptimized: %s\n"
          suite name opt_html noopt_html
      );
      match expected with
      | Some expected when expected <> noopt_html ->
          incr failures;
          Printf.printf
            "UNEXPECTED %s/%s\n  expected:    %s\n  unoptimized: %s\n" suite
            name expected noopt_html
      | _ ->
          ()
    )
    opt noopt

let check_indexed () =
  let render f n =
    match f n with
    | exception Invalid_argument msg ->
        Error msg
    | element ->
        let first = JSX.render element in
        assert (JSX.render element = first);
        Ok first
  in
  List.iter2
    (fun opt noopt ->
      List.iter
        (fun n ->
          if render opt n <> render noopt n then
            failwith (Printf.sprintf "Indexed output differs at n=%d" n)
        )
        [ -1; 0; 1; 2; 3; 4; 9; 10; 11; 99; 100; 101; 999; 1000; 1001 ]
    )
    Indexed_opt.cases Indexed_noopt.cases;
  assert (render Indexed_opt.page 100_001 = render Indexed_noopt.page 100_001);
  let calls = ref [] in
  let element = Indexed_opt.with_effects (fun i -> calls := i :: !calls) 3 in
  assert (!calls = [ 2; 1; 0 ]);
  assert (JSX.render element = JSX.render element);
  assert (!calls = [ 2; 1; 0 ])

let () =
  check_indexed ();
  compare_cases ~suite:"core" Corpus_opt.cases Corpus_noopt.cases;
  compare_cases ~suite:"react" Corpus_react_opt.cases Corpus_react_noopt.cases;
  if !failures > 0 then (
    Printf.printf "%d failure(s)\n" !failures;
    exit 1
  )
