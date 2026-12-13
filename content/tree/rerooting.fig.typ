#import "/typst/fig.typ": *

// Root the example at 0. Reverse just the edge 1-2 in the second panel.
#let tree(y, send: false) = {
  let v = (38pt, y)
  let c = (76pt, y)
  let path = if send { (v, c) } else { (c, v) }
  for (i, dy) in ((0, -14pt), (3, 14pt)) {
    arrow((10pt, y + dy), v, gap: 5.5pt)
    node(10pt, y + dy, str(i))
  }
  arrow(..path, gap: 5.5pt, thickness: 1pt)
  if send {
    edge(c, (99pt, y), stroke: (dash: "dashed", paint: soft, thickness: 0.5pt))
  } else {
    arrow((99pt, y), c, gap: 5.5pt)
  }
  node(..v, [1], fill: tint)
  node(..c, [2])
  node(99pt, y, [4])
  tag(57pt, y - 8pt, if send { [`up[2]`] } else { [`dn[2]`] })
  tag(57pt, y + 9pt, if send { [`(3,5)`] } else { [`(2,3)`] })
}

#canvas(
  230pt,
  116pt,
  tag(115pt, 5pt, [*Sum of distances* · `(count, sum)` measured from the current vertex], width: 230pt),
  tree(34pt),
  tag(55pt, 58pt, [Leaf: `fin((0,0), v)` $=$ `(1,0)`]),
  tag(168pt, 17pt, [*Compute `dp[1]` from all three sides*], width: 122pt),
  tag(168pt, 28pt, [`lift` from 2 to 1: `(2,1)` $->$ `(2,3)`], width: 126pt),
  tag(168pt, 38pt, [Both vertices are one step farther.], width: 122pt),
  tag(168pt, 48pt, [`merge` adds `(1,1)` for each of 0 and 3.], width: 122pt),
  tag(168pt, 58pt, [`fin` counts vertex 1: `(4,5)` $->$ *`(5,5)`*], width: 126pt),
  edge((2pt, 65pt), (228pt, 65pt), stroke: 0.5pt + soft),
  tree(88pt, send: true),
  tag(55pt, 112pt, [Only 0, 1, 3 contribute.]),
  tag(168pt, 74pt, [*Send from 1 to 2: skip 2's side*], width: 122pt),
  tag(168pt, 85pt, [`merge`: `(1,1)` $+$ `(1,1)` $=$ `(2,2)`], width: 122pt),
  tag(168pt, 96pt, [`fin` at 1: `(2,2)` $->$ `(3,2)`], width: 122pt),
  tag(168pt, 107pt, [`lift` to 2: `(3, 2 + 3)` $=$ *`(3,5)`*], width: 122pt),
)
