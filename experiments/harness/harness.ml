(* Lean render benchmark for the autoresearch loop.

   Prints [METRIC name=value] lines (microseconds per render, median of
   repeated timed batches) and [CHECK name=md5 len=n] lines so a candidate
   that changes the rendered HTML is rejected. *)

let scenarios =
  [
    ("dashboard", Scenarios.Dashboard.render);
    ("blog", Scenarios.Blog.render);
    ("table", Scenarios.Table.render);
    ("ecommerce", Scenarios.Ecommerce.render);
    ("form", Scenarios.Form.render);
    ("deep_tree", Scenarios.DeepTree.render);
    ("wide_tree", Scenarios.WideTree.render);
    ("shallow_tree", Scenarios.ShallowTree.render);
    ("props_heavy", Scenarios.PropsHeavy.render);
    (* Alternates a 137 KB page with a 3 KB page so a render-size heuristic
       that only learns from the previous render is exposed here. Part of
       the primary metric since segment 1. *)
    ( "mixed",
      fun () ->
        ignore (Sys.opaque_identity (Scenarios.Table.render ()));
        Scenarios.ShallowTree.render ()
    );
  ]

(* Monitored but not part of the primary metric: both are ~0 today because
   the PPX collapses them to constants. Regressions here show a semantic
   trade-off (for example lazy rendering) rather than a slowdown. *)
let monitors =
  [
    ("table_prebuilt", Scenarios.Table.render_prebuilt);
    ("trivial", Scenarios.Trivial.render);
  ]

let repeats = ref 9
let target_batch_s = ref 0.1
let digests_only = ref false

let () =
  Arg.parse
    [
      ("--repeats", Arg.Set_int repeats, "timed batches per scenario");
      ( "--batch-seconds",
        Arg.Set_float target_batch_s,
        "target wall time per timed batch"
      );
      ("--digests-only", Arg.Set digests_only, "print only CHECK lines");
    ]
    ignore "harness [--repeats n] [--batch-seconds s] [--digests-only]"

let median xs =
  let a = Array.of_list xs in
  Array.sort compare a;
  let n = Array.length a in
  if n mod 2 = 1 then
    a.(n / 2)
  else
    (a.((n / 2) - 1) +. a.(n / 2)) /. 2.0

let time_batch render iters =
  let t0 = Unix.gettimeofday () in
  for _ = 1 to iters do
    ignore (Sys.opaque_identity (render ()))
  done;
  let t1 = Unix.gettimeofday () in
  (t1 -. t0) *. 1e6 /. float_of_int iters

let alloc_per_op render iters =
  Gc.full_major ();
  let before = Gc.quick_stat () in
  for _ = 1 to iters do
    ignore (Sys.opaque_identity (render ()))
  done;
  let after = Gc.quick_stat () in
  let n = float_of_int iters in
  ( (after.minor_words -. before.minor_words) /. n,
    (after.major_words -. before.major_words) /. n
  )

let measure render =
  for _ = 1 to 50 do
    ignore (Sys.opaque_identity (render ()))
  done;
  let probe = time_batch render 20 in
  let iters =
    max 20 (int_of_float (!target_batch_s *. 1e6 /. Float.max probe 0.01))
  in
  let iters = min iters 200_000 in
  let samples = List.init !repeats (fun _ -> time_batch render iters) in
  let minor, major = alloc_per_op render (min iters 2000) in
  (median samples, minor, major)

let () =
  let all = scenarios @ monitors in
  List.iter
    (fun (name, render) ->
      let html = render () in
      Printf.printf "CHECK %s=%s len=%d\n" name
        (Digest.to_hex (Digest.string html))
        (String.length html)
    )
    all;
  if not !digests_only then (
    let total = ref 0.0 in
    let minor_total = ref 0.0 in
    let major_total = ref 0.0 in
    List.iter
      (fun (name, render) ->
        let us, minor, major = measure render in
        total := !total +. us;
        minor_total := !minor_total +. minor;
        major_total := !major_total +. major;
        Printf.printf "METRIC %s_us=%.3f\n" name us;
        Printf.printf "METRIC %s_minor_words=%.1f\n" name minor
      )
      scenarios;
    List.iter
      (fun (name, render) ->
        let us, _, _ = measure render in
        Printf.printf "METRIC %s_us=%.4f\n" name us
      )
      monitors;
    Printf.printf "METRIC minor_words=%.1f\n" !minor_total;
    Printf.printf "METRIC major_words=%.1f\n" !major_total;
    Printf.printf "METRIC total_us=%.3f\n" !total
  )
