open Html_attributes

[@@@ocamlformat "disable"]

let referrerPolicy = Polyvariant [
  { type_ = "no_referrer"; jsxName = "no-referrer" };
  { type_ = "no_referrer_when_downgrade"; jsxName = "no-referrer-when-downgrade" };
  { type_ = "origin"; jsxName = "origin" };
  { type_ = "origin_when_cross_origin"; jsxName = "origin-when-cross-origin" };
  { type_ = "same_origin"; jsxName = "same-origin" };
  { type_ = "strict_origin"; jsxName = "strict-origin" };
  { type_ = "strict_origin_when_cross_origin"; jsxName = "strict-origin-when-cross-origin" };
  { type_ = "unsafe_url"; jsxName = "unsafe-url" };
]

let loading = Polyvariant [
  { type_ = "lazy_"; jsxName = "lazy" };
  { type_ = "eager"; jsxName = "eager" };
]

let fetchpriority = Polyvariant [
  { type_ = "high"; jsxName = "high" };
  { type_ = "low"; jsxName = "low" };
  { type_ = "auto"; jsxName = "auto" };
]

let popovertargetaction = Polyvariant [
  { type_ = "hide"; jsxName = "hide" };
  { type_ = "show"; jsxName = "show" };
  { type_ = "toggle"; jsxName = "toggle" };
]

let align = Polyvariant [
  { type_ = "left"; jsxName = "left" };
  { type_ = "center"; jsxName = "center" };
  { type_ = "right"; jsxName = "right" };
  { type_ = "justify"; jsxName = "justify" };
  { type_ = "char"; jsxName = "char" };
]

let scope = Polyvariant [
  { type_ = "row"; jsxName = "row" };
  { type_ = "col"; jsxName = "col" };
  { type_ = "rowgroup"; jsxName = "rowgroup" };
  { type_ = "colgroup"; jsxName = "colgroup" };
]

let blocking = Polyvariant [
  { type_ = "render"; jsxName = "render" };
]

let inputType = Polyvariant [
  { type_ = "button"; jsxName = "button" };
  { type_ = "checkbox"; jsxName = "checkbox" };
  { type_ = "color"; jsxName = "color" };
  { type_ = "date"; jsxName = "date" };
  { type_ = "datetime_local"; jsxName = "datetime-local" };
  { type_ = "email"; jsxName = "email" };
  { type_ = "file"; jsxName = "file" };
  { type_ = "hidden"; jsxName = "hidden" };
  { type_ = "image"; jsxName = "image" };
  { type_ = "month"; jsxName = "month" };
  { type_ = "number"; jsxName = "number" };
  { type_ = "password"; jsxName = "password" };
  { type_ = "radio"; jsxName = "radio" };
  { type_ = "range"; jsxName = "range" };
  { type_ = "reset"; jsxName = "reset" };
  { type_ = "search"; jsxName = "search" };
  { type_ = "submit"; jsxName = "submit" };
  { type_ = "tel"; jsxName = "tel" };
  { type_ = "text"; jsxName = "text" };
  { type_ = "time"; jsxName = "time" };
  { type_ = "url"; jsxName = "url" };
  { type_ = "week"; jsxName = "week" };
]

let ariaRole = Polyvariant [
  { type_ = "alert"; jsxName = "alert" };
  { type_ = "alertdialog"; jsxName = "alertdialog" };
  { type_ = "application"; jsxName = "application" };
  { type_ = "article"; jsxName = "article" };
  { type_ = "banner"; jsxName = "banner" };
  { type_ = "button"; jsxName = "button" };
  { type_ = "cell"; jsxName = "cell" };
  { type_ = "checkbox"; jsxName = "checkbox" };
  { type_ = "columnheader"; jsxName = "columnheader" };
  { type_ = "combobox"; jsxName = "combobox" };
  { type_ = "complementary"; jsxName = "complementary" };
  { type_ = "contentinfo"; jsxName = "contentinfo" };
  { type_ = "definition"; jsxName = "definition" };
  { type_ = "dialog"; jsxName = "dialog" };
  { type_ = "directory"; jsxName = "directory" };
  { type_ = "document"; jsxName = "document" };
  { type_ = "feed"; jsxName = "feed" };
  { type_ = "figure"; jsxName = "figure" };
  { type_ = "form"; jsxName = "form" };
  { type_ = "grid"; jsxName = "grid" };
  { type_ = "gridcell"; jsxName = "gridcell" };
  { type_ = "group"; jsxName = "group" };
  { type_ = "heading"; jsxName = "heading" };
  { type_ = "img"; jsxName = "img" };
  { type_ = "link"; jsxName = "link" };
  { type_ = "list"; jsxName = "list" };
  { type_ = "listbox"; jsxName = "listbox" };
  { type_ = "listitem"; jsxName = "listitem" };
  { type_ = "log"; jsxName = "log" };
  { type_ = "main"; jsxName = "main" };
  { type_ = "marquee"; jsxName = "marquee" };
  { type_ = "math"; jsxName = "math" };
  { type_ = "menu"; jsxName = "menu" };
  { type_ = "menubar"; jsxName = "menubar" };
  { type_ = "menuitem"; jsxName = "menuitem" };
  { type_ = "menuitemcheckbox"; jsxName = "menuitemcheckbox" };
  { type_ = "menuitemradio"; jsxName = "menuitemradio" };
  { type_ = "navigation"; jsxName = "navigation" };
  { type_ = "none"; jsxName = "none" };
  { type_ = "note"; jsxName = "note" };
  { type_ = "option"; jsxName = "option" };
  { type_ = "presentation"; jsxName = "presentation" };
  { type_ = "progressbar"; jsxName = "progressbar" };
  { type_ = "radio"; jsxName = "radio" };
  { type_ = "radiogroup"; jsxName = "radiogroup" };
  { type_ = "region"; jsxName = "region" };
  { type_ = "row"; jsxName = "row" };
  { type_ = "rowgroup"; jsxName = "rowgroup" };
  { type_ = "rowheader"; jsxName = "rowheader" };
  { type_ = "scrollbar"; jsxName = "scrollbar" };
  { type_ = "search"; jsxName = "search" };
  { type_ = "searchbox"; jsxName = "searchbox" };
  { type_ = "separator"; jsxName = "separator" };
  { type_ = "slider"; jsxName = "slider" };
  { type_ = "spinbutton"; jsxName = "spinbutton" };
  { type_ = "status"; jsxName = "status" };
  { type_ = "switch"; jsxName = "switch" };
  { type_ = "tab"; jsxName = "tab" };
  { type_ = "table"; jsxName = "table" };
  { type_ = "tablist"; jsxName = "tablist" };
  { type_ = "tabpanel"; jsxName = "tabpanel" };
  { type_ = "term"; jsxName = "term" };
  { type_ = "textbox"; jsxName = "textbox" };
  { type_ = "timer"; jsxName = "timer" };
  { type_ = "toolbar"; jsxName = "toolbar" };
  { type_ = "tooltip"; jsxName = "tooltip" };
  { type_ = "tree"; jsxName = "tree" };
  { type_ = "treegrid"; jsxName = "treegrid" };
  { type_ = "treeitem"; jsxName = "treeitem" };
]

