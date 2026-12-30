let render_pages domain =
  let failures = ref 0 in
  for i = 1 to 5_000 do
    let text = Printf.sprintf "%d-%d " domain i in
    let body = String.concat "" (List.init (1 + (i mod 40)) (fun _ -> text)) in
    let inner = JSX.node "b" [] [ JSX.string body ] in
    let page =
      JSX.writer 64 (fun buf ->
          Buffer.add_string buf text;
          Buffer.add_string buf (JSX.render inner);
          Buffer.add_string buf text
      )
    in
    let broken =
      JSX.writer 64 (fun buf ->
          Buffer.add_string buf text;
          raise Exit
      )
    in
    ( if i mod 10 = 0 then
        match JSX.render broken with _ -> incr failures | exception Exit -> ()
    );
    if JSX.render page <> text ^ "<b>" ^ body ^ "</b>" ^ text then incr failures
  done;
  !failures

let () =
  let domains =
    List.init 4 (fun domain -> Domain.spawn (fun () -> render_pages domain))
  in
  let failures =
    List.fold_left (fun total domain -> total + Domain.join domain) 0 domains
  in
  if failures > 0 then (
    Printf.printf "FAIL: %d wrong pages across 4 domains\n" failures;
    exit 1
  )
