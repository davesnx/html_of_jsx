let tag =
  test("tag", () => {
    let div = <div />;
    assert_string(JSX.render(div), {|<div></div>|});
  });

let empty_attribute =
  test("empty_attribute", () => {
    let div = <div class_="" />;
    assert_string(JSX.render(div), {|<div class=""></div>|});
  });

let bool_attribute =
  test("bool_attribute", () => {
    let div = <div hidden=true />;
    assert_string(JSX.render(div), {|<div hidden></div>|});
  });

let bool_attributes =
  test("bool_attributes", () => {
    let input =
      <input type_=`checkbox name="cheese" checked=true disabled=false />;
    assert_string(
      JSX.render(input),
      {|<input type="checkbox" name="cheese" checked />|},
    );
  });

let innerhtml =
  test("innerhtml", () => {
    let p = <p> {JSX.string("text")} </p>;
    assert_string(JSX.render(p), {|<p>text</p>|});
  });

let int_attribute =
  test("int_attribute", () => {
    let div = <div tabindex=1 />;
    assert_string(JSX.render(div), {|<div tabindex="1"></div>|});
  });

let style_attribute =
  test("style_attribute", () => {
    let div = <div style="background-color:gainsboro" />;
    assert_string(
      JSX.render(div),
      {|<div style="background-color:gainsboro"></div>|},
    );
  });

let link_as_attribute =
  test("link_as_attribute", () => {
    let link =
      <link as_="image" rel="preload" href="https://sancho.dev/blog" />;
    assert_string(
      JSX.render(link),
      {|<link as="image" rel="preload" href="https://sancho.dev/blog" />|},
    );
  });

let int_opt_attribute_some =
  test("int_opt_attribute_some", () => {
    let tabindex = Some(1);
    let div = <div ?tabindex />;
    assert_string(JSX.render(div), {|<div tabindex="1"></div>|});
  });

let int_opt_attribute_none =
  test("int_opt_attribute_none", () => {
    let tabindex = None;
    let div = <div ?tabindex />;
    assert_string(JSX.render(div), {|<div></div>|});
  });

let lists_as_children =
  test("lists_as_children", () => {
    let div = <> <div class_="md:w-1/3" /> <div class_="md:w-2/3" /> </>;
    assert_string(
      JSX.render(div),
      {|<div class="md:w-1/3"></div><div class="md:w-2/3"></div>|},
    );
  });

module Container = {
  let make = (~children=?, ()) => {
    switch (children) {
    | Some(child) => <div> child </div>
    | None => JSX.null
    };
  };
};

let children_uppercase =
  test("children_uppercase", () => {
    let component = <Container />;
    assert_string(JSX.render(component), "");
  });

let children_uppercase_children_case_optional =
  test("children_uppercase_children_optional", () => {
    let component = <Container> <span /> </Container>;
    assert_string(JSX.render(component), {|<div><span></span></div>|});
  });

let children_lowercase =
  test("children_lowercase", () => {
    let component = <div> <span /> </div>;
    assert_string(JSX.render(component), {|<div><span></span></div>|});
  });

let string_opt_attribute_some =
  test("string_opt_attribute_some", () => {
    let class_ = Some("foo");
    let div = <div ?class_ />;
    assert_string(JSX.render(div), {|<div class="foo"></div>|});
  });

let string_opt_attribute_none =
  test("string_opt_attribute_none", () => {
    let class_ = None;
    let div = <div ?class_ />;
    assert_string(JSX.render(div), {|<div></div>|});
  });

let bool_opt_attribute_some =
  test("bool_opt_attribute_some", () => {
    let hidden = Some(true);
    let div = <div ?hidden />;
    assert_string(JSX.render(div), {|<div hidden></div>|});
  });

let bool_opt_attribute_none =
  test("bool_opt_attribute_none", () => {
    let hidden = None;
    let div = <div ?hidden />;
    assert_string(JSX.render(div), {|<div></div>|});
  });

let style_opt_attribute_some =
  test("style_opt_attribute_some", () => {
    let style = Some("color: blue;");
    let div = <div ?style />;
    assert_string(JSX.render(div), {|<div style="color: blue;"></div>|});
  });

let style_opt_attribute_none =
  test("style_opt_attribute_none", () => {
    let style = None;
    let div = <div ?style />;
    assert_string(JSX.render(div), {|<div></div>|});
  });

let onclick_inline_string =
  test("onclick_inline_string", () => {
    let onClick = "console.log('clicked')";
    let div = <div onclick=onClick />;
    assert_string(
      JSX.render(div),
      {|<div onclick="console.log(&apos;clicked&apos;)"></div>|},
    );
  });

let svg =
  test("svg", () => {
    assert_string(
      JSX.render(
        <svg
          xmlns="http://www.w3.org/2000/svg"
          viewBox="0 0 24 24"
          width="24px"
          height="24px">
          <path
            d="M 5 3 C 3.9069372 3 3 3.9069372 3 5 L 3 19 C 3 20.093063 3.9069372 21 5 21 L 19 21 C 20.093063 21 21 20.093063 21 19 L 21 12 L 19 12 L 19 19 L 5 19 L 5 5 L 12 5 L 12 3 L 5 3 z M 14 3 L 14 5 L 17.585938 5 L 8.2929688 14.292969 L 9.7070312 15.707031 L 19 6.4140625 L 19 10 L 21 10 L 21 3 L 14 3 z"
          />
        </svg>,
      ),
      {|<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" width="24px" height="24px"><path d="M 5 3 C 3.9069372 3 3 3.9069372 3 5 L 3 19 C 3 20.093063 3.9069372 21 5 21 L 19 21 C 20.093063 21 21 20.093063 21 19 L 21 12 L 19 12 L 19 19 L 5 19 L 5 5 L 12 5 L 12 3 L 5 3 z M 14 3 L 14 5 L 17.585938 5 L 8.2929688 14.292969 L 9.7070312 15.707031 L 19 6.4140625 L 19 10 L 21 10 L 21 3 L 14 3 z"></path></svg>|},
    )
  });

let svg_attribute_names =
  test("svg_attribute_names", () => {
    let href = "#a";
    assert_string(
      JSX.render(
        <svg
          xmlnsXlink="http://www.w3.org/1999/xlink"
          xmlLang="en"
          viewBox="0 0 1 1"
          preserveAspectRatio="none">
          <path
            clipPath="url(#c)"
            fillOpacity="1"
            strokeWidth="2"
            pathLength="3"
            alignmentBaseline=`middle
          />
          <text panose1="0" xHeight="4" horizAdvX="5" />
          <use xlinkHref=href />
        </svg>,
      ),
      {|<svg xmlns:xlink="http://www.w3.org/1999/xlink" xml:lang="en" viewBox="0 0 1 1" preserveAspectRatio="none"><path clip-path="url(#c)" fill-opacity="1" stroke-width="2" pathLength="3" alignment-baseline="middle"></path><text panose-1="0" x-height="4" horiz-adv-x="5"></text><use xlink:href="#a"></use></svg>|},
    );
  });