let globalEventHandlers =
  [
    Event { jsxName = "oncopy"; type_ = Clipboard };
    Event { jsxName = "oncopycapture"; type_ = Clipboard };
    Event { jsxName = "oncut"; type_ = Clipboard };
    Event { jsxName = "oncutcapture"; type_ = Clipboard };
    Event { jsxName = "onpaste"; type_ = Clipboard };
    Event { jsxName = "onpastecapture"; type_ = Clipboard };
    Event { jsxName = "oncompositionend"; type_ = Composition };
    Event { jsxName = "oncompositionendcapture"; type_ = Composition };
    Event { jsxName = "oncompositionstart"; type_ = Composition };
    Event { jsxName = "oncompositionstartcapture"; type_ = Composition };
    Event { jsxName = "oncompositionupdate"; type_ = Composition };
    Event { jsxName = "oncompositionupdatecapture"; type_ = Composition };
    Event { jsxName = "onfocus"; type_ = Focus };
    Event { jsxName = "onfocuscapture"; type_ = Focus };
    Event { jsxName = "onblur"; type_ = Focus };
    Event { jsxName = "onblurcapture"; type_ = Focus };
    Event { jsxName = "onchange"; type_ = Form };
    Event { jsxName = "onchangecapture"; type_ = Form };
    Event { jsxName = "onbeforeinput"; type_ = Form };
    Event { jsxName = "onbeforeinputcapture"; type_ = Form };
    Event { jsxName = "oninput"; type_ = Form };
    Event { jsxName = "oninputcapture"; type_ = Form };
    Event { jsxName = "onreset"; type_ = Form };
    Event { jsxName = "onresetcapture"; type_ = Form };
    Event { jsxName = "onsubmit"; type_ = Form };
    Event { jsxName = "onsubmitcapture"; type_ = Form };
    Event { jsxName = "oninvalid"; type_ = Form };
    Event { jsxName = "oninvalidcapture"; type_ = Form };
    Event { jsxName = "onload"; type_ = Media };
    Event { jsxName = "onloadcapture"; type_ = Media };
    Event { jsxName = "onerror"; type_ = Media };
    Event { jsxName = "onerrorcapture"; type_ = Media };
    Event { jsxName = "onkeydown"; type_ = Keyboard };
    Event { jsxName = "onkeydowncapture"; type_ = Keyboard };
    Event { jsxName = "onkeypress"; type_ = Keyboard };
    Event { jsxName = "onkeypresscapture"; type_ = Keyboard };
    Event { jsxName = "onkeyup"; type_ = Keyboard };
    Event { jsxName = "onkeyupcapture"; type_ = Keyboard };
    Event { jsxName = "onabort"; type_ = Media };
    Event { jsxName = "onabortcapture"; type_ = Media };
    Event { jsxName = "oncanplay"; type_ = Media };
    Event { jsxName = "oncanplaycapture"; type_ = Media };
    Event { jsxName = "oncanplaythrough"; type_ = Media };
    Event { jsxName = "oncanplaythroughcapture"; type_ = Media };
    Event { jsxName = "ondurationchange"; type_ = Media };
    Event { jsxName = "ondurationchangecapture"; type_ = Media };
    Event { jsxName = "onemptied"; type_ = Media };
    Event { jsxName = "onemptiedcapture"; type_ = Media };
    Event { jsxName = "onencrypted"; type_ = Media };
    Event { jsxName = "onencryptedcapture"; type_ = Media };
    Event { jsxName = "onended"; type_ = Media };
    Event { jsxName = "onendedcapture"; type_ = Media };
    Event { jsxName = "onloadeddata"; type_ = Media };
    Event { jsxName = "onloadeddatacapture"; type_ = Media };
    Event { jsxName = "onloadedmetadata"; type_ = Media };
    Event { jsxName = "onloadedmetadatacapture"; type_ = Media };
    Event { jsxName = "onloadstart"; type_ = Media };
    Event { jsxName = "onloadstartcapture"; type_ = Media };
    Event { jsxName = "onpause"; type_ = Media };
    Event { jsxName = "onpausecapture"; type_ = Media };
    Event { jsxName = "onplay"; type_ = Media };
    Event { jsxName = "onplaycapture"; type_ = Media };
    Event { jsxName = "onplaying"; type_ = Media };
    Event { jsxName = "onplayingcapture"; type_ = Media };
    Event { jsxName = "onprogress"; type_ = Media };
    Event { jsxName = "onprogresscapture"; type_ = Media };
    Event { jsxName = "onratechange"; type_ = Media };
    Event { jsxName = "onratechangecapture"; type_ = Media };
    Event { jsxName = "onseeked"; type_ = Media };
    Event { jsxName = "onseekedcapture"; type_ = Media };
    Event { jsxName = "onseeking"; type_ = Media };
    Event { jsxName = "onseekingcapture"; type_ = Media };
    Event { jsxName = "onstalled"; type_ = Media };
    Event { jsxName = "onstalledcapture"; type_ = Media };
    Event { jsxName = "onsuspend"; type_ = Media };
    Event { jsxName = "onsuspendcapture"; type_ = Media };
    Event { jsxName = "ontimeupdate"; type_ = Media };
    Event { jsxName = "ontimeupdatecapture"; type_ = Media };
    Event { jsxName = "onvolumechange"; type_ = Media };
    Event { jsxName = "onvolumechangecapture"; type_ = Media };
    Event { jsxName = "onwaiting"; type_ = Media };
    Event { jsxName = "onwaitingcapture"; type_ = Media };
    Event { jsxName = "onauxclick"; type_ = Mouse };
    Event { jsxName = "onauxclickcapture"; type_ = Mouse };
    Event { jsxName = "onclick"; type_ = Mouse };
    Event { jsxName = "onclickcapture"; type_ = Mouse };
    Event { jsxName = "oncontextmenu"; type_ = Mouse };
    Event { jsxName = "oncontextmenucapture"; type_ = Mouse };
    Event { jsxName = "ondblclick"; type_ = Mouse };
    Event { jsxName = "ondblclickcapture"; type_ = Mouse };
    Event { jsxName = "ondrag"; type_ = Drag };
    Event { jsxName = "ondragcapture"; type_ = Drag };
    Event { jsxName = "ondragend"; type_ = Drag };
    Event { jsxName = "ondragendcapture"; type_ = Drag };
    Event { jsxName = "ondragenter"; type_ = Drag };
    Event { jsxName = "ondragentercapture"; type_ = Drag };
    Event { jsxName = "ondragexit"; type_ = Drag };
    Event { jsxName = "ondragexitcapture"; type_ = Drag };
    Event { jsxName = "ondragleave"; type_ = Drag };
    Event { jsxName = "ondragleavecapture"; type_ = Drag };
    Event { jsxName = "ondragover"; type_ = Drag };
    Event { jsxName = "ondragovercapture"; type_ = Drag };
    Event { jsxName = "ondragstart"; type_ = Drag };
    Event { jsxName = "ondragstartcapture"; type_ = Drag };
    Event { jsxName = "ondrop"; type_ = Drag };
    Event { jsxName = "ondropcapture"; type_ = Drag };
    Event { jsxName = "onmousedown"; type_ = Mouse };
    Event { jsxName = "onmousedowncapture"; type_ = Mouse };
    Event { jsxName = "onmouseenter"; type_ = Mouse };
    Event { jsxName = "onmouseleave"; type_ = Mouse };
    Event { jsxName = "onmousemove"; type_ = Mouse };
    Event { jsxName = "onmousemovecapture"; type_ = Mouse };
    Event { jsxName = "onmouseout"; type_ = Mouse };
    Event { jsxName = "onmouseoutcapture"; type_ = Mouse };
    Event { jsxName = "onmouseover"; type_ = Mouse };
    Event { jsxName = "onmouseovercapture"; type_ = Mouse };
    Event { jsxName = "onmouseup"; type_ = Mouse };
    Event { jsxName = "onmouseupcapture"; type_ = Mouse };
    Event { jsxName = "onselect"; type_ = Selection };
    Event { jsxName = "onselectcapture"; type_ = Selection };
    Event { jsxName = "ontouchcancel"; type_ = Touch };
    Event { jsxName = "ontouchcancelcapture"; type_ = Touch };
    Event { jsxName = "ontouchend"; type_ = Touch };
    Event { jsxName = "ontouchendcapture"; type_ = Touch };
    Event { jsxName = "ontouchmove"; type_ = Touch };
    Event { jsxName = "ontouchmovecapture"; type_ = Touch };
    Event { jsxName = "ontouchstart"; type_ = Touch };
    Event { jsxName = "ontouchstartcapture"; type_ = Touch };
    Event { jsxName = "onpointerdown"; type_ = Pointer };
    Event { jsxName = "onpointerdowncapture"; type_ = Pointer };
    Event { jsxName = "onpointermove"; type_ = Pointer };
    Event { jsxName = "onpointermovecapture"; type_ = Pointer };
    Event { jsxName = "onpointerup"; type_ = Pointer };
    Event { jsxName = "onpointerupcapture"; type_ = Pointer };
    Event { jsxName = "onpointercancel"; type_ = Pointer };
    Event { jsxName = "onpointercancelcapture"; type_ = Pointer };
    Event { jsxName = "onpointerenter"; type_ = Pointer };
    Event { jsxName = "onpointerentercapture"; type_ = Pointer };
    Event { jsxName = "onpointerleave"; type_ = Pointer };
    Event { jsxName = "onpointerleavecapture"; type_ = Pointer };
    Event { jsxName = "onpointerover"; type_ = Pointer };
    Event { jsxName = "onpointerovercapture"; type_ = Pointer };
    Event { jsxName = "onpointerout"; type_ = Pointer };
    Event { jsxName = "onpointeroutcapture"; type_ = Pointer };
    Event { jsxName = "ongotpointercapture"; type_ = Pointer };
    Event { jsxName = "ongotpointercapturecapture"; type_ = Pointer };
    Event { jsxName = "onlostpointercapture"; type_ = Pointer };
    Event { jsxName = "onlostpointercapturecapture"; type_ = Pointer };
    Event { jsxName = "onscroll"; type_ = UI };
    Event { jsxName = "onscrollcapture"; type_ = UI };
    Event { jsxName = "onwheel"; type_ = Wheel };
    Event { jsxName = "onwheelcapture"; type_ = Wheel };
    Event { jsxName = "onanimationstart"; type_ = Animation };
    Event { jsxName = "onanimationstartcapture"; type_ = Animation };
    Event { jsxName = "onanimationend"; type_ = Animation };
    Event { jsxName = "onanimationendcapture"; type_ = Animation };
    Event { jsxName = "onanimationiteration"; type_ = Animation };
    Event { jsxName = "onanimationiterationcapture"; type_ = Animation };
    Event { jsxName = "ontransitionend"; type_ = Transition };
    Event { jsxName = "ontransitionendcapture"; type_ = Transition };
    Event { jsxName = "ontransitioncancel"; type_ = Transition };
    Event { jsxName = "ontransitioncancelcapture"; type_ = Transition };
    Event { jsxName = "ontransitionrun"; type_ = Transition };
    Event { jsxName = "ontransitionruncapture"; type_ = Transition };
    Event { jsxName = "ontransitionstart"; type_ = Transition };
    Event { jsxName = "ontransitionstartcapture"; type_ = Transition };
    Event { jsxName = "onanimationcancel"; type_ = Animation };
    Event { jsxName = "onanimationcancelcapture"; type_ = Animation };
    Event { jsxName = "onresize"; type_ = UI };
    Event { jsxName = "onresizecapture"; type_ = UI };
    Event { jsxName = "onscrollend"; type_ = UI };
    Event { jsxName = "onscrollendcapture"; type_ = UI };
    Event { jsxName = "onbeforematch"; type_ = UI };
    Event { jsxName = "onbeforematchcapture"; type_ = UI };
    Event { jsxName = "onbeforetoggle"; type_ = UI };
    Event { jsxName = "onbeforetogglecapture"; type_ = UI };
    Event { jsxName = "oncancel"; type_ = UI };
    Event { jsxName = "oncancelcapture"; type_ = UI };
    Event { jsxName = "onclose"; type_ = UI };
    Event { jsxName = "onclosecapture"; type_ = UI };
    Event { jsxName = "oncuechange"; type_ = Media };
    Event { jsxName = "oncuechangecapture"; type_ = Media };
    Event { jsxName = "onfocusin"; type_ = Focus };
    Event { jsxName = "onfocusincapture"; type_ = Focus };
    Event { jsxName = "onfocusout"; type_ = Focus };
    Event { jsxName = "onfocusoutcapture"; type_ = Focus };
    Event { jsxName = "onformdata"; type_ = Form };
    Event { jsxName = "onformdatacapture"; type_ = Form };
    Event { jsxName = "onfullscreenchange"; type_ = UI };
    Event { jsxName = "onfullscreenchangecapture"; type_ = UI };
    Event { jsxName = "onfullscreenerror"; type_ = UI };
    Event { jsxName = "onfullscreenerrorcapture"; type_ = UI };
    Event { jsxName = "onsecuritypolicyviolation"; type_ = UI };
    Event { jsxName = "onsecuritypolicyviolationcapture"; type_ = UI };
    Event { jsxName = "onselectionchange"; type_ = Selection };
    Event { jsxName = "onselectionchangecapture"; type_ = Selection };
    Event { jsxName = "onselectstart"; type_ = Selection };
    Event { jsxName = "onselectstartcapture"; type_ = Selection };
    Event { jsxName = "onslotchange"; type_ = UI };
    Event { jsxName = "onslotchangecapture"; type_ = UI };
  ]

let ariaAttributes =
  [
    Attribute { name = "aria-activedescendant"; jsxName = "aria_activedescendant"; type_ = String };

    Attribute { name = "aria-atomic"; jsxName = "aria_atomic"; type_ = BooleanishString };

    Attribute { name = "aria-autocomplete"; jsxName = "aria_autocomplete"; type_ = Polyvariant [{ type_ = "none"; jsxName = "none" }; { type_ = "inline"; jsxName = "inline" }; { type_ = "list"; jsxName = "list" }; { type_ = "both"; jsxName = "both" }] };

    Attribute { name = "aria-busy"; jsxName = "aria_busy"; type_ = BooleanishString };

    Attribute { name = "aria-checked"; jsxName = "aria_checked"; type_ = Polyvariant [{ type_ = "false_"; jsxName = "false" }; { type_ = "mixed"; jsxName = "mixed" }; { type_ = "true_"; jsxName = "true" }] };

    Attribute { name = "aria-colcount"; jsxName = "aria_colcount"; type_ = Int };

    Attribute { name = "aria-colindex"; jsxName = "aria_colindex"; type_ = Int };

    Attribute { name = "aria-colspan"; jsxName = "aria_colspan"; type_ = Int };

    Attribute { name = "aria-controls"; jsxName = "aria_controls"; type_ = String };

    Attribute { name = "aria-current"; jsxName = "aria_current"; type_ = Polyvariant [{ type_ = "false_"; jsxName = "false" }; { type_ = "true_"; jsxName = "true" }; { type_ = "page"; jsxName = "page" }; { type_ = "step"; jsxName = "step" }; { type_ = "location"; jsxName = "location" }; { type_ = "date"; jsxName = "date" }; { type_ = "time"; jsxName = "time" }] };

    Attribute { name = "aria-describedby"; jsxName = "aria_describedby"; type_ = String };

    Attribute { name = "aria-details"; jsxName = "aria_details"; type_ = String };

    Attribute { name = "aria-disabled"; jsxName = "aria_disabled"; type_ = BooleanishString };

    Attribute { name = "aria-errormessage"; jsxName = "aria_errormessage"; type_ = String };

    Attribute { name = "aria-expanded"; jsxName = "aria_expanded"; type_ = BooleanishString };

    Attribute { name = "aria-flowto"; jsxName = "aria_flowto"; type_ = String };

    Attribute { name = "aria-haspopup"; jsxName = "aria_haspopup"; type_ = Polyvariant [{ type_ = "false_"; jsxName = "false" }; { type_ = "true_"; jsxName = "true" }; { type_ = "menu"; jsxName = "menu" }; { type_ = "listbox"; jsxName = "listbox" }; { type_ = "tree"; jsxName = "tree" }; { type_ = "grid"; jsxName = "grid" }; { type_ = "dialog"; jsxName = "dialog" }] };

    Attribute { name = "aria-hidden"; jsxName = "aria_hidden"; type_ = BooleanishString };

    Attribute { name = "aria-invalid"; jsxName = "aria_invalid"; type_ = Polyvariant [{ type_ = "false_"; jsxName = "false" }; { type_ = "true_"; jsxName = "true" }; { type_ = "grammar"; jsxName = "grammar" }; { type_ = "spelling"; jsxName = "spelling" }] };

    Attribute { name = "aria-keyshortcuts"; jsxName = "aria_keyshortcuts"; type_ = String };

    Attribute { name = "aria-label"; jsxName = "aria_label"; type_ = String };

    Attribute { name = "aria-labelledby"; jsxName = "aria_labelledby"; type_ = String };

    Attribute { name = "aria-level"; jsxName = "aria_level"; type_ = Int };

    Attribute { name = "aria-live"; jsxName = "aria_live"; type_ = Polyvariant [{ type_ = "off"; jsxName = "off" }; { type_ = "assertive"; jsxName = "assertive" }; { type_ = "polite"; jsxName = "polite" }] };

    Attribute { name = "aria-modal"; jsxName = "aria_modal"; type_ = BooleanishString };

    Attribute { name = "aria-multiline"; jsxName = "aria_multiline"; type_ = BooleanishString };

    Attribute { name = "aria-multiselectable"; jsxName = "aria_multiselectable"; type_ = BooleanishString };

    Attribute { name = "aria-orientation"; jsxName = "aria_orientation"; type_ = Polyvariant [{ type_ = "horizontal"; jsxName = "horizontal" }; { type_ = "vertical"; jsxName = "vertical" }] };

    Attribute { name = "aria-owns"; jsxName = "aria_owns"; type_ = String };

    Attribute { name = "aria-placeholder"; jsxName = "aria_placeholder"; type_ = String };

    Attribute { name = "aria-posinset"; jsxName = "aria_posinset"; type_ = Int };

    Attribute { name = "aria-pressed"; jsxName = "aria_pressed"; type_ = Polyvariant [{ type_ = "false_"; jsxName = "false" }; { type_ = "mixed"; jsxName = "mixed" }; { type_ = "true_"; jsxName = "true" }] };

    Attribute { name = "aria-readonly"; jsxName = "aria_readonly"; type_ = BooleanishString };

    Attribute { name = "aria-relevant"; jsxName = "aria_relevant"; type_ = String };

    Attribute { name = "aria-required"; jsxName = "aria_required"; type_ = BooleanishString };

    Attribute { name = "aria-roledescription"; jsxName = "aria_roledescription"; type_ = String };

    Attribute { name = "aria-rowcount"; jsxName = "aria_rowcount"; type_ = Int };

    Attribute { name = "aria-rowindex"; jsxName = "aria_rowindex"; type_ = Int };

    Attribute { name = "aria-rowindextext"; jsxName = "aria_rowindextext"; type_ = String };

    Attribute { name = "aria-rowspan"; jsxName = "aria_rowspan"; type_ = Int };

    Attribute { name = "aria-selected"; jsxName = "aria_selected"; type_ = BooleanishString };

    Attribute { name = "aria-setsize"; jsxName = "aria_setsize"; type_ = Int };

    Attribute { name = "aria-sort"; jsxName = "aria_sort"; type_ = Polyvariant [{ type_ = "none"; jsxName = "none" }; { type_ = "ascending"; jsxName = "ascending" }; { type_ = "descending"; jsxName = "descending" }; { type_ = "other"; jsxName = "other" }] };

    Attribute { name = "aria-valuemax"; jsxName = "aria_valuemax"; type_ = Int };

    Attribute { name = "aria-valuemin"; jsxName = "aria_valuemin"; type_ = Int };

    Attribute { name = "aria-valuenow"; jsxName = "aria_valuenow"; type_ = Int };

    Attribute { name = "aria-valuetext"; jsxName = "aria_valuetext"; type_ = String };

  ]


