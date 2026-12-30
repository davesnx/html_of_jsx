let single_empty_tag =
  test "single_empty_tag" @@ fun () ->
  let div = JSX.node "div" [] [] in
  assert_string (JSX.render div) "<div></div>"

let empty_string_attribute =
  test "empty_string_attribute" @@ fun () ->
  let div = JSX.node "div" [ ("class", `String "") ] [] in
  assert_string (JSX.render div) "<div class=\"\"></div>"

let string_attributes =
  test "string_attributes" @@ fun () ->
  let a =
    JSX.node "a"
      [ ("href", `String "google.html"); ("target", `String "_blank") ]
      []
  in
  assert_string (JSX.render a) "<a href=\"google.html\" target=\"_blank\"></a>"

let bool_attributes =
  test "bool_attributes" @@ fun () ->
  let a =
    JSX.node "input"
      [
        ("disabled", `Bool false);
        ("checked", `Bool true);
        ("name", `String "cheese");
        ("type", `String "checkbox");
      ]
      []
  in
  assert_string (JSX.render a)
    "<input checked name=\"cheese\" type=\"checkbox\" />"

let truthy_attributes =
  test "truthy_attributes" @@ fun () ->
  let component = JSX.node "input" [ ("aria-hidden", `String "true") ] [] in
  assert_string (JSX.render component) "<input aria-hidden=\"true\" />"

let self_closing_tag =
  test "self_closing_tag" @@ fun () ->
  let input = JSX.node "input" [] [] in
  assert_string (JSX.render input) "<input />"

let dom_element_innerHtml =
  test "dom_element_innerHtml" @@ fun () ->
  let p = JSX.node "p" [] [ JSX.string "text" ] in
  assert_string (JSX.render p) "<p>text</p>"

let children =
  test "children" @@ fun () ->
  let children = JSX.node "div" [] [] in
  let div = JSX.node "div" [] [ children ] in
  assert_string (JSX.render div) "<div><div></div></div>"

let no_ignore_unkwnown_attributes_on_jsx =
  test "no_ignore_unkwnown_attributes_on_jsx" @@ fun () ->
  let div =
    JSX.node "div"
      [
        ("suppressContentEditableWarning", `Bool true);
        ("key", `String "uniqueKeyId");
      ]
      []
  in
  assert_string (JSX.render div)
    "<div suppressContentEditableWarning key=\"uniqueKeyId\"></div>"

let ignore_nulls =
  test "ignore_nulls" @@ fun () ->
  let div = JSX.node "div" [] [] in
  let span = JSX.node "span" [] [] in
  let component = JSX.node "div" [] [ div; span; JSX.null ] in
  assert_string (JSX.render component) "<div><div></div><span></span></div>"

let list_and_texts =
  test "list_and_texts" @@ fun () ->
  let component =
    JSX.node "div" [] [ JSX.list [ JSX.string "foo"; JSX.string "bar" ] ]
  in
  assert_string (JSX.render component) "<div>foobar</div>"

let list =
  test "list" @@ fun () ->
  let component =
    JSX.node "p" []
      [
        JSX.list
          [
            JSX.node "span" [] [ JSX.string "foo" ];
            JSX.node "span" [] [ JSX.string "bar" ];
          ];
      ]
  in
  assert_string (JSX.render component) "<p><span>foo</span><span>bar</span></p>"

let inline_styles =
  test "inline_styles" @@ fun () ->
  let component =
    JSX.node "button" [ ("style", `String "color: red; border: none") ] []
  in
  assert_string (JSX.render component)
    "<button style=\"color: red; border: none\"></button>"

let encode_attributes =
  test "encode_attributes" @@ fun () ->
  let component =
    JSX.node "div"
      [ ("data-user-path", `String "what/the/path"); ("about", `String "\' <") ]
      [ JSX.string "& \"" ]
  in
  assert_string (JSX.render component)
    "<div data-user-path=\"what/the/path\" about=\"&apos; &lt;\">&amp; \
     &quot;</div>"

let make ~name () =
  JSX.node "button"
    [
      ("onclick", `String "doFunction('foo');");
      ("name", `String (name : string));
    ]
    []

let event =
  test "event" @@ fun () ->
  assert_string
    (JSX.render (make ~name:"json" ()))
    "<button onclick=\"doFunction(&apos;foo&apos;);\" name=\"json\"></button>"

let className =
  test "className" @@ fun () ->
  let div = JSX.node "div" [ ("class", `String "lol") ] [] in
  assert_string (JSX.render div) "<div class=\"lol\"></div>"