let webview_allowfullscreen =
  test("webview_allowfullscreen", () => {
    assert_string(
      JSX.render(<webview allowfullscreen=true />),
      {|<webview allowfullscreen></webview>|},
    );
    assert_string(
      JSX.render(<webview allowfullcreen=true />),
      {|<webview allowfullscreen></webview>|},
    );
  });

module Component = {
  let make = (~children: JSX.element, ~cosas as _, ()) => {
    <div> children </div>;
  };
};

let children_one_element =
  test("children_one_element", () => {
    assert_string(
      JSX.render(<Component cosas=true> <span /> </Component>),
      {|<div><span></span></div>|},
    )
  });

let children_multiple_elements =
  test("children_multiple_elements", () => {
    assert_string(
      JSX.render(
        <Component cosas=false> <div> <span /> </div> <span /> </Component>,
      ),
      {|<div><div><span></span></div><span></span></div>|},
    )
  });

module Text = {
  module Tag = {
    type t =
      | H1
      | H2;

    let unwrap =
      fun
      | H1 => "h1"
      | H2 => "h2";
  };

  let make = (~tagType, ~children: JSX.element, ()) => {
    JSX.node(tagType |> Tag.unwrap, [], [children]);
  };
};

let create_element_variadic =
  test("create_element_variadic", () => {
    let component = <Text tagType=Text.Tag.H1> {JSX.string("Hello")} </Text>;
    assert_string(JSX.render(component), {|<h1>Hello</h1>|});
    let component = <Text tagType=Text.Tag.H2> {JSX.string("Hello")} </Text>;
    assert_string(JSX.render(component), {|<h2>Hello</h2>|});
  });

let aria_props =
  test("aria_props", () => {
    let component =
      <h1 aria_hidden=true aria_label="send email" aria_atomic=true>
        {JSX.string("Hello")}
      </h1>;
    assert_string(
      JSX.render(component),
      {|<h1 aria-hidden="true" aria-label="send email" aria-atomic="true">Hello</h1>|},
    );
  });

let lowercase_component =
  test("lowercase_component", () => {
    let component = (~text, ()) => <h1> {JSX.string(text)} </h1>;

    assert_string(
      JSX.render(<component text="Hello" />),
      {|<h1>Hello</h1>|},
    );
  });

let fragment_escapes_static_strings =
  test("fragment_escapes_static_strings", () => {
    let component = <> {JSX.string("<script>alert('&')</script>")} <br /> </>;
    assert_string(
      JSX.render(component),
      {|&lt;script&gt;alert(&apos;&amp;&apos;)&lt;/script&gt;<br />|},
    );
  });