let globalAttributes =
  [
    Attribute { name = "accesskey"; jsxName = "accesskey"; type_ = String };
    Attribute { name = "autocapitalize"; jsxName = "autocapitalize"; type_ = Polyvariant [{ type_ = "off"; jsxName = "off" }; { type_ = "none"; jsxName = "none" }; { type_ = "on"; jsxName = "on" }; { type_ = "sentences"; jsxName = "sentences" }; { type_ = "words"; jsxName = "words" }; { type_ = "characters"; jsxName = "characters" }] };
    Attribute { name = "class"; jsxName = "class_"; type_ = String };
    Attribute { name = "contenteditable"; jsxName = "contenteditable"; type_ = BooleanishString };
    Attribute { name = "dir"; jsxName = "dir"; type_ = Polyvariant [{ type_ = "ltr"; jsxName = "ltr" }; { type_ = "rtl"; jsxName = "rtl" }; { type_ = "auto"; jsxName = "auto" }] };
    Attribute { name = "draggable"; jsxName = "draggable"; type_ = BooleanishString };
    Attribute { name = "hidden"; jsxName = "hidden"; type_ = Bool };
    Attribute { name = "id"; jsxName = "id"; type_ = String };
    Attribute { name = "itemprop"; jsxName = "itemprop"; type_ = String };
    Attribute { name = "itemscope"; jsxName = "itemscope"; type_ = Bool };
    Attribute { name = "itemtype"; jsxName = "itemtype"; type_ = String };
    Attribute { name = "itemid"; jsxName = "itemid"; type_ = String };
    Attribute { name = "itemref"; jsxName = "itemref"; type_ = String };
    Attribute { name = "lang"; jsxName = "lang"; type_ = String };
    Attribute { name = "placeholder"; jsxName = "placeholder"; type_ = String };
    Attribute { name = "part"; jsxName = "part"; type_ = String };
    Attribute { name = "nonce"; jsxName = "nonce"; type_ = String };
    Attribute { name = "slot"; jsxName = "slot"; type_ = String };
    Attribute { name = "spellcheck"; jsxName = "spellcheck"; type_ = BooleanishString };
    Attribute { name = "style"; jsxName = "style"; type_ = String };
    Attribute { name = "tabindex"; jsxName = "tabindex"; type_ = Int };
    Attribute { name = "enterkeyhint"; jsxName = "enterkeyhint"; type_ = Polyvariant [{ type_ = "enter"; jsxName = "enter" }; { type_ = "done_"; jsxName = "done" }; { type_ = "go"; jsxName = "go" }; { type_ = "next"; jsxName = "next" }; { type_ = "previous"; jsxName = "previous" }; { type_ = "search"; jsxName = "search" }; { type_ = "send"; jsxName = "send" }] };
    Attribute { name = "title"; jsxName = "title"; type_ = String };
    Attribute { name = "translate"; jsxName = "translate"; type_ = Polyvariant [{ type_ = "yes"; jsxName = "yes" }; { type_ = "no"; jsxName = "no" }] };

    Attribute { name = "inputmode"; jsxName = "inputmode"; type_ = Polyvariant [{ type_ = "none"; jsxName = "none" }; { type_ = "text"; jsxName = "text" }; { type_ = "tel"; jsxName = "tel" }; { type_ = "url"; jsxName = "url" }; { type_ = "email"; jsxName = "email" }; { type_ = "numeric"; jsxName = "numeric" }; { type_ = "decimal"; jsxName = "decimal" }; { type_ = "search"; jsxName = "search" }] };

    Attribute { name = "is"; jsxName = "is"; type_ = String };

    Attribute { name = "inert"; jsxName = "inert"; type_ = Bool };

    Attribute { name = "popover"; jsxName = "popover"; type_ = Polyvariant [{ type_ = "auto"; jsxName = "auto" }; { type_ = "manual"; jsxName = "manual" }; { type_ = "hint"; jsxName = "hint" }] };

    Attribute { name = "autofocus"; jsxName = "autofocus"; type_ = Bool };

    Attribute { name = "exportparts"; jsxName = "exportparts"; type_ = String };

    Attribute { name = "anchor"; jsxName = "anchor"; type_ = String };

    Attribute { name = "virtualkeyboardpolicy"; jsxName = "virtualkeyboardpolicy"; type_ = Polyvariant [{ type_ = "auto"; jsxName = "auto" }; { type_ = "manual"; jsxName = "manual" }] };

    Attribute { name = "writingsuggestions"; jsxName = "writingsuggestions"; type_ = Polyvariant [{ type_ = "true_"; jsxName = "true" }; { type_ = "false_"; jsxName = "false" }] };
  ]

let elementAttributes =
  [
    Attribute { name = "role"; jsxName = "role"; type_ = ariaRole };

    Attribute { name = "about"; jsxName = "about"; type_ = String };
    Attribute { name = "dataType"; jsxName = "dataType"; type_ = String };
    Attribute { name = "inlist"; jsxName = "inlist"; type_ = String };
    Attribute { name = "prefix"; jsxName = "prefix"; type_ = String };
    Attribute { name = "property"; jsxName = "property"; type_ = String };
    Attribute { name = "resource"; jsxName = "resource"; type_ = String };
    Attribute { name = "typeof"; jsxName = "typeof"; type_ = String };
    Attribute { name = "vocab"; jsxName = "vocab"; type_ = String };

    Attribute { name = "autocorrect"; jsxName = "autocorrect"; type_ = String };
    Attribute { name = "autosave"; jsxName = "autosave"; type_ = String };
    Attribute { name = "color"; jsxName = "color"; type_ = String };
    Attribute { name = "results"; jsxName = "results"; type_ = Int };
    Attribute { name = "security"; jsxName = "security"; type_ = String };
  ]

let anchorHTMLAttributes =
  [
    Attribute { name = "download"; jsxName = "download"; type_ = String };
    Attribute { name = "href"; jsxName = "href"; type_ = String };
    Attribute { name = "hreflang"; jsxName = "hreflang"; type_ = String };
    Attribute { name = "media"; jsxName = "media"; type_ = String };
    Attribute { name = "ping"; jsxName = "ping"; type_ = String };
    Attribute { name = "rel"; jsxName = "rel"; type_ = String };
    Attribute { name = "target"; jsxName = "target"; type_ = Polyvariant [{ type_ = "_blank"; jsxName = "_blank" }; { type_ = "_self"; jsxName = "_self" }; { type_ = "_parent"; jsxName = "_parent" }; { type_ = "_top"; jsxName = "_top" }] };
    Attribute { name = "type"; jsxName = "type_"; type_ = String };
    Attribute { name = "referrerpolicy"; jsxName = "referrerpolicy"; type_ = referrerPolicy };
  ]

let areaHTMLAttributes =
  [
    Attribute { name = "alt"; jsxName = "alt"; type_ = String };
    Attribute { name = "coords"; jsxName = "coords"; type_ = String };
    Attribute { name = "download"; jsxName = "download"; type_ = String };
    Attribute { name = "href"; jsxName = "href"; type_ = String };
    Attribute { name = "hreflang"; jsxName = "hreflang"; type_ = String };
    Attribute { name = "media"; jsxName = "media"; type_ = String };
    Attribute { name = "referrerpolicy"; jsxName = "referrerpolicy"; type_ = referrerPolicy };
    Attribute { name = "rel"; jsxName = "rel"; type_ = String };
    Attribute { name = "shape"; jsxName = "shape"; type_ = String };
    Attribute { name = "target"; jsxName = "target"; type_ = Polyvariant [{ type_ = "_blank"; jsxName = "_blank" }; { type_ = "_self"; jsxName = "_self" }; { type_ = "_parent"; jsxName = "_parent" }; { type_ = "_top"; jsxName = "_top" }] };
  ]

let baseHTMLAttributes =
  [
    Attribute { name = "href"; jsxName = "href"; type_ = String };
    Attribute { name = "target"; jsxName = "target"; type_ = String };
  ]

let blockquoteHTMLAttributes =
  [
    Attribute { name = "cite"; jsxName = "cite"; type_ = String };
  ]

let buttonHTMLAttributes =
  [
    Attribute { name = "autofocus"; jsxName = "autofocus"; type_ = Bool };
    Attribute { name = "disabled"; jsxName = "disabled"; type_ = Bool };
    Attribute { name = "form"; jsxName = "form"; type_ = String };
    Attribute { name = "formaction"; jsxName = "formaction"; type_ = String };
    Attribute { name = "formenctype"; jsxName = "formenctype"; type_ = String };
    Attribute { name = "formmethod"; jsxName = "formmethod"; type_ = String };
    Attribute { name = "formnovalidate"; jsxName = "formnovalidate"; type_ = Bool };
    Attribute { name = "formtarget"; jsxName = "formtarget"; type_ = String };
    Attribute { name = "name"; jsxName = "name"; type_ = String };
    Attribute { name = "type"; jsxName = "type_"; type_ = Polyvariant [{ type_ = "submit"; jsxName = "submit" }; { type_ = "reset"; jsxName = "reset" }; { type_ = "button"; jsxName = "button" }] };
    Attribute { name = "value"; jsxName = "value"; type_ = String };
    Attribute { name = "popovertarget"; jsxName = "popovertarget"; type_ = String };
    Attribute { name = "popovertargetaction"; jsxName = "popovertargetaction"; type_ = popovertargetaction };
  ]

let canvasHTMLAttributes =
  [
    Attribute { name = "height"; jsxName = "height"; type_ = String };
    Attribute { name = "width"; jsxName = "width"; type_ = String }
  ]

let colHTMLAttributes =
  [
    Attribute { name = "span"; jsxName = "span"; type_ = Int };
    Attribute { name = "width"; jsxName = "width"; type_ = String }
  ]

let colgroupHTMLAttributes =
  [
    Attribute { name = "span"; jsxName = "span"; type_ = Int }
  ]

let dataHTMLAttributes =
  [
    Attribute { name = "value"; jsxName = "value"; type_ = String }
  ]

let detailsHTMLAttributes =
  [
    Attribute { name = "open"; jsxName = "open"; type_ = Bool }; Event { jsxName = "ontoggle"; type_ = Media }
  ]

let delHTMLAttributes =
  [
    Attribute { name = "cite"; type_ = String; jsxName = "cite" };
    Attribute { name = "datetime"; type_ = String; jsxName = "datetime" }
  ]

let dialogHTMLAttributes =
  [
    Attribute { name = "open"; jsxName = "open"; type_ = Bool }
  ]

let embedHTMLAttributes =
  [
    Attribute { name = "height"; jsxName = "height"; type_ = String; };
    Attribute { name = "src"; jsxName = "src"; type_ = String; };
    Attribute { name = "type"; jsxName = "type"; type_ = String; };
    Attribute { name = "width"; type_ = String; jsxName = "width" };
  ]

let fieldsetHTMLAttributes =
  [
    Attribute { name = "disabled"; jsxName = "disabled"; type_ = Bool };
    Attribute { name = "form"; jsxName = "form"; type_ = String };
    Attribute { name = "name"; jsxName = "name"; type_ = String };
  ]

let formHTMLAttributes =
  [
    Attribute { name = "accept-charset"; jsxName = "acceptCharset"; type_ = String };
    Attribute { name = "action"; jsxName = "action"; type_ = String };
    Attribute { name = "autocomplete"; jsxName = "autocomplete"; type_ = String };
    Attribute { name = "enctype"; jsxName = "enctype"; type_ = Polyvariant [{ type_ = "application_x_www_form_urlencoded"; jsxName = "application/x-www-form-urlencoded" }; { type_ = "multipart_form_data"; jsxName = "multipart/form-data" }; { type_ = "text_plain"; jsxName = "text/plain" }] };
    Attribute { name = "method"; jsxName = "method_"; type_ = Polyvariant [{ type_ = "get"; jsxName = "get" }; { type_ = "post"; jsxName = "post" }; { type_ = "dialog"; jsxName = "dialog" }] };
    Attribute { name = "name"; jsxName = "name"; type_ = String };
    Attribute { name = "novalidate"; jsxName = "novalidate"; type_ = Bool };
    Attribute { name = "target"; jsxName = "target"; type_ = String };
  ]

