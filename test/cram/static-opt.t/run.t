  $ ../ppx.sh --output re input.re
  let empty_div = JSX.unsafe("<div></div>");
  let div_with_class = JSX.unsafe("<div class=\"container\"></div>");
  let div_with_multiple_attrs =
    JSX.unsafe("<div id=\"main\" class=\"container\"></div>");
  let br_tag = JSX.unsafe("<br />");
  let img_tag = JSX.unsafe("<img src=\"image.png\" alt=\"An image\" />");
  let input_tag = JSX.unsafe("<input type=\"text\" name=\"field\" />");
  let nested_static = JSX.unsafe("<div><span><b>hello</b></span></div>");
  let static_with_text = JSX.unsafe("<div>hello world</div>");
  let static_formatted_text =
    JSX.unsafe("<div>Hello &lt;b&gt; &lt; 7 100%</div>");
  let unsupported_static_formatted_text = {
    let __html_v1 = 3.14;
    JSX.sink_writer(
      75,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div>");
        (
          Stdlib.Printf.ksprintf(JSX.escape(__html_buf), "Price %f", __html_v1): Stdlib.Unit.t
        );
        Stdlib.Buffer.add_string(__html_buf, "</div>");
        ();
      },
    );
  };
  let html_page =
    JSX.unsafe(
      "<!DOCTYPE html><html lang=\"en\"><head><title>Page</title></head><body></body></html>",
    );
  let static_html =
    JSX.unsafe("<!DOCTYPE html><html><body><div>static</div></body></html>");
  let dynamic_child = name => {
    let __html_v2 = name;
    JSX.sink_writer(
      75,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div>");
        JSX.escape(__html_buf, __html_v2);
        Stdlib.Buffer.add_string(__html_buf, "</div>");
        ();
      },
    );
  };
  let dynamic_two_strings = (a, b) => {
    let __html_v3 = a;
    let __html_v4 = b;
    JSX.sink_writer(
      139,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div>");
        JSX.escape(__html_buf, __html_v3);
        JSX.escape(__html_buf, __html_v4);
        Stdlib.Buffer.add_string(__html_buf, "</div>");
        ();
      },
    );
  };
  let dynamic_three_strings = (a, b, c) => {
    let __html_v5 = a;
    let __html_v6 = b;
    let __html_v7 = c;
    JSX.sink_writer(
      199,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<p>");
        JSX.escape(__html_buf, __html_v5);
        JSX.escape(__html_buf, __html_v6);
        JSX.escape(__html_buf, __html_v7);
        Stdlib.Buffer.add_string(__html_buf, "</p>");
        ();
      },
    );
  };
  let dynamic_five_strings = (a, b, c, d, e) => {
    let __html_v8 = a;
    let __html_v9 = b;
    let __html_v10 = c;
    let __html_v11 = d;
    let __html_v12 = e;
    JSX.sink_writer(
      333,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<span>");
        JSX.escape(__html_buf, __html_v8);
        JSX.escape(__html_buf, __html_v9);
        JSX.escape(__html_buf, __html_v10);
        JSX.escape(__html_buf, __html_v11);
        JSX.escape(__html_buf, __html_v12);
        Stdlib.Buffer.add_string(__html_buf, "</span>");
        ();
      },
    );
  };
  let dynamic_formatted_child = (name, initial, count) => {
    let __html_v13 = name;
    let __html_v14 = Stdlib.String.make(1, initial);
    let __html_v15 = count;
    JSX.sink_writer(
      211,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div>Hello ");
        JSX.escape(__html_buf, __html_v13);
        Stdlib.Buffer.add_string(__html_buf, " ");
        JSX.escape(__html_buf, __html_v14);
        Stdlib.Buffer.add_string(__html_buf, " ");
        JSX.write_int(__html_buf, __html_v15);
        Stdlib.Buffer.add_string(__html_buf, "</div>");
        ();
      },
    );
  };
  let dynamic_attr = className => {
    let __html_v16 = className;
    JSX.sink_writer(
      84,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div class=\"");
        JSX.escape(__html_buf, __html_v16);
        Stdlib.Buffer.add_string(__html_buf, "\"></div>");
        ();
      },
    );
  };
  let dynamic_attr_with_string_child = (className, name) => {
    let __html_v17 = className;
    let __html_v18 = name;
    JSX.sink_writer(
      148,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div class=\"");
        JSX.escape(__html_buf, __html_v17);
        Stdlib.Buffer.add_string(__html_buf, "\">");
        JSX.escape(__html_buf, __html_v18);
        Stdlib.Buffer.add_string(__html_buf, "</div>");
        ();
      },
    );
  };
  let dynamic_attr_with_formatted_child = (className, name, count) => {
    let __html_v19 = className;
    let __html_v20 = name;
    let __html_v21 = count;
    JSX.sink_writer(
      219,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div class=\"");
        JSX.escape(__html_buf, __html_v19);
        Stdlib.Buffer.add_string(__html_buf, "\">Hello ");
        JSX.escape(__html_buf, __html_v20);
        Stdlib.Buffer.add_string(__html_buf, " ");
        JSX.write_int(__html_buf, __html_v21);
        Stdlib.Buffer.add_string(__html_buf, "</div>");
        ();
      },
    );
  };
  let dynamic_attr_with_mixed_child = (className, child) => {
    let __html_v22 = className;
    let __html_v23 = child;
    JSX.sink_writer(
      148,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div class=\"");
        JSX.escape(__html_buf, __html_v22);
        Stdlib.Buffer.add_string(__html_buf, "\">");
        JSX.write_child(__html_sink, __html_v23);
        Stdlib.Buffer.add_string(__html_buf, "</div>");
        ();
      },
    );
  };
  let dynamic_bool_attr_with_child = (disabled, name) => {
    let __html_v24 = disabled;
    let __html_v25 = name;
    JSX.sink_writer(
      145,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<button");
        if (__html_v24) {
          Stdlib.Buffer.add_string(__html_buf, " disabled");
        };
        Stdlib.Buffer.add_string(__html_buf, ">");
        JSX.escape(__html_buf, __html_v25);
        Stdlib.Buffer.add_string(__html_buf, "</button>");
        ();
      },
    );
  };
  let dynamic_int_attr_with_child = (tabindex, name) => {
    let __html_v26 = tabindex;
    let __html_v27 = name;
    JSX.sink_writer(
      151,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div tabindex=\"");
        JSX.write_int(__html_buf, __html_v26);
        Stdlib.Buffer.add_string(__html_buf, "\">");
        JSX.escape(__html_buf, __html_v27);
        Stdlib.Buffer.add_string(__html_buf, "</div>");
        ();
      },
    );
  };
  let dynamic_attr_with_int_float_children = (className, count, price) => {
    let __html_v28 = className;
    let __html_v29 = count;
    let __html_v30 = price;
    JSX.sink_writer(
      212,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div class=\"");
        JSX.escape(__html_buf, __html_v28);
        Stdlib.Buffer.add_string(__html_buf, "\">");
        JSX.write_int(__html_buf, __html_v29);
        Stdlib.Buffer.add_string(
          __html_buf,
          Stdlib.Float.to_string(__html_v30),
        );
        Stdlib.Buffer.add_string(__html_buf, "</div>");
        ();
      },
    );
  };
  let optional_and_dynamic = (~id=?, ~cls, ()) => {
    let __html_v31 = id;
    let __html_v32 = cls;
    JSX.sink_writer(
      148,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div");
        switch (__html_v31) {
        | Some(v) =>
          Stdlib.Buffer.add_string(__html_buf, " id=\"");
          JSX.escape(__html_buf, v);
          Stdlib.Buffer.add_char(__html_buf, '"');
        | None => ()
        };
        Stdlib.Buffer.add_string(__html_buf, " class=\"");
        JSX.escape(__html_buf, __html_v32);
        Stdlib.Buffer.add_string(__html_buf, "\"></div>");
        ();
      },
    );
  };
  let dynamic_element = child => {
    let __html_v33 = child;
    JSX.sink_writer(
      75,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div>");
        JSX.write_child(__html_sink, __html_v33);
        Stdlib.Buffer.add_string(__html_buf, "</div>");
        ();
      },
    );
  };
  let mixed_string_element = (name, child) => {
    let __html_v34 = name;
    let __html_v35 = child;
    JSX.sink_writer(
      139,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div>");
        JSX.escape(__html_buf, __html_v34);
        JSX.write_child(__html_sink, __html_v35);
        Stdlib.Buffer.add_string(__html_buf, "</div>");
        ();
      },
    );
  };
  let multiple_static_children =
    JSX.unsafe("<ul><li>one</li><li>two</li><li>three</li></ul>");
  let disabled_button = JSX.unsafe("<button disabled></button>");
  let enabled_button = JSX.unsafe("<button></button>");
  let escaped_content =
    JSX.unsafe(
      "<div>&lt;script&gt;alert(&apos;xss&apos;)&lt;/script&gt;</div>",
    );
  let static_fragment = JSX.unsafe("<div></div><span></span>");
  let dynamic_int = count => {
    let __html_v36 = count;
    JSX.sink_writer(
      75,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<div>");
        JSX.write_int(__html_buf, __html_v36);
        Stdlib.Buffer.add_string(__html_buf, "</div>");
        ();
      },
    );
  };
  let dynamic_float = price => {
    let __html_v37 = price;
    JSX.sink_writer(
      77,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<span>");
        Stdlib.Buffer.add_string(
          __html_buf,
          Stdlib.Float.to_string(__html_v37),
        );
        Stdlib.Buffer.add_string(__html_buf, "</span>");
        ();
      },
    );
  };
  let mixed_int_string = (count, name) => {
    let __html_v38 = count;
    let __html_v39 = name;
    JSX.sink_writer(
      135,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<p>");
        JSX.write_int(__html_buf, __html_v38);
        JSX.escape(__html_buf, __html_v39);
        Stdlib.Buffer.add_string(__html_buf, "</p>");
        ();
      },
    );
  };
  let html_dynamic_child = text => {
    let __html_v40 = text;
    JSX.sink_writer(
      105,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<!DOCTYPE html><html><body>");
        JSX.escape(__html_buf, __html_v40);
        Stdlib.Buffer.add_string(__html_buf, "</body></html>");
        ();
      },
    );
  };
  let html_dynamic_attr = lang => {
    let __html_v41 = lang;
    JSX.sink_writer(
      113,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<!DOCTYPE html><html lang=\"");
        JSX.escape(__html_buf, __html_v41);
        Stdlib.Buffer.add_string(__html_buf, "\"><body></body></html>");
        ();
      },
    );
  };
  let html_optional_attr = (~lang=?, ()) => {
    let __html_v42 = lang;
    JSX.sink_writer(
      105,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<!DOCTYPE html><html");
        switch (__html_v42) {
        | Some(v) =>
          Stdlib.Buffer.add_string(__html_buf, " lang=\"");
          JSX.escape(__html_buf, v);
          Stdlib.Buffer.add_char(__html_buf, '"');
        | None => ()
        };
        Stdlib.Buffer.add_string(__html_buf, "><body></body></html>");
        ();
      },
    );
  };
  let conditional_title = selected => {
    let __html_v43 = selected ? " title=\"a&amp;b\"" : " title=\"&lt;c&gt;\"";
    JSX.sink_writer(
      77,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<span");
        Stdlib.Buffer.add_string(__html_buf, __html_v43);
        Stdlib.Buffer.add_string(__html_buf, "></span>");
        ();
      },
    );
  };
  let numbered = n => {
    let __html_v44 = JSX.list(List.init(n, i => JSX.int(i)));
    JSX.sink_writer(
      75,
      (__html_sink, __html_buf) => {
        Stdlib.Buffer.add_string(__html_buf, "<pre>");
        JSX.write_child(__html_sink, __html_v44);
        Stdlib.Buffer.add_string(__html_buf, "</pre>");
        ();
      },
    );
  };
