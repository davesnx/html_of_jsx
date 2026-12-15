let indices = (a, b) => List.init(b - a, i => a + i);
let entry = (~odd, ~children, ()) =>
  <li title={if (odd) {"x&"} else {"y"}}> children </li>;
let page = n =>
  <ul>
    {JSX.list(
       List.map(
         i =>
           <entry odd={i mod 2 == 1}>
             {JSX.string(string_of_int(i))}
           </entry>,
         indices(0, n),
       ),
     )}
  </ul>;
let dynamic = (f, n) =>
  <ul>
    {JSX.list(List.init(n, i => <entry odd={f(i)}> {JSX.int(i)} </entry>))}
  </ul>;