let htmlHTMLAttributes =
  [
    Attribute { name = "manifest"; jsxName = "manifest"; type_ = String };
    Attribute { name = "version"; jsxName = "version"; type_ = String };
    Attribute { name = "xmlns"; jsxName = "xmlns"; type_ = String };
  ]

let iframeHTMLAttributes =
  [
    Attribute { name = "allow"; jsxName = "allow"; type_ = String };
    Attribute { name = "allowfullscreen"; jsxName = "allowfullscreen"; type_ = Bool };
    Attribute { name = "frameborder"; jsxName = "frameborder"; type_ = String };
    Attribute { name = "height"; jsxName = "height"; type_ = String };
    Attribute { name = "loading"; jsxName = "loading"; type_ = loading };
    Attribute { name = "marginheight"; jsxName = "marginheight"; type_ = Int };
    Attribute { name = "marginwidth"; jsxName = "marginwidth"; type_ = Int };
    Attribute { name = "name"; jsxName = "name"; type_ = String };
    Attribute { name = "referrerpolicy"; jsxName = "referrerpolicy"; type_ = referrerPolicy };
    Attribute { name = "sandbox"; jsxName = "sandbox"; type_ = String };
    Attribute { name = "scrolling"; jsxName = "scrolling"; type_ = String };
    Attribute { name = "seamless"; jsxName = "seamless"; type_ = Bool };
    Attribute { name = "src"; jsxName = "src"; type_ = String };
    Attribute { name = "srcdoc"; jsxName = "srcdoc"; type_ = String };
    Attribute { name = "width"; jsxName = "width"; type_ = String };
  ]

let imgHTMLAttributes =
  [
    Attribute { name = "alt"; jsxName = "alt"; type_ = String };
    Attribute { name = "crossorigin"; jsxName = "crossorigin"; type_ = String };
    Attribute { name = "decoding"; jsxName = "decoding"; type_ = Polyvariant [{ type_ = "async"; jsxName = "async" }; { type_ = "auto"; jsxName = "auto" }; { type_ = "sync"; jsxName = "sync" }] };
    Attribute { name = "height"; jsxName = "height"; type_ = String };
    Attribute { name = "loading"; jsxName = "loading"; type_ = loading };
    Attribute { name = "referrerpolicy"; jsxName = "referrerpolicy"; type_ = referrerPolicy };
    Attribute { name = "fetchpriority"; jsxName = "fetchpriority"; type_ = fetchpriority };
    Attribute { name = "ismap"; jsxName = "ismap"; type_ = Bool };
    Attribute { name = "sizes"; jsxName = "sizes"; type_ = String };
    Attribute { name = "src"; jsxName = "src"; type_ = String };
    Attribute { name = "srcset"; jsxName = "srcset"; type_ = String };
    Attribute { name = "usemap"; jsxName = "usemap"; type_ = String };
    Attribute { name = "width"; jsxName = "width"; type_ = String };
  ]

let insHTMLAttributes =
  [
    Attribute { name = "cite"; jsxName = "cite"; type_ = String };
    Attribute { name = "datetime"; jsxName = "datetime"; type_ = String };
  ]

let inputHTMLAttributes =
  [
    Attribute { name = "accept"; jsxName = "accept"; type_ = String };
    Attribute { name = "alt"; jsxName = "alt"; type_ = String };
    Attribute { name = "autocomplete"; jsxName = "autocomplete"; type_ = String };
    Attribute { name = "autofocus"; jsxName = "autofocus"; type_ = Bool };
    Attribute { name = "capture"; jsxName = "capture"; type_ = String };
    Attribute { name = "checked"; jsxName = "checked"; type_ = Bool };
    Attribute { name = "crossorigin"; jsxName = "crossorigin"; type_ = String };
    Attribute { name = "dirname"; jsxName = "dirname"; type_ = String };
    Attribute { name = "disabled"; jsxName = "disabled"; type_ = Bool };
    Attribute { name = "form"; jsxName = "form"; type_ = String };
    Attribute { name = "formaction"; jsxName = "formaction"; type_ = String };
    Attribute { name = "formenctype"; jsxName = "formenctype"; type_ = String };
    Attribute { name = "formmethod"; jsxName = "formmethod"; type_ = String };
    Attribute { name = "formnovalidate"; jsxName = "formnovalidate"; type_ = Bool };
    Attribute { name = "formtarget"; jsxName = "formtarget"; type_ = String };
    Attribute { name = "height"; jsxName = "height"; type_ = String };
    Attribute { name = "list"; jsxName = "list"; type_ = String };
    Attribute { name = "max"; jsxName = "max"; type_ = String };
    Attribute { name = "maxlength"; jsxName = "maxlength"; type_ = Int };
    Attribute { name = "min"; jsxName = "min"; type_ = String };
    Attribute { name = "minlength"; jsxName = "minlength"; type_ = Int };
    Attribute { name = "multiple"; jsxName = "multiple"; type_ = Bool };
    Attribute { name = "name"; jsxName = "name"; type_ = String };
    Attribute { name = "pattern"; jsxName = "pattern"; type_ = String };
    Attribute { name = "placeholder"; jsxName = "placeholder"; type_ = String };
    Attribute { name = "popovertarget"; jsxName = "popovertarget"; type_ = String };
    Attribute { name = "popovertargetaction"; jsxName = "popovertargetaction"; type_ = popovertargetaction };
    Attribute { name = "readonly"; jsxName = "readonly"; type_ = Bool };
    Attribute { name = "required"; jsxName = "required"; type_ = Bool };
    Attribute { name = "size"; jsxName = "size"; type_ = Int };
    Attribute { name = "src"; jsxName = "src"; type_ = String };
    Attribute { name = "step"; jsxName = "step"; type_ = String };
    Attribute { name = "type"; jsxName = "type_"; type_ = inputType };
    Attribute { name = "value"; jsxName = "value"; type_ = String };
    Attribute { name = "width"; jsxName = "width"; type_ = String };
  ]

let keygenHTMLAttributes =
  [
    Attribute { name = "autofocus"; jsxName = "autofocus"; type_ = Bool };
    Attribute { name = "challenge"; jsxName = "challenge"; type_ = String };
    Attribute { name = "disabled"; jsxName = "disabled"; type_ = Bool };
    Attribute { name = "form"; jsxName = "form"; type_ = String };
    Attribute { name = "keyType"; jsxName = "keyType"; type_ = String };
    Attribute { name = "keyParams"; jsxName = "keyParams"; type_ = String };
    Attribute { name = "name"; jsxName = "name"; type_ = String };
  ]

let labelHTMLAttributes =
  [
    Attribute { name = "form"; jsxName = "form"; type_ = String };
    Attribute { name = "for"; jsxName = "for_"; type_ = String };
  ]

let liHTMLAttributes =
  [
    Attribute { name = "value"; jsxName = "value"; type_ = String }
  ]

let linkHTMLAttributes =
  [
    Attribute { name = "as"; jsxName = "as_"; type_ = String };
    Attribute { name = "crossorigin"; jsxName = "crossorigin"; type_ = String };
    Attribute { name = "href"; jsxName = "href"; type_ = String };
    Attribute { name = "hreflang"; jsxName = "hreflang"; type_ = String };
    Attribute { name = "integrity"; jsxName = "integrity"; type_ = String };
    Attribute { name = "imagesrcset"; jsxName = "imagesrcset"; type_ = String };
    Attribute { name = "media"; jsxName = "media"; type_ = String };
    Attribute { name = "rel"; jsxName = "rel"; type_ = String };
    Attribute { name = "sizes"; jsxName = "sizes"; type_ = String };
    Attribute { name = "type"; jsxName = "type_"; type_ = String };
    Attribute { name = "charset"; jsxName = "charset"; type_ = String };
    Attribute { name = "fetchpriority"; jsxName = "fetchpriority"; type_ = fetchpriority };
    Attribute { name = "blocking"; jsxName = "blocking"; type_ = blocking };
    Attribute { name = "disabled"; jsxName = "disabled"; type_ = Bool };
  ]

let mapHTMLAttributes =
  [
    Attribute { name = "name"; jsxName = "name"; type_ = String };
  ]

let menuHTMLAttributes =
  [
    Attribute { name = "type"; jsxName = "type_"; type_ = String };
  ]

let mediaHTMLAttributes =
  [
    Attribute { name = "autoplay"; jsxName = "autoplay"; type_ = Bool };
    Attribute { name = "controls"; jsxName = "controls"; type_ = Bool };
    Attribute { name = "crossorigin"; jsxName = "crossorigin"; type_ = String };
    Attribute { name = "loop"; jsxName = "loop"; type_ = Bool };
    Attribute { name = "muted"; jsxName = "muted"; type_ = Bool };
    Attribute { name = "playsinline"; jsxName = "playsinline"; type_ = Bool };
    Attribute { name = "preload"; jsxName = "preload"; type_ = Polyvariant [{ type_ = "none"; jsxName = "none" }; { type_ = "metadata"; jsxName = "metadata" }; { type_ = "auto"; jsxName = "auto" }] };
    Attribute { name = "src"; jsxName = "src"; type_ = String };
  ]

let metaHTMLAttributes =
  [
    Attribute { name = "charset"; jsxName = "charset"; type_ = String };
    Attribute { name = "content"; jsxName = "content"; type_ = String };
    Attribute { name = "http-equiv"; jsxName = "httpEquiv"; type_ = String };
    Attribute { name = "name"; jsxName = "name"; type_ = String };
    Attribute { name = "media"; jsxName = "media"; type_ = String };
  ]

let meterHTMLAttributes =
  [
    Attribute { name = "form"; jsxName = "form"; type_ = String };
    Attribute { name = "high"; jsxName = "high"; type_ = Int };
    Attribute { name = "low"; jsxName = "low"; type_ = Int };
    Attribute { name = "max"; jsxName = "max"; type_ = String };
    Attribute { name = "min"; jsxName = "min"; type_ = String };
    Attribute { name = "optimum"; jsxName = "optimum"; type_ = Int };
    Attribute { name = "value"; jsxName = "value"; type_ = String };
  ]

let quoteHTMLAttributes =
  [
    Attribute { name = "cite"; jsxName = "cite"; type_ = String };
  ]

let objectHTMLAttributes =
  [
    Attribute { name = "classid"; jsxName = "classid"; type_ = String };
    Attribute { name = "data"; jsxName = "data"; type_ = String };
    Attribute { name = "form"; jsxName = "form"; type_ = String };
    Attribute { name = "height"; jsxName = "height"; type_ = String };
    Attribute { name = "name"; jsxName = "name"; type_ = String };
    Attribute { name = "type"; jsxName = "type_"; type_ = String };
    Attribute { name = "usemap"; jsxName = "usemap"; type_ = String };
    Attribute { name = "width"; jsxName = "width"; type_ = String };
    Attribute { name = "wmode"; jsxName = "wmode"; type_ = String };
  ]

let olHTMLAttributes =
  [
    Attribute { name = "reversed"; jsxName = "reversed"; type_ = Bool };
    Attribute { name = "start"; jsxName = "start"; type_ = Int };
    Attribute { name = "type"; jsxName = "type_"; type_ = String };
  ]

let optgroupHTMLAttributes =
  [
    Attribute { name = "disabled"; jsxName = "disabled"; type_ = Bool };
    Attribute { name = "label"; jsxName = "label"; type_ = String };
  ]

let optionHTMLAttributes =
  [
    Attribute { name = "disabled"; jsxName = "disabled"; type_ = Bool };
    Attribute { name = "label"; jsxName = "label"; type_ = String };
    Attribute { name = "selected"; jsxName = "selected"; type_ = Bool };
    Attribute { name = "value"; jsxName = "value"; type_ = String };
  ]

let outputHTMLAttributes =
  [
    Attribute { name = "form"; jsxName = "form"; type_ = String };
    Attribute { name = "for"; jsxName = "for_"; type_ = String };
    Attribute { name = "name"; jsxName = "name"; type_ = String };
  ]

let paramHTMLAttributes =
  [
    Attribute { name = "name"; jsxName = "name"; type_ = String };
    Attribute { name = "value"; jsxName = "value"; type_ = String };
  ]

let progressHTMLAttributes =
  [
    Attribute { name = "max"; jsxName = "max"; type_ = String };
    Attribute { name = "value"; jsxName = "value"; type_ = String };
  ]

let slotHTMLAttributes =
  [
    Attribute { name = "name"; jsxName = "name"; type_ = String };
  ]