let fragment_with_dynamic_children =
  test("fragment_with_dynamic_children", () => {
    let name = "d & g";
    let count = 3;
    let component = <> {JSX.string(name)} <span /> {JSX.int(count)} </>;
    assert_string(JSX.render(component), {|d &amp; g<span></span>3|});
  });

let optional_and_dynamic_attrs =
  test("optional_and_dynamic_attrs", () => {
    let render = (id, className) => JSX.render(<div ?id class_=className />);
    assert_string(
      render(Some("main"), "container"),
      {|<div id="main" class="container"></div>|},
    );
    assert_string(
      render(None, "container"),
      {|<div class="container"></div>|},
    );
  });

let optional_bool_and_dynamic_string_attrs =
  test("optional_bool_and_dynamic_string_attrs", () => {
    let render = (disabled, cls) =>
      JSX.render(<button ?disabled class_=cls />);
    assert_string(
      render(Some(true), "btn"),
      {|<button disabled class="btn"></button>|},
    );
    assert_string(render(None, "btn"), {|<button class="btn"></button>|});
  });

let optional_before_dynamic_attr =
  test("optional_before_dynamic_attr", () => {
    let id = Some("main");
    let className = "container";
    let div = <div ?id class_=className />;
    assert_string(
      JSX.render(div),
      {|<div id="main" class="container"></div>|},
    );
  });

let dynamic_before_optional_attr =
  test("dynamic_before_optional_attr", () => {
    let className = "container";
    let id = Some("main");
    let div = <div class_=className ?id />;
    assert_string(
      JSX.render(div),
      {|<div class="container" id="main"></div>|},
    );
  });

let html_doctype_dynamic_children =
  test("html_doctype_dynamic_children", () => {
    let text = "hello";
    let page = <html> <body> {JSX.string(text)} </body> </html>;
    assert_string(
      JSX.render(page),
      {|<!DOCTYPE html><html><body>hello</body></html>|},
    );
  });

let html_doctype_dynamic_element_child =
  test("html_doctype_dynamic_element_child", () => {
    let body = <body> {JSX.string("hello")} </body>;
    let page = <html> body </html>;
    assert_string(
      JSX.render(page),
      {|<!DOCTYPE html><html><body>hello</body></html>|},
    );
  });

let html_doctype_dynamic_attr =
  test("html_doctype_dynamic_attr", () => {
    let lang = "en";
    let page = <html lang> <body /> </html>;
    assert_string(
      JSX.render(page),
      {|<!DOCTYPE html><html lang="en"><body></body></html>|},
    );
  });

let html_doctype_dynamic_attr_dynamic_children =
  test("html_doctype_dynamic_attr_dynamic_children", () => {
    let lang = "en";
    let text = "hello";
    let page = <html lang> <body> {JSX.string(text)} </body> </html>;
    assert_string(
      JSX.render(page),
      {|<!DOCTYPE html><html lang="en"><body>hello</body></html>|},
    );
  });

let html_doctype_optional_attr =
  test("html_doctype_optional_attr", () => {
    let lang = Some("en");
    let page = <html ?lang> <body /> </html>;
    assert_string(
      JSX.render(page),
      {|<!DOCTYPE html><html lang="en"><body></body></html>|},
    );
  });

let html_doctype_once_when_nested =
  test("html_doctype_once_when_nested", () => {
    let text = "hello";
    let page = <html> <body> {JSX.string(text)} </body> </html>;
    let wrapped = <> page </>;
    assert_string(
      JSX.render(wrapped),
      {|<!DOCTYPE html><html><body>hello</body></html>|},
    );
  });

let tests = (
  "Reason with JSX",
  [
    tag,
    empty_attribute,
    bool_attribute,
    bool_attributes,
    innerhtml,
    int_attribute,
    svg,
    svg_attribute_names,
    webview_allowfullscreen,
    style_attribute,
    link_as_attribute,
    int_opt_attribute_some,
    int_opt_attribute_none,
    string_opt_attribute_some,
    string_opt_attribute_none,
    bool_opt_attribute_some,
    bool_opt_attribute_none,
    style_opt_attribute_some,
    style_opt_attribute_none,
    lists_as_children,
    children_uppercase,
    children_lowercase,
    onclick_inline_string,
    children_one_element,
    children_multiple_elements,
    create_element_variadic,
    aria_props,
    lowercase_component,
    fragment_escapes_static_strings,
    fragment_with_dynamic_children,
    optional_and_dynamic_attrs,
    optional_bool_and_dynamic_string_attrs,
    optional_before_dynamic_attr,
    dynamic_before_optional_attr,
    html_doctype_dynamic_children,
    html_doctype_dynamic_element_child,
    html_doctype_dynamic_attr,
    html_doctype_dynamic_attr_dynamic_children,
    html_doctype_optional_attr,
    html_doctype_once_when_nested,
  ],
);
