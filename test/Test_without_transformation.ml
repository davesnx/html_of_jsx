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

let escape_long_strings =
  test "escape_long_strings" @@ fun () ->
  let prefix = String.make 128 'a' in
  let buf = Buffer.create 256 in
  let check text expected =
    Buffer.clear buf;
    Buffer.add_char buf ':';
    JSX.escape buf text;
    assert_string (Buffer.contents buf) (":" ^ expected);
    assert_string (JSX.render (JSX.string text)) expected
  in
  for length = 7 to 31 do
    let clean = String.make length 'a' in
    check clean clean;
    for offset = 0 to length - 1 do
      let before = String.make offset '\255' in
      let after = String.make (length - offset - 1) '\000' in
      check (before ^ "&" ^ after) (before ^ "&amp;" ^ after)
    done
  done;
  for offset = 0 to 7 do
    let before = prefix ^ String.make offset '\255' in
    let after = String.make (7 - offset) '\000' in
    for byte = 0 to 255 do
      let c = Char.chr byte in
      let escaped =
        match c with
        | '&' ->
            "&amp;"
        | '<' ->
            "&lt;"
        | '>' ->
            "&gt;"
        | '"' ->
            "&quot;"
        | '\'' ->
            "&apos;"
        | _ ->
            String.make 1 c
      in
      check (before ^ String.make 1 c ^ after) (before ^ escaped ^ after)
    done;
    check (before ^ "&") (before ^ "&amp;");
    check (before ^ "<&" ^ prefix ^ ">") (before ^ "&lt;&amp;" ^ prefix ^ "&gt;")
  done

let render_nested_writer =
  test "render_nested_writer" @@ fun () ->
  let inner = JSX.node "b" [] [ JSX.string "a & b" ] in
  let outer =
    JSX.writer 1 (fun buf ->
        Buffer.add_string buf "before";
        Buffer.add_string buf (JSX.render inner);
        Buffer.add_string buf "after"
    )
  in
  let first = JSX.render outer in
  assert_string (JSX.render inner) "<b>a &amp; b</b>";
  assert_string first "before<b>a &amp; b</b>after"

let render_after_writer_exception =
  test "render_after_writer_exception" @@ fun () ->
  let broken =
    JSX.writer 1 (fun buf ->
        Buffer.add_string buf "partial";
        raise Exit
    )
  in
  Alcotest.check_raises "writer exception" Exit (fun () ->
      ignore (JSX.render broken)
  );
  assert_string (JSX.render (JSX.node "br" [] [])) "<br />"

let render_repeated_large_writer =
  test "render_repeated_large_writer" @@ fun () ->
  let check_allocated page expected =
    let before = Gc.allocated_bytes () in
    let result = JSX.render page in
    let allocated = Gc.allocated_bytes () -. before in
    assert_string result expected;
    allocated
  in
  let chunk = String.make 4096 'a' in
  let page =
    JSX.writer 128 (fun buf ->
        for _ = 1 to 128 do
          Buffer.add_string buf chunk
        done
    )
  in
  let expected = String.make (128 * String.length chunk) 'a' in
  let length = float_of_int (String.length expected) in
  assert_string (JSX.render page) expected;
  let second = check_allocated page expected in
  let allocated = check_allocated page expected in
  if allocated >= second then Alcotest.fail "expected less buffer growth";
  if allocated < 2. *. length || allocated > 2.5 *. length then
    Alcotest.failf "expected a fresh buffer and output, allocated %.0f bytes"
      allocated;
  let small = JSX.writer 128 (fun buf -> Buffer.add_string buf "small") in
  assert_string (JSX.render small) "small";
  if check_allocated small "small" >= length then
    Alcotest.fail "stale large size estimate"

let render_to_channel_reuses_buffer =
  test "render_to_channel_reuses_buffer" @@ fun () ->
  let text = JSX.string (String.make 1024 'a') in
  let page = JSX.list (List.init 64 (fun _ -> text)) in
  let expected = JSX.render page in
  let path = Filename.temp_file "render_to_channel" ".html" in
  Fun.protect
    ~finally:(fun () -> Sys.remove path)
    (fun () ->
      let allocated =
        Out_channel.with_open_bin path (fun channel ->
            JSX.render_to_channel channel page;
            let before = Gc.allocated_bytes () in
            JSX.render_to_channel channel page;
            Gc.allocated_bytes () -. before
        )
      in
      assert_string
        (In_channel.with_open_bin path In_channel.input_all)
        (expected ^ expected);
      if allocated >= float_of_int (String.length expected) then
        Alcotest.failf "expected a reused buffer, allocated %.0f bytes"
          allocated
    )

let large_channel_page_keeps_render_buffer =
  test "large_channel_page_keeps_render_buffer" @@ fun () ->
  let text = JSX.string (String.make 1024 'a') in
  let page kilobytes = JSX.list (List.init kilobytes (fun _ -> text)) in
  let small = page 100 in
  let large = page 300 in
  Out_channel.with_open_bin Filename.null @@ fun channel ->
  for _ = 1 to 3 do
    ignore (JSX.render small);
    JSX.render_to_channel channel large
  done;
  let before = Gc.allocated_bytes () in
  let length = String.length (JSX.render small) in
  let allocated = Gc.allocated_bytes () -. before in
  if allocated > 1.5 *. float_of_int length then
    Alcotest.failf "expected only the output, allocated %.0f bytes" allocated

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

let render_int_attribute =
  test "render_int_attribute" @@ fun () ->
  let div = JSX.node "div" [ ("tabindex", `Int min_int) ] [] in
  assert_string (JSX.render div)
    ("<div tabindex=\"" ^ string_of_int min_int ^ "\"></div>")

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
      escape_long_strings;
      render_nested_writer;
      render_after_writer_exception;
      render_repeated_large_writer;
      render_to_channel_reuses_buffer;
      large_channel_page_keeps_render_buffer;
      render_int_child;
      render_int_attribute;
    ]
  )