let scriptHTMLAttributes =
  [
    Attribute { name = "async"; jsxName = "async"; type_ = Bool };
    Attribute { name = "charset"; jsxName = "charset"; type_ = String };
    Attribute { name = "language"; jsxName = "charset"; type_ = String };
    Attribute { name = "crossorigin"; jsxName = "crossorigin"; type_ = String };
    Attribute { name = "defer"; jsxName = "defer"; type_ = Bool };
    Attribute { name = "integrity"; jsxName = "integrity"; type_ = String };
    Attribute { name = "nomodule"; jsxName = "nomodule"; type_ = Bool };
    Attribute { name = "nonce"; jsxName = "nonce"; type_ = String };
    Attribute { name = "src"; jsxName = "src"; type_ = String };
    Attribute { name = "referrerpolicy"; jsxName = "referrerpolicy"; type_ = referrerPolicy };
    Attribute { name = "type"; jsxName = "type_"; type_ = String };
    Attribute { name = "blocking"; jsxName = "blocking"; type_ = blocking };
    Attribute { name = "fetchpriority"; jsxName = "fetchpriority"; type_ = fetchpriority };
  ]

let selectHTMLAttributes =
  [
    Attribute { name = "autocomplete"; jsxName = "autocomplete"; type_ = String };
    Attribute { name = "autofocus"; jsxName = "autofocus"; type_ = Bool };
    Attribute { name = "disabled"; jsxName = "disabled"; type_ = Bool };
    Attribute { name = "form"; jsxName = "form"; type_ = String };
    Attribute { name = "multiple"; jsxName = "multiple"; type_ = Bool };
    Attribute { name = "name"; jsxName = "name"; type_ = String };
    Attribute { name = "required"; jsxName = "required"; type_ = Bool };
    Attribute { name = "size"; jsxName = "size"; type_ = Int };
    Attribute { name = "value"; jsxName = "value"; type_ = String };
    Event { jsxName = "onchange"; type_ = Form };
  ]

let sourceHTMLAttributes =
  [
    Attribute { name = "height"; jsxName = "height"; type_ = String };
    Attribute { name = "media"; jsxName = "media"; type_ = String };
    Attribute { name = "sizes"; jsxName = "sizes"; type_ = String };
    Attribute { name = "src"; jsxName = "src"; type_ = String };
    Attribute { name = "srcset"; jsxName = "srcset"; type_ = String };
    Attribute { name = "type"; jsxName = "type_"; type_ = String };
    Attribute { name = "width"; jsxName = "width"; type_ = String };
  ]

let styleHTMLAttributes =
  [
    Attribute { name = "media"; jsxName = "media"; type_ = String };
    Attribute { name = "nonce"; jsxName = "nonce"; type_ = String };
    Attribute { name = "scoped"; jsxName = "scoped"; type_ = Bool };
    Attribute { name = "type"; jsxName = "type_"; type_ = String }
  ]

let tableHTMLAttributes =
  [
    Attribute { name = "cellpadding"; jsxName = "cellpadding"; type_ = String };
    Attribute { name = "cellspacing"; jsxName = "cellspacing"; type_ = String };
    Attribute { name = "summary"; jsxName = "summary"; type_ = String };
    Attribute { name = "width"; jsxName = "width"; type_ = String };
  ]

let textareaHTMLAttributes =
  [
    Attribute { name = "autocomplete"; jsxName = "autocomplete"; type_ = String };
    Attribute { name = "autofocus"; jsxName = "autofocus"; type_ = Bool };
    Attribute { name = "cols"; jsxName = "cols"; type_ = Int };
    Attribute { name = "dirname"; jsxName = "dirname"; type_ = String };
    Attribute { name = "disabled"; jsxName = "disabled"; type_ = Bool };
    Attribute { name = "form"; jsxName = "form"; type_ = String };
    Attribute { name = "maxlength"; jsxName = "maxlength"; type_ = Int };
    Attribute { name = "minlength"; jsxName = "minlength"; type_ = Int };
    Attribute { name = "name"; jsxName = "name"; type_ = String };
    Attribute { name = "placeholder"; jsxName = "placeholder"; type_ = String };
    Attribute { name = "readonly"; jsxName = "readonly"; type_ = Bool };
    Attribute { name = "required"; jsxName = "required"; type_ = Bool };
    Attribute { name = "rows"; jsxName = "rows"; type_ = Int };
    Attribute { name = "value"; jsxName = "value"; type_ = String };
    Attribute { name = "wrap"; jsxName = "wrap"; type_ = Polyvariant [{ type_ = "hard"; jsxName = "hard" }; { type_ = "soft"; jsxName = "soft" }] };
  ]

let tdHTMLAttributes =
  [
    Attribute { name = "align"; jsxName = "align"; type_ = align };
    Attribute { name = "colspan"; jsxName = "colspan"; type_ = Int };
    Attribute { name = "headers"; jsxName = "headers"; type_ = String };
    Attribute { name = "rowspan"; jsxName = "rowspan"; type_ = Int };
    Attribute { name = "scope"; jsxName = "scope"; type_ = scope };
    Attribute { name = "abbr"; jsxName = "abbr"; type_ = String };
    Attribute { name = "height"; jsxName = "height"; type_ = String };
    Attribute { name = "width"; jsxName = "width"; type_ = String };
    Attribute { name = "valign"; jsxName = "valign"; type_ = Polyvariant [{ type_ = "top"; jsxName = "top" }; { type_ = "middle"; jsxName = "middle" }; { type_ = "bottom"; jsxName = "bottom" }; { type_ = "baseline"; jsxName = "baseline" }] };
  ]

let thHTMLAttributes =
  [
    Attribute { name = "align"; jsxName = "align"; type_ = align };
    Attribute { name = "colspan"; jsxName = "colspan"; type_ = Int };
    Attribute { name = "headers"; jsxName = "headers"; type_ = String };
    Attribute { name = "rowspan"; jsxName = "rowspan"; type_ = Int };
    Attribute { name = "scope"; jsxName = "scope"; type_ = scope };
    Attribute { name = "abbr"; jsxName = "abbr"; type_ = String };
  ]

let timeHTMLAttributes =
  [
    Attribute { name = "datetime"; jsxName = "datetime"; type_ = String };
  ]

let trackHTMLAttributes =
  [
    Attribute { name = "default"; jsxName = "default"; type_ = Bool };
    Attribute { name = "kind"; jsxName = "kind"; type_ = Polyvariant [{ type_ = "subtitles"; jsxName = "subtitles" }; { type_ = "captions"; jsxName = "captions" }; { type_ = "descriptions"; jsxName = "descriptions" }; { type_ = "chapters"; jsxName = "chapters" }; { type_ = "metadata"; jsxName = "metadata" }] };
    Attribute { name = "label"; jsxName = "label"; type_ = String };
    Attribute { name = "src"; jsxName = "src"; type_ = String };
    Attribute { name = "srclang"; jsxName = "srclang"; type_ = String };
  ]

let videoHTMLAttributes =
  [
    Attribute { name = "height"; jsxName = "height"; type_ = String };
    Attribute { name = "playsinline"; jsxName = "playsinline"; type_ = Bool };
    Attribute { name = "poster"; jsxName = "poster"; type_ = String };
    Attribute { name = "width"; jsxName = "width"; type_ = String };
    Attribute { name = "disablepictureinpicture"; jsxName = "disablepictureinpicture"; type_ = Bool };
  ]