let className_2 =
  test "className_2" @@ fun () ->
  let component =
    JSX.node "div"
      [ ("class", `String "flex xs:justify-center overflow-hidden") ]
      []
  in
  assert_string (JSX.render component)
    "<div class=\"flex xs:justify-center overflow-hidden\"></div>"

let render_with_doc_type =
  test "render_svg" @@ fun () ->
  let div =
    JSX.node "div" []
      [ JSX.node "span" [] [ JSX.string "This is valid HTML5" ] ]
  in
  assert_string (JSX.render div) "<div><span>This is valid HTML5</span></div>"

let jsx_unsafe =
  test "jsx_unsafe" @@ fun () ->
  let js_script =
    {| function showCopyToClipboardMessage() { var el = document.getElementById("copy_to_clipboard_message"); el.classList.remove("hidden"); setTimeout(() => { el.classList.add("hidden"); }, 3000); } |}
  in
  let app = JSX.node "script" [] [ JSX.unsafe js_script ] in
  assert_string (JSX.render app)
    "<script> function showCopyToClipboardMessage() { var el = \
     document.getElementById(\"copy_to_clipboard_message\"); \
     el.classList.remove(\"hidden\"); setTimeout(() => { \
     el.classList.add(\"hidden\"); }, 3000); } </script>"

let format_text =
  test "format_text" @@ fun () ->
  let app = JSX.node "p" [] [ JSX.format "Hello %s %c %i 100%%" "<b>" '<' 7 ] in
  assert_string (JSX.render app) "<p>Hello &lt;b&gt; &lt; 7 100%</p>"

let render_svg =
  test "render_svg" @@ fun () ->
  let path =
    JSX.node "path"
      [
        ( "d",
          `String
            "M 5 3 C 3.9069372 3 3 3.9069372 3 5 L 3 19 C 3 20.093063 \
             3.9069372 21 5 21 L 19 21 C 20.093063 21 21 20.093063 21 19 L 21 \
             12 L 19 12 L 19 19 L 5 19 L 5 5 L 12 5 L 12 3 L 5 3 z M 14 3 L 14 \
             5 L 17.585938 5 L 8.2929688 14.292969 L 9.7070312 15.707031 L 19 \
             6.4140625 L 19 10 L 21 10 L 21 3 L 14 3 z"
        );
      ]
      []
  in
  let svg =
    JSX.node "svg"
      [
        ("height", `String "24px");
        ("width", `String "24px");
        ("viewBox", `String "0 0 24 24");
        ("xmlns", `String "http://www.w3.org/2000/svg");
      ]
      [ path ]
  in
  assert_string (JSX.render svg)
    "<svg height=\"24px\" width=\"24px\" viewBox=\"0 0 24 24\" \
     xmlns=\"http://www.w3.org/2000/svg\"><path d=\"M 5 3 C 3.9069372 3 3 \
     3.9069372 3 5 L 3 19 C 3 20.093063 3.9069372 21 5 21 L 19 21 C 20.093063 \
     21 21 20.093063 21 19 L 21 12 L 19 12 L 19 19 L 5 19 L 5 5 L 12 5 L 12 3 \
     L 5 3 z M 14 3 L 14 5 L 17.585938 5 L 8.2929688 14.292969 L 9.7070312 \
     15.707031 L 19 6.4140625 L 19 10 L 21 10 L 21 3 L 14 3 z\"></path></svg>"