module SVG = struct

  let coreAttributes =
    [
      Attribute { name = "id"; jsxName = "id"; type_ = String };
      Attribute { name = "lang"; jsxName = "lang"; type_ = String };
      Attribute { name = "tabindex"; jsxName = "tabindex"; type_ = String };
      Attribute { name = "xml:base"; jsxName = "xmlBase"; type_ = String };
      Attribute { name = "xml:lang"; jsxName = "xmlLang"; type_ = String };
      Attribute { name = "xml:space"; jsxName = "xmlSpace"; type_ = String };
    ]

  let stylingAttributes =
    [
      Attribute { name = "class"; jsxName = "class_"; type_ = String };
      Attribute { name = "style"; jsxName = "style"; type_ = String }
    ]

  let presentationAttributes =
    [
      Attribute { name = "clip"; jsxName = "clip"; type_ = String };
      Attribute { name = "clip-path"; jsxName = "clipPath"; type_ = String };
      Attribute { name = "cursor"; jsxName = "cursor"; type_ = String };
      Attribute { name = "fill"; jsxName = "fill"; type_ = String };
      Attribute { name = "filter"; jsxName = "filter"; type_ = String };
      Attribute { name = "font-family"; jsxName = "fontFamily"; type_ = String };
      Attribute { name = "letter-spacing"; jsxName = "letterSpacing"; type_ = String };
      Attribute { name = "lighting-color"; jsxName = "lightingColor"; type_ = String };
      Attribute { name = "marker-end"; jsxName = "markerEnd"; type_ = String };
      Attribute { name = "mask"; jsxName = "mask"; type_ = String };
      Attribute { name = "pointer-events"; jsxName = "pointerEvents"; type_ = String };
      Attribute { name = "stop-color"; jsxName = "stopColor"; type_ = String };
      Attribute { name = "stroke"; jsxName = "stroke"; type_ = String };
      Attribute { name = "text-anchor"; jsxName = "textAnchor"; type_ = String };
      Attribute { name = "transform"; jsxName = "transform"; type_ = String };
      Attribute { name = "transform-origin"; jsxName = "transformOrigin"; type_ = String };
      Attribute { name = "alignment-baseline"; jsxName = "alignmentBaseline"; type_ = Polyvariant [{ type_ = "auto"; jsxName = "auto" }; { type_ = "baseline"; jsxName = "baseline" }; { type_ = "before_edge"; jsxName = "before-edge" }; { type_ = "text_before_edge"; jsxName = "text-before-edge" }; { type_ = "middle"; jsxName = "middle" }; { type_ = "central"; jsxName = "central" }; { type_ = "after_edge"; jsxName = "after-edge" }; { type_ = "text_after_edge"; jsxName = "text-after-edge" }; { type_ = "ideographic"; jsxName = "ideographic" }; { type_ = "alphabetic"; jsxName = "alphabetic" }; { type_ = "hanging"; jsxName = "hanging" }; { type_ = "mathematical"; jsxName = "mathematical" }; { type_ = "inherit_"; jsxName = "inherit" }] };
      Attribute { name = "clip-rule"; jsxName = "clipRule"; type_ = Polyvariant [{ type_ = "nonzero"; jsxName = "nonzero" }; { type_ = "evenodd"; jsxName = "evenodd" }; { type_ = "inherit_"; jsxName = "inherit" }] };
      Attribute { name = "color-profile"; jsxName = "colorProfile"; type_ = String };
      Attribute { name = "direction"; jsxName = "direction"; type_ = String };
      Attribute { name = "display"; jsxName = "display"; type_ = String };
      Attribute { name = "divisor"; jsxName = "divisor"; type_ = String };
      Attribute { name = "fill-opacity"; jsxName = "fillOpacity"; type_ = String };
      Attribute { name = "fill-rule"; jsxName = "fillRule"; type_ = Polyvariant [{ type_ = "nonzero"; jsxName = "nonzero" }; { type_ = "evenodd"; jsxName = "evenodd" }; { type_ = "inherit_"; jsxName = "inherit" }] };
      Attribute { name = "flood-color"; jsxName = "floodColor"; type_ = String };
      Attribute { name = "flood-opacity"; jsxName = "floodOpacity"; type_ = String };
      Attribute { name = "font-size"; jsxName = "fontSize"; type_ = String };
      Attribute { name = "font-stretch"; jsxName = "fontStretch"; type_ = String };
      Attribute { name = "font-style"; jsxName = "fontStyle"; type_ = String };
      Attribute { name = "font-variant"; jsxName = "fontVariant"; type_ = String };
      Attribute { name = "font-weight"; jsxName = "fontWeight"; type_ = String };
      Attribute { name = "glyph-orientation-horizontal"; jsxName = "glyphOrientationHorizontal"; type_ = String };
      Attribute { name = "glyph-orientation-vertical"; jsxName = "glyphOrientationVertical"; type_ = String };
      Attribute { name = "kerning"; jsxName = "kerning"; type_ = String };
      Attribute { name = "keyPoints"; jsxName = "keyPoints"; type_ = String };
      Attribute { name = "opacity"; jsxName = "opacity"; type_ = String };
      Attribute { name = "operator"; jsxName = "operator"; type_ = String };
      Attribute { name = "overflow"; jsxName = "overflow"; type_ = String };
      Attribute { name = "stop-opacity"; jsxName = "stopOpacity"; type_ = String };
      Attribute { name = "stroke-linecap"; jsxName = "strokeLinecap"; type_ = Polyvariant [{ type_ = "butt"; jsxName = "butt" }; { type_ = "round"; jsxName = "round" }; { type_ = "square"; jsxName = "square" }; { type_ = "inherit_"; jsxName = "inherit" }] };
      Attribute { name = "stroke-linejoin"; jsxName = "strokeLinejoin"; type_ = Polyvariant [{ type_ = "arcs"; jsxName = "arcs" }; { type_ = "bevel"; jsxName = "bevel" }; { type_ = "miter"; jsxName = "miter" }; { type_ = "miter_clip"; jsxName = "miter-clip" }; { type_ = "round"; jsxName = "round" }] };
      Attribute { name = "unicode-bidi"; jsxName = "unicodeBidi"; type_ = String };
      Attribute { name = "vector-effect"; jsxName = "vectorEffect"; type_ = String };
      Attribute { name = "word-spacing"; jsxName = "wordSpacing"; type_ = String };
      Attribute { name = "writing-mode"; jsxName = "writingMode"; type_ = String };
    ]

  let filtersAttributes =
    [
      Attribute { name = "height"; jsxName = "height"; type_ = String };
      Attribute { name = "width"; jsxName = "width"; type_ = String };
      Attribute { name = "result"; jsxName = "result"; type_ = String };
      Attribute { name = "x"; jsxName = "x"; type_ = String };
      Attribute { name = "y"; jsxName = "y"; type_ = String };
      Attribute { name = "type"; jsxName = "type_"; type_ = String };
      Attribute { name = "exponent"; jsxName = "exponent"; type_ = String };
      Attribute { name = "slope"; jsxName = "slope"; type_ = String };
      Attribute { name = "amplitude"; jsxName = "amplitude"; type_ = String };
      Attribute { name = "intercept"; jsxName = "intercept"; type_ = String };
      Attribute { name = "tableValues"; jsxName = "tableValues"; type_ = String };

      Attribute { name = "href"; jsxName = "href"; type_ = String };

      Attribute { name = "attributeName"; jsxName = "attributeName"; type_ = String };
      Attribute { name = "attributeType"; jsxName = "attributeType"; type_ = String };

      Attribute { name = "begin"; jsxName = "begin"; type_ = String };
      Attribute { name = "dur"; jsxName = "dur"; type_ = String };
      Attribute { name = "end"; jsxName = "end"; type_ = String };
      Attribute { name = "max"; jsxName = "max"; type_ = String };
      Attribute { name = "min"; jsxName = "min"; type_ = String };
      Attribute { name = "repeatCount"; jsxName = "repeatCount"; type_ = String };
      Attribute { name = "restart"; jsxName = "restart"; type_ = String };
      Attribute { name = "repeatDur"; jsxName = "repeatDur"; type_ = String };
      Attribute { name = "fill"; jsxName = "fill"; type_ = String };

      Attribute { name = "calcMode"; jsxName = "calcMode"; type_ = String };
      Attribute { name = "values"; jsxName = "values"; type_ = String };
      Attribute { name = "keySplines"; jsxName = "keySplines"; type_ = String };
      Attribute { name = "keyTimes"; jsxName = "keyTimes"; type_ = String };
      Attribute { name = "from"; jsxName = "from"; type_ = String };
      Attribute { name = "to"; jsxName = "to"; type_ = String };
      Attribute { name = "by"; jsxName = "by"; type_ = String };

      Attribute { name = "accumulate"; jsxName = "accumulate"; type_ = Polyvariant [{ type_ = "none"; jsxName = "none" }; { type_ = "sum"; jsxName = "sum" }] };
      Attribute { name = "additive"; jsxName = "additive"; type_ = Polyvariant [{ type_ = "replace"; jsxName = "replace" }; { type_ = "sum"; jsxName = "sum" }] };
    ]

  let htmlAttributes =
    [
      Attribute { name = "color"; jsxName = "color"; type_ = String };
      Attribute { name = "id"; jsxName = "id"; type_ = String };
      Attribute { name = "lang"; jsxName = "lang"; type_ = String };
      Attribute { name = "media"; jsxName = "media"; type_ = String };
      Attribute { name = "method"; jsxName = "method_"; type_ = String };
      Attribute { name = "name"; jsxName = "name"; type_ = String };
      Attribute { name = "style"; jsxName = "style"; type_ = String };
      Attribute { name = "target"; jsxName = "target"; type_ = String };

      Attribute { name = "role"; jsxName = "role"; type_ = ariaRole };
      Attribute { name = "tabindex"; jsxName = "tabindex"; type_ = Int };
      Attribute { name = "crossorigin"; jsxName = "crossorigin"; type_ = String };

      Attribute { name = "accent-height"; jsxName = "accentHeight"; type_ = String };
      Attribute { name = "allowReorder"; jsxName = "allowReorder"; type_ = Polyvariant [{ type_ = "no"; jsxName = "no" }; { type_ = "yes"; jsxName = "yes" }] };
      Attribute { name = "alphabetic"; jsxName = "alphabetic"; type_ = String };
      Attribute { name = "arabic-form"; jsxName = "arabicForm"; type_ = Polyvariant [{ type_ = "initial"; jsxName = "initial" }; { type_ = "medial"; jsxName = "medial" }; { type_ = "terminal"; jsxName = "terminal" }; { type_ = "isolated"; jsxName = "isolated" }] };
      Attribute { name = "ascent"; jsxName = "ascent"; type_ = String };
      Attribute { name = "autoReverse"; jsxName = "autoReverse"; type_ = BooleanishString };
      Attribute { name = "azimuth"; jsxName = "azimuth"; type_ = String };
      Attribute { name = "baseProfile"; jsxName = "baseProfile"; type_ = String };
      Attribute { name = "bbox"; jsxName = "bbox"; type_ = String };
      Attribute { name = "bias"; jsxName = "bias"; type_ = String };
      Attribute { name = "cap-height"; jsxName = "capHeight"; type_ = String };
      Attribute { name = "cx"; jsxName = "cx"; type_ = String };
      Attribute { name = "cy"; jsxName = "cy"; type_ = String };
      Attribute { name = "d"; jsxName = "d"; type_ = String };
      Attribute { name = "decelerate"; jsxName = "decelerate"; type_ = String };
      Attribute { name = "descent"; jsxName = "descent"; type_ = String };
      Attribute { name = "dx"; jsxName = "dx"; type_ = String };
      Attribute { name = "dy"; jsxName = "dy"; type_ = String };
      Attribute { name = "edgeMode"; jsxName = "edgeMode"; type_ = String };
      Attribute { name = "elevation"; jsxName = "elevation"; type_ = String };
      Attribute { name = "externalResourcesRequired"; jsxName = "externalResourcesRequired"; type_ = BooleanishString };
      Attribute { name = "filterRes"; jsxName = "filterRes"; type_ = String };
      Attribute { name = "filterUnits"; jsxName = "filterUnits"; type_ = String };
      Attribute { name = "format"; jsxName = "format"; type_ = String };
      Attribute { name = "fr"; jsxName = "fr"; type_ = String };
      Attribute { name = "fx"; jsxName = "fx"; type_ = String };
      Attribute { name = "fy"; jsxName = "fy"; type_ = String };
      Attribute { name = "g1"; jsxName = "g1"; type_ = String };
      Attribute { name = "g2"; jsxName = "g2"; type_ = String };
      Attribute { name = "glyph-name"; jsxName = "glyphName"; type_ = String };
      Attribute { name = "glyphRef"; jsxName = "glyphRef"; type_ = String };
      Attribute { name = "gradientTransform"; jsxName = "gradientTransform"; type_ = String };
      Attribute { name = "gradientUnits"; jsxName = "gradientUnits"; type_ = String };
      Attribute { name = "hanging"; jsxName = "hanging"; type_ = String };
      Attribute { name = "horiz-adv-x"; jsxName = "horizAdvX"; type_ = String };
      Attribute { name = "horiz-origin-x"; jsxName = "horizOriginX"; type_ = String };
      Attribute { name = "ideographic"; jsxName = "ideographic"; type_ = String };
      Attribute { name = "in2"; jsxName = "in2"; type_ = String };
      Attribute { name = "in"; jsxName = "in"; type_ = String };
      Attribute { name = "k1"; jsxName = "k1"; type_ = String };
      Attribute { name = "k2"; jsxName = "k2"; type_ = String };
      Attribute { name = "k3"; jsxName = "k3"; type_ = String };
      Attribute { name = "k4"; jsxName = "k4"; type_ = String };
      Attribute { name = "k"; jsxName = "k"; type_ = String };
      Attribute { name = "kernelMatrix"; jsxName = "kernelMatrix"; type_ = String };
      Attribute { name = "limitingConeAngle"; jsxName = "limitingConeAngle"; type_ = String };
      Attribute { name = "lengthAdjust"; jsxName = "lengthAdjust"; type_ = String };
      Attribute { name = "local"; jsxName = "local"; type_ = String };
      Attribute { name = "markerHeight"; jsxName = "markerHeight"; type_ = String };
      Attribute { name = "marker-mid"; jsxName = "markerMid"; type_ = String };
      Attribute { name = "marker-start"; jsxName = "markerStart"; type_ = String };
      Attribute { name = "markerUnits"; jsxName = "markerUnits"; type_ = String };
      Attribute { name = "markerWidth"; jsxName = "markerWidth"; type_ = String };
      Attribute { name = "maskUnits"; jsxName = "maskUnits"; type_ = String };
      Attribute { name = "mathematical"; jsxName = "mathematical"; type_ = String };
      Attribute { name = "mode"; jsxName = "mode"; type_ = String };
      Attribute { name = "numOctaves"; jsxName = "numOctaves"; type_ = String };
      Attribute { name = "offset"; jsxName = "offset"; type_ = String };
      Attribute { name = "order"; jsxName = "order"; type_ = String };
      Attribute { name = "orient"; jsxName = "orient"; type_ = String };
      Attribute { name = "orientation"; jsxName = "orientation"; type_ = String };
      Attribute { name = "origin"; jsxName = "origin"; type_ = String };
      Attribute { name = "overline-thickness"; jsxName = "overlineThickness"; type_ = Int };
      Attribute { name = "paint-order"; jsxName = "paintOrder"; type_ = String };
      Attribute { name = "panose-1"; jsxName = "panose1"; type_ = String };
      Attribute { name = "path"; jsxName = "path"; type_ = String };
      Attribute { name = "pathLength"; jsxName = "pathLength"; type_ = String };
      Attribute { name = "patternContentUnits"; jsxName = "patternContentUnits"; type_ = String };
      Attribute { name = "patternUnits"; jsxName = "patternUnits"; type_ = String };
      Attribute { name = "points"; jsxName = "points"; type_ = String };
      Attribute { name = "pointsAtX"; jsxName = "pointsAtX"; type_ = String };
      Attribute { name = "pointsAtY"; jsxName = "pointsAtY"; type_ = String };
      Attribute { name = "pointsAtZ"; jsxName = "pointsAtZ"; type_ = String };
      Attribute { name = "preserveAspectRatio"; jsxName = "preserveAspectRatio"; type_ = String };
      Attribute { name = "r"; jsxName = "r"; type_ = String };
      Attribute { name = "radius"; jsxName = "radius"; type_ = String };
      Attribute { name = "refX"; jsxName = "refX"; type_ = String };
      Attribute { name = "refY"; jsxName = "refY"; type_ = String };
      Attribute { name = "rotate"; jsxName = "rotate"; type_ = String };
      Attribute { name = "rx"; jsxName = "rx"; type_ = String };
      Attribute { name = "ry"; jsxName = "ry"; type_ = String };
      Attribute { name = "scale"; jsxName = "scale"; type_ = String };
      Attribute { name = "seed"; jsxName = "seed"; type_ = String };
      Attribute { name = "spacing"; jsxName = "spacing"; type_ = String };
      Attribute { name = "speed"; jsxName = "speed"; type_ = String };
      Attribute { name = "spreadMethod"; jsxName = "spreadMethod"; type_ = String };
      Attribute { name = "startOffset"; jsxName = "startOffset"; type_ = String };
      Attribute { name = "stdDeviation"; jsxName = "stdDeviation"; type_ = String };
      Attribute { name = "stemh"; jsxName = "stemh"; type_ = String };
      Attribute { name = "stemv"; jsxName = "stemv"; type_ = String };
      Attribute { name = "stitchTiles"; jsxName = "stitchTiles"; type_ = String };
      Attribute { name = "strikethrough-position"; jsxName = "strikethroughPosition"; type_ = String };
      Attribute { name = "strikethrough-thickness"; jsxName = "strikethroughThickness"; type_ = String };
      Attribute { name = "stroke-width"; jsxName = "strokeWidth"; type_ = String };
      Attribute { name = "surfaceScale"; jsxName = "surfaceScale"; type_ = String };
      Attribute { name = "targetX"; jsxName = "targetX"; type_ = String };
      Attribute { name = "targetY"; jsxName = "targetY"; type_ = String };
      Attribute { name = "textLength"; jsxName = "textLength"; type_ = String };
      Attribute { name = "u1"; jsxName = "u1"; type_ = String };
      Attribute { name = "u2"; jsxName = "u2"; type_ = String };
      Attribute { name = "unicode"; jsxName = "unicode"; type_ = String };
      Attribute { name = "unicode-range"; jsxName = "unicodeRange"; type_ = String };
      Attribute { name = "units-per-em"; jsxName = "unitsPerEm"; type_ = String };
      Attribute { name = "v-alphabetic"; jsxName = "vAlphabetic"; type_ = String };
      Attribute { name = "version"; jsxName = "version"; type_ = String };
      Attribute { name = "vert-adv-y"; jsxName = "vertAdvY"; type_ = String };
      Attribute { name = "vert-origin-x"; jsxName = "vertOriginX"; type_ = String };
      Attribute { name = "vert-origin-y"; jsxName = "vertOriginY"; type_ = String };
      Attribute { name = "v-hanging"; jsxName = "vHanging"; type_ = String };
      Attribute { name = "v-ideographic"; jsxName = "vIdeographic"; type_ = String };
      Attribute { name = "viewBox"; jsxName = "viewBox"; type_ = String };
      Attribute { name = "viewTarget"; jsxName = "viewTarget"; type_ = String };
      Attribute { name = "visibility"; jsxName = "visibility"; type_ = String };
      Attribute { name = "widths"; jsxName = "widths"; type_ = String };
      Attribute { name = "x1"; jsxName = "x1"; type_ = String };
      Attribute { name = "x2"; jsxName = "x2"; type_ = String };
      Attribute { name = "xChannelSelector"; jsxName = "xChannelSelector"; type_ = String };
      Attribute { name = "x-height"; jsxName = "xHeight"; type_ = String };
      Attribute { name = "xlink:actuate"; jsxName = "xlinkActuate"; type_ = String };
      Attribute { name = "xlink:arcrole"; jsxName = "xlinkArcrole"; type_ = String };
      Attribute { name = "xlink:href"; jsxName = "xlinkHref"; type_ = String };
      Attribute { name = "xlink:role"; jsxName = "xlinkRole"; type_ = String };
      Attribute { name = "xlink:show"; jsxName = "xlinkShow"; type_ = String };
      Attribute { name = "xlink:title"; jsxName = "xlinkTitle"; type_ = String };
      Attribute { name = "xlink:type"; jsxName = "xlinkType"; type_ = String };
      Attribute { name = "xml:base"; jsxName = "xmlBase"; type_ = String };
      Attribute { name = "xml:lang"; jsxName = "xmlLang"; type_ = String };
      Attribute { name = "xmlns"; jsxName = "xmlns"; type_ = String };
      Attribute { name = "xmlns:xlink"; jsxName = "xmlnsXlink"; type_ = String };
      Attribute { name = "xml:space"; jsxName = "xmlSpace"; type_ = String };
      Attribute { name = "y1"; jsxName = "y1"; type_ = String };
      Attribute { name = "y2"; jsxName = "y2"; type_ = String };
      Attribute { name = "yChannelSelector"; jsxName = "yChannelSelector"; type_ = String };
      Attribute { name = "z"; jsxName = "z"; type_ = String };
      Attribute { name = "zoomAndPan"; jsxName = "zoomAndPan"; type_ = String };
    ]

  let attributes = htmlAttributes @ filtersAttributes @ presentationAttributes @ stylingAttributes @ coreAttributes
end

let webViewHTMLAttributes =
  [
    Attribute { name = "allowfullscreen"; jsxName = "allowfullscreen"; type_ = Bool };
    Attribute { name = "allowfullscreen"; jsxName = "allowfullcreen"; type_ = Bool };
    Attribute { name = "allowPopups"; jsxName = "allowPopups"; type_ = Bool };
    Attribute { name = "autofocus"; jsxName = "autofocus"; type_ = Bool };
    Attribute { name = "autoSize"; jsxName = "autoSize"; type_ = Bool };
    Attribute { name = "blinkFeatures"; jsxName = "blinkFeatures"; type_ = String };
    Attribute { name = "disableBlinkFeatures"; jsxName = "disableBlinkFeatures"; type_ = String };
    Attribute { name = "disableGuestResize"; jsxName = "disableGuestResize"; type_ = Bool };
    Attribute { name = "disableWebSecurity"; jsxName = "disableWebSecurity"; type_ = Bool };
    Attribute { name = "guestInstance"; jsxName = "guestInstance"; type_ = String };
    Attribute { name = "httpReferrer"; jsxName = "httpReferrer"; type_ = String };
    Attribute { name = "nodeIntegration"; jsxName = "nodeIntegration"; type_ = Bool };
    Attribute { name = "partition"; jsxName = "partition"; type_ = String };
    Attribute { name = "plugins"; jsxName = "plugins"; type_ = Bool };
    Attribute { name = "preload"; jsxName = "preload"; type_ = String };
    Attribute { name = "src"; jsxName = "src"; type_ = String };
    Attribute { name = "userAgent"; jsxName = "userAgent"; type_ = String };
    Attribute { name = "webPreferences"; jsxName = "webPreferences"; type_ = String };
  ]

let getCommonHtmlAttributes () =
  elementAttributes @
  globalAttributes @
  globalEventHandlers @
  ariaAttributes @ Extra_attributes.get_attributes ()

let htmlElements () =
  [
    { tag = "a"; attributes = getCommonHtmlAttributes () @ anchorHTMLAttributes };
    { tag = "abbr"; attributes = getCommonHtmlAttributes () };
    { tag = "address"; attributes = getCommonHtmlAttributes () };
    { tag = "area"; attributes = getCommonHtmlAttributes () @ areaHTMLAttributes };
    { tag = "article"; attributes = getCommonHtmlAttributes () };
    { tag = "aside"; attributes = getCommonHtmlAttributes () };
    { tag = "audio"; attributes = getCommonHtmlAttributes () @ mediaHTMLAttributes };
    { tag = "b"; attributes = getCommonHtmlAttributes () };
    { tag = "base"; attributes = getCommonHtmlAttributes () @ baseHTMLAttributes };
    { tag = "bdi"; attributes = getCommonHtmlAttributes () };
    { tag = "bdo"; attributes = getCommonHtmlAttributes () };
    { tag = "big"; attributes = getCommonHtmlAttributes () };
    { tag = "blockquote"; attributes = getCommonHtmlAttributes () @ blockquoteHTMLAttributes };
    { tag = "body"; attributes = getCommonHtmlAttributes () };
    { tag = "br"; attributes = getCommonHtmlAttributes () };
    { tag = "button"; attributes = getCommonHtmlAttributes () @ buttonHTMLAttributes };
    { tag = "canvas"; attributes = getCommonHtmlAttributes () @ canvasHTMLAttributes };
    { tag = "caption"; attributes = getCommonHtmlAttributes () };
    { tag = "cite"; attributes = getCommonHtmlAttributes () };
    { tag = "code"; attributes = getCommonHtmlAttributes () };
    { tag = "col"; attributes = getCommonHtmlAttributes () @ colHTMLAttributes };
    { tag = "colgroup"; attributes = getCommonHtmlAttributes () @ colgroupHTMLAttributes };
    { tag = "data"; attributes = getCommonHtmlAttributes () @ dataHTMLAttributes };
    { tag = "datalist"; attributes = getCommonHtmlAttributes () };
    { tag = "dd"; attributes = getCommonHtmlAttributes () };
    { tag = "del"; attributes = getCommonHtmlAttributes () @ delHTMLAttributes };
    { tag = "details"; attributes = getCommonHtmlAttributes () @ detailsHTMLAttributes };
    { tag = "dfn"; attributes = getCommonHtmlAttributes () };
    { tag = "dialog"; attributes = getCommonHtmlAttributes () @ dialogHTMLAttributes };
    { tag = "div"; attributes = getCommonHtmlAttributes () };
    { tag = "dl"; attributes = getCommonHtmlAttributes () };
    { tag = "dt"; attributes = getCommonHtmlAttributes () };
    { tag = "em"; attributes = getCommonHtmlAttributes () };
    { tag = "embed"; attributes = getCommonHtmlAttributes () @ embedHTMLAttributes };
    { tag = "fieldset"; attributes = getCommonHtmlAttributes () @ fieldsetHTMLAttributes };
    { tag = "figcaption"; attributes = getCommonHtmlAttributes () };
    { tag = "figure"; attributes = getCommonHtmlAttributes () };
    { tag = "footer"; attributes = getCommonHtmlAttributes () };
    { tag = "form"; attributes = getCommonHtmlAttributes () @ formHTMLAttributes };
    { tag = "h1"; attributes = getCommonHtmlAttributes () };
    { tag = "h2"; attributes = getCommonHtmlAttributes () };
    { tag = "h3"; attributes = getCommonHtmlAttributes () };
    { tag = "h4"; attributes = getCommonHtmlAttributes () };
    { tag = "h5"; attributes = getCommonHtmlAttributes () };
    { tag = "h6"; attributes = getCommonHtmlAttributes () };
    { tag = "head"; attributes = getCommonHtmlAttributes () };
    { tag = "header"; attributes = getCommonHtmlAttributes () };
    { tag = "hgroup"; attributes = getCommonHtmlAttributes () };
    { tag = "hr"; attributes = getCommonHtmlAttributes () };
    { tag = "html"; attributes = getCommonHtmlAttributes () @ htmlHTMLAttributes };
    { tag = "i"; attributes = getCommonHtmlAttributes () };
    { tag = "iframe"; attributes = getCommonHtmlAttributes () @ iframeHTMLAttributes };
    { tag = "img"; attributes = getCommonHtmlAttributes () @ imgHTMLAttributes };
    { tag = "input"; attributes = getCommonHtmlAttributes () @ inputHTMLAttributes };
    { tag = "ins"; attributes = getCommonHtmlAttributes () @ insHTMLAttributes };
    { tag = "kbd"; attributes = getCommonHtmlAttributes () };
    { tag = "keygen"; attributes = getCommonHtmlAttributes () @ keygenHTMLAttributes };
    { tag = "label"; attributes = getCommonHtmlAttributes () @ labelHTMLAttributes };
    { tag = "legend"; attributes = getCommonHtmlAttributes () };
    { tag = "li"; attributes = getCommonHtmlAttributes () @ liHTMLAttributes };
    { tag = "link"; attributes = getCommonHtmlAttributes () @ linkHTMLAttributes };
    { tag = "main"; attributes = getCommonHtmlAttributes () };
    { tag = "map"; attributes = getCommonHtmlAttributes () @ mapHTMLAttributes };
    { tag = "mark"; attributes = getCommonHtmlAttributes () };
    { tag = "menu"; attributes = getCommonHtmlAttributes () @ menuHTMLAttributes };
    { tag = "menuitem"; attributes = getCommonHtmlAttributes () };
    { tag = "meta"; attributes = getCommonHtmlAttributes () @ metaHTMLAttributes };
    { tag = "meter"; attributes = getCommonHtmlAttributes () @ meterHTMLAttributes };
    { tag = "nav"; attributes = getCommonHtmlAttributes () };
    { tag = "noindex"; attributes = getCommonHtmlAttributes () };
    { tag = "noscript"; attributes = getCommonHtmlAttributes () };
    { tag = "object"; attributes = getCommonHtmlAttributes () @ objectHTMLAttributes };
    { tag = "ol"; attributes = getCommonHtmlAttributes () @ olHTMLAttributes };
    { tag = "optgroup"; attributes = getCommonHtmlAttributes () @ optgroupHTMLAttributes };
    { tag = "option"; attributes = getCommonHtmlAttributes () @ optionHTMLAttributes };
    { tag = "output"; attributes = getCommonHtmlAttributes () @ outputHTMLAttributes };
    { tag = "p"; attributes = getCommonHtmlAttributes () };
    { tag = "param"; attributes = getCommonHtmlAttributes () @ paramHTMLAttributes };
    { tag = "picture"; attributes = getCommonHtmlAttributes () };
    { tag = "pre"; attributes = getCommonHtmlAttributes () };
    { tag = "progress"; attributes = getCommonHtmlAttributes () @ progressHTMLAttributes };
    { tag = "q"; attributes = getCommonHtmlAttributes () @ quoteHTMLAttributes };
    { tag = "rp"; attributes = getCommonHtmlAttributes () };
    { tag = "rt"; attributes = getCommonHtmlAttributes () };
    { tag = "ruby"; attributes = getCommonHtmlAttributes () };
    { tag = "s"; attributes = getCommonHtmlAttributes () };
    { tag = "samp"; attributes = getCommonHtmlAttributes () };
    { tag = "script"; attributes = getCommonHtmlAttributes () @ scriptHTMLAttributes };
    { tag = "section"; attributes = getCommonHtmlAttributes () };
    { tag = "select"; attributes = getCommonHtmlAttributes () @ selectHTMLAttributes };
    { tag = "slot"; attributes = getCommonHtmlAttributes () @ slotHTMLAttributes };
    { tag = "small"; attributes = getCommonHtmlAttributes () };
    { tag = "source"; attributes = getCommonHtmlAttributes () @ sourceHTMLAttributes };
    { tag = "span"; attributes = getCommonHtmlAttributes () };
    { tag = "strong"; attributes = getCommonHtmlAttributes () };
    { tag = "style"; attributes = getCommonHtmlAttributes () @ styleHTMLAttributes };
    { tag = "sub"; attributes = getCommonHtmlAttributes () };
    { tag = "summary"; attributes = getCommonHtmlAttributes () };
    { tag = "sup"; attributes = getCommonHtmlAttributes () };
    { tag = "table"; attributes = getCommonHtmlAttributes () @ tableHTMLAttributes };
    { tag = "tbody"; attributes = getCommonHtmlAttributes () };
    { tag = "td"; attributes = getCommonHtmlAttributes () @ tdHTMLAttributes };
    { tag = "template"; attributes = getCommonHtmlAttributes () };
    { tag = "textarea"; attributes = getCommonHtmlAttributes () @ textareaHTMLAttributes };
    { tag = "tfoot"; attributes = getCommonHtmlAttributes () };
    { tag = "th"; attributes = getCommonHtmlAttributes () @ thHTMLAttributes };
    { tag = "thead"; attributes = getCommonHtmlAttributes () };
    { tag = "time"; attributes = getCommonHtmlAttributes () @ timeHTMLAttributes };
    { tag = "title"; attributes = getCommonHtmlAttributes () };
    { tag = "tr"; attributes = getCommonHtmlAttributes () };
    { tag = "track"; attributes = getCommonHtmlAttributes () @ trackHTMLAttributes };
    { tag = "u"; attributes = getCommonHtmlAttributes () };
    { tag = "ul"; attributes = getCommonHtmlAttributes () };
    { tag = "var"; attributes = getCommonHtmlAttributes () };
    { tag = "video"; attributes = getCommonHtmlAttributes () @ videoHTMLAttributes };
    { tag = "wbr"; attributes = getCommonHtmlAttributes () };
    { tag = "webview"; attributes = getCommonHtmlAttributes () @ webViewHTMLAttributes };
  ]