let render_streaming_chunks =
  test "render_streaming_chunks" @@ fun () ->
  (* A tree big enough to overflow a tiny chunk_size: chunks must be emitted
     incrementally and concatenate to the same output as [render]. *)
  let items =
    List.init 50 (fun i ->
        JSX.node "li"
          [ ("class", `String "item") ]
          [ JSX.string (Printf.sprintf "item %d & more" i) ]
    )
  in
  let ul = JSX.node "ul" [] items in
  let chunks = ref [] in
  JSX.render_streaming ~chunk_size:64
    (fun chunk -> chunks := chunk :: !chunks)
    ul;
  let streamed = String.concat "" (List.rev !chunks) in
  assert_string streamed (JSX.render ul);
  if List.length !chunks < 2 then
    Alcotest.fail "expected render_streaming to emit multiple chunks"

let render_streaming_small_document_single_chunk =
  test "render_streaming_small_document_single_chunk" @@ fun () ->
  let div = JSX.node "div" [] [ JSX.string "hello" ] in
  let chunks = ref [] in
  JSX.render_streaming (fun chunk -> chunks := chunk :: !chunks) div;
  assert_string (String.concat "" (List.rev !chunks)) "<div>hello</div>"

let render_clean_string_no_copy =
  test "render_clean_string_no_copy" @@ fun () ->
  (* Clean strings are returned without copying *)
  let text = "no escapable characters here" in
  let rendered = JSX.render (JSX.string text) in
  assert_string rendered text;
  if not (rendered == text) then
    Alcotest.fail "expected physical equality for clean string render"

let render_escaped_string =
  test "render_escaped_string" @@ fun () ->
  assert_string
    (JSX.render (JSX.string "a < b & 'c'"))
    "a &lt; b &amp; &apos;c&apos;"

(* Reference escaper, independent of [JSX]'s implementation, to compare
   against for the escape-scan coverage below. *)
let reference_escape s =
  let buf = Buffer.create (String.length s) in
  String.iter
    (fun c ->
      match c with
      | '&' ->
          Buffer.add_string buf "&amp;"
      | '<' ->
          Buffer.add_string buf "&lt;"
      | '>' ->
          Buffer.add_string buf "&gt;"
      | '\'' ->
          Buffer.add_string buf "&apos;"
      | '"' ->
          Buffer.add_string buf "&quot;"
      | c ->
          Buffer.add_char buf c
    )
    s;
  Buffer.contents buf

let check_escape s =
  assert_string (JSX.render (JSX.string s)) (reference_escape s)

let filler i = Char.chr (Char.code 'a' + (i mod 26))

let escape_empty_string =
  test "escape_empty_string" @@ fun () -> check_escape ""

let escape_clean_strings_various_lengths =
  test "escape_clean_strings_various_lengths" @@ fun () ->
  for len = 0 to 17 do
    check_escape (String.init len filler)
  done

let escape_special_at_every_position =
  test "escape_special_at_every_position" @@ fun () ->
  let len = 17 in
  List.iter
    (fun special ->
      for pos = 0 to len - 1 do
        check_escape
          (String.init len (fun i ->
               if i = pos then
                 special
               else
                 filler i
           )
          )
      done
    )
    [ '&'; '<'; '>'; '\''; '"' ]

let escape_all_specials_adjacent =
  test "escape_all_specials_adjacent" @@ fun () ->
  check_escape "&<>'\"";
  check_escape ("before" ^ "&<>'\"" ^ "after")

let escape_long_clean_string =
  test "escape_long_clean_string" @@ fun () ->
  check_escape (String.init 10_000 filler)

let render_size_hint_does_not_change_output =
  test "render_size_hint_does_not_change_output" @@ fun () ->
  (* [render] remembers the last rendered length and reuses it as the next
     buffer's initial capacity: that hint must never leak into the output,
     for a small render, a large one, or a small one again after a large
     hint was recorded. *)
  let small = JSX.writer 8 (fun buf -> Buffer.add_string buf "<p>hi</p>") in
  let write_large buf =
    for _ = 1 to 5000 do
      Buffer.add_string buf "<span>x</span>"
    done
  in
  let large = JSX.writer 8 write_large in
  let expected_large =
    let buf = Buffer.create 1 in
    write_large buf;
    Buffer.contents buf
  in
  assert_string (JSX.render small) "<p>hi</p>";
  assert_string (JSX.render large) expected_large;
  assert_string (JSX.render small) "<p>hi</p>"

let render_int_child =
  test "render_int_child" @@ fun () ->
  let check n =
    let div = JSX.node "div" [] [ JSX.int n ] in
    assert_string (JSX.render div) ("<div>" ^ string_of_int n ^ "</div>")
  in
  List.iter check [ 0; 1; 9; 10; 99; 100; -1; -10; max_int; min_int ];
  let state = Random.State.make [| 42 |] in
  for _ = 1 to 300 do
    check (Random.State.bits state - (1 lsl 29))
  done

let tests =
  ( "render",
    [
      single_empty_tag;
      empty_string_attribute;
      string_attributes;
      bool_attributes;
      truthy_attributes;
      self_closing_tag;
      dom_element_innerHtml;
      children;
      no_ignore_unkwnown_attributes_on_jsx;
      ignore_nulls;
      inline_styles;
      list;
      list_and_texts;
      encode_attributes;
      event;
      className;
      className_2;
      render_with_doc_type;
      render_svg;
      jsx_unsafe;
      format_text;
      render_streaming_chunks;
      render_streaming_small_document_single_chunk;
      render_clean_string_no_copy;
      render_escaped_string;
      escape_empty_string;
      escape_clean_strings_various_lengths;
      escape_special_at_every_position;
      escape_all_specials_adjacent;
      escape_long_clean_string;
      render_size_hint_does_not_change_output;
      render_int_child;
    ]
  )