let commonSvgAttributes () =
  SVG.attributes @
  globalEventHandlers @
  ariaAttributes @
  Extra_attributes.get_attributes ()

let feConvolveMatrixAttributes =
  [
    Attribute { name = "preserveAlpha"; jsxName = "preserveAlpha"; type_ = BooleanishString }
  ]

let svgElements =
  [
    { tag = "svg"; attributes = commonSvgAttributes () };
    { tag = "animate"; attributes = commonSvgAttributes () };
    { tag = "animateMotion"; attributes = commonSvgAttributes () };
    { tag = "animateTransform"; attributes = commonSvgAttributes () };
    { tag = "circle"; attributes = commonSvgAttributes () };
    { tag = "clipPath"; attributes = commonSvgAttributes () };
    { tag = "defs"; attributes = commonSvgAttributes () };
    { tag = "desc"; attributes = commonSvgAttributes () };
    { tag = "ellipse"; attributes = commonSvgAttributes () };
    { tag = "feBlend"; attributes = commonSvgAttributes () };
    { tag = "feColorMatrix"; attributes = commonSvgAttributes () };
    { tag = "feComponentTransfer"; attributes = commonSvgAttributes () };
    { tag = "feComposite"; attributes = commonSvgAttributes () };
    { tag = "feConvolveMatrix"; attributes = commonSvgAttributes () @ feConvolveMatrixAttributes };
    { tag = "feDiffuseLighting"; attributes = commonSvgAttributes () };
    { tag = "feDisplacementMap"; attributes = commonSvgAttributes () };
    { tag = "feDistantLight"; attributes = commonSvgAttributes () };
    { tag = "feDropShadow"; attributes = commonSvgAttributes () };
    { tag = "feFlood"; attributes = commonSvgAttributes () };
    { tag = "feFuncA"; attributes = commonSvgAttributes () };
    { tag = "feFuncB"; attributes = commonSvgAttributes () };
    { tag = "feFuncG"; attributes = commonSvgAttributes () };
    { tag = "feFuncR"; attributes = commonSvgAttributes () };
    { tag = "feGaussianBlur"; attributes = commonSvgAttributes () };
    { tag = "feImage"; attributes = commonSvgAttributes () };
    { tag = "feMerge"; attributes = commonSvgAttributes () };
    { tag = "feMergeNode"; attributes = commonSvgAttributes () };
    { tag = "feMorphology"; attributes = commonSvgAttributes () };
    { tag = "feOffset"; attributes = commonSvgAttributes () };
    { tag = "fePointLight"; attributes = commonSvgAttributes () };
    { tag = "feSpecularLighting"; attributes = commonSvgAttributes () };
    { tag = "feSpotLight"; attributes = commonSvgAttributes () };
    { tag = "feTile"; attributes = commonSvgAttributes () };
    { tag = "feTurbulence"; attributes = commonSvgAttributes () };
    { tag = "filter"; attributes = commonSvgAttributes () };
    { tag = "foreignObject"; attributes = commonSvgAttributes () };
    { tag = "g"; attributes = commonSvgAttributes () };
    { tag = "image"; attributes = commonSvgAttributes () };
    { tag = "line"; attributes = commonSvgAttributes () };
    { tag = "linearGradient"; attributes = commonSvgAttributes () };
    { tag = "marker"; attributes = commonSvgAttributes () };
    { tag = "mask"; attributes = commonSvgAttributes () };
    { tag = "metadata"; attributes = commonSvgAttributes () };
    { tag = "mpath"; attributes = commonSvgAttributes () };
    { tag = "path"; attributes = commonSvgAttributes () };
    { tag = "pattern"; attributes = commonSvgAttributes () };
    { tag = "polygon"; attributes = commonSvgAttributes () };
    { tag = "polyline"; attributes = commonSvgAttributes () };
    { tag = "radialGradient"; attributes = commonSvgAttributes () };
    { tag = "rect"; attributes = commonSvgAttributes () };
    { tag = "stop"; attributes = commonSvgAttributes () };
    { tag = "switch"; attributes = commonSvgAttributes () };
    { tag = "symbol"; attributes = commonSvgAttributes () };
    { tag = "text"; attributes = commonSvgAttributes () };
    { tag = "textPath"; attributes = commonSvgAttributes () };
    { tag = "tspan"; attributes = commonSvgAttributes () };
    { tag = "use"; attributes = commonSvgAttributes () };
    { tag = "view"; attributes = commonSvgAttributes () };
  ]
[@@@ocamlformat "enable"]

let getName = function
  | Rich_attribute { name; _ } ->
      name
  | Attribute { name; _ } ->
      name
  | Event { jsxName; _ } ->
      jsxName

let getJSXName = function
  | Rich_attribute { jsxName; _ } ->
      jsxName
  | Attribute { jsxName; _ } ->
      jsxName
  | Event { jsxName; _ } ->
      jsxName

type errors = [ `ElementNotFound | `AttributeNotFound of string option ]

let element_index =
  lazy
    (let elements = svgElements @ htmlElements () in
     let index = Hashtbl.create 256 in
     List.iter
       (fun element ->
         if not (Hashtbl.mem index element.tag) then
           let attribute_index =
             lazy
               (let attribute_index = Hashtbl.create 512 in
                List.iter
                  (fun prop ->
                    let jsxName = getJSXName prop in
                    if not (Hashtbl.mem attribute_index jsxName) then
                      Hashtbl.add attribute_index jsxName prop
                  )
                  element.attributes;
                attribute_index
               )
           in
           Hashtbl.add index element.tag (element, attribute_index)
       )
       elements;
     index
    )

let isDataAttribute = String.starts_with ~prefix:"data"

let string_of_chars chars =
  let buf = Buffer.create 16 in
  List.iter (Buffer.add_char buf) chars;
  Buffer.contents buf

let chars_of_string str = List.init (String.length str) (String.get str)

let camelcaseToKebabcase str =
  let rec loop acc = function
    | [] ->
        acc
    | [ x ] ->
        x :: acc
    | x :: y :: xs ->
        if y = '_' then
          loop (x :: acc) ('-' :: xs)
        else if y >= 'A' && y <= 'Z' then
          loop ('-' :: x :: acc) (Char.lowercase_ascii y :: xs)
        else
          loop (x :: acc) (y :: xs)
  in
  str |> chars_of_string |> loop [] |> List.rev |> string_of_chars

module Levenshtein = struct
  let minimum a b c = min a (min b c)

  let distance s t =
    let first = String.length s and second = String.length t in
    let matrix = Array.make_matrix (first + 1) (second + 1) 0 in
    for i = 0 to first do
      matrix.(i).(0) <- i
    done;
    for j = 0 to second do
      matrix.(0).(j) <- j
    done;
    for j = 1 to second do
      for i = 1 to first do
        if s.[i - 1] = t.[j - 1] then
          matrix.(i).(j) <- matrix.(i - 1).(j - 1)
        else
          matrix.(i).(j) <-
            minimum
              (matrix.(i - 1).(j) + 1)
              (matrix.(i).(j - 1) + 1)
              (matrix.(i - 1).(j - 1) + 1)
      done
    done;
    matrix.(first).(second)
end

type closest = { name : string; distance : int }

let find_closest_name invalid domPropNames =
  let accumulate_distance name bestMatch =
    let distance = Levenshtein.distance invalid name in
    match distance < bestMatch.distance with
    | true ->
        { name; distance }
    | false ->
        bestMatch
  in
  let { name; distance } =
    List.fold_right accumulate_distance domPropNames
      { name = ""; distance = max_int }
  in
  if distance > 2 then
    None
  else
    Some name

let findByName tag jsxName =
  match Hashtbl.find_opt (Lazy.force element_index) tag with
  | None ->
      Error `ElementNotFound
  | Some (element, attribute_index) -> (
      match Hashtbl.find_opt (Lazy.force attribute_index) jsxName with
      | Some prop ->
          Ok prop
      | None -> (
          if isDataAttribute jsxName then
            let name = camelcaseToKebabcase jsxName in
            Ok (Attribute { name; jsxName; type_ = String })
          else
            let jsxNames = List.map getJSXName element.attributes in
            match find_closest_name jsxName jsxNames with
            | Some closest ->
                Error (`AttributeNotFound (Some closest))
            | None ->
                Error (`AttributeNotFound None)
        )
    )

let is_html_element tag =
  match tag with
  | "a"
  | "abbr"
  | "address"
  | "area"
  | "article"
  | "aside"
  | "audio"
  | "b"
  | "base"
  | "bdi"
  | "bdo"
  | "blockquote"
  | "body"
  | "br"
  | "button"
  | "canvas"
  | "caption"
  | "cite"
  | "code"
  | "col"
  | "colgroup"
  | "data"
  | "datalist"
  | "dd"
  | "del"
  | "details"
  | "dfn"
  | "dialog"
  | "div"
  | "dl"
  | "dt"
  | "em"
  | "embed"
  | "fieldset"
  | "figcaption"
  | "figure"
  | "footer"
  | "form"
  | "h1"
  | "h2"
  | "h3"
  | "h4"
  | "h5"
  | "h6"
  | "head"
  | "header"
  | "hgroup"
  | "hr"
  | "html"
  | "i"
  | "iframe"
  | "img"
  | "input"
  | "ins"
  | "kbd"
  | "label"
  | "legend"
  | "li"
  | "link"
  | "main"
  | "map"
  | "mark"
  | "math"
  | "menu"
  | "menuitem"
  | "meta"
  | "meter"
  | "nav"
  | "noscript"
  | "object"
  | "ol"
  | "optgroup"
  | "option"
  | "output"
  | "p"
  | "param"
  | "picture"
  | "pre"
  | "progress"
  | "q"
  | "rb"
  | "rp"
  | "rt"
  | "rtc"
  | "ruby"
  | "s"
  | "samp"
  | "script"
  | "search"
  | "section"
  | "select"
  | "slot"
  | "small"
  | "source"
  | "span"
  | "strong"
  | "style"
  | "sub"
  | "summary"
  | "sup"
  | "svg"
  | "table"
  | "tbody"
  | "td"
  | "template"
  | "textarea"
  | "tfoot"
  | "th"
  | "thead"
  | "time"
  | "title"
  | "tr"
  | "track"
  | "u"
  | "ul"
  | "var"
  | "video"
  | "wbr"
  | "webview" ->
      true
  | _ ->
      false

let is_svg_element tag =
  match tag with
  | "animate"
  | "animateMotion"
  | "animateTransform"
  | "circle"
  | "clipPath"
  | "defs"
  | "desc"
  | "ellipse"
  | "feBlend"
  | "feColorMatrix"
  | "feComponentTransfer"
  | "feComposite"
  | "feConvolveMatrix"
  | "feDiffuseLighting"
  | "feDisplacementMap"
  | "feDistantLight"
  | "feDropShadow"
  | "feFlood"
  | "feFuncA"
  | "feFuncB"
  | "feFuncG"
  | "feFuncR"
  | "feGaussianBlur"
  | "feImage"
  | "feMerge"
  | "feMergeNode"
  | "feMorphology"
  | "feOffset"
  | "fePointLight"
  | "feSpecularLighting"
  | "feSpotLight"
  | "feTile"
  | "feTurbulence"
  | "filter"
  | "foreignObject"
  | "g"
  | "image"
  | "line"
  | "linearGradient"
  | "marker"
  | "mask"
  | "metadata"
  | "mpath"
  | "path"
  | "pattern"
  | "polygon"
  | "polyline"
  | "radialGradient"
  | "rect"
  | "stop"
  | "switch"
  | "symbol"
  | "text"
  | "textPath"
  | "tspan"
  | "use"
  | "view" ->
      true
  | _ ->
      false
