#import "/typst/fig.typ": *
#let u = 26pt
#let ox = 40pt
#let oy = 84pt
#let pt(x, y) = (ox + x * u, oy - y * u)
#let dot(x, y, on) = place(
  dx: ox + x * u - 2.2pt,
  dy: oy - y * u - 2.2pt,
  circle(radius: 2.2pt, fill: if on { ink } else { white }, stroke: 0.5pt + soft),
)
#canvas(
  220pt,
  112pt,
  edge(pt(-0.5, 0), pt(3.7, 0), stroke: 0.5pt + soft),
  edge(pt(0, -0.2), pt(0, 3.1), stroke: 0.5pt + soft),
  edge(pt(-0.35, 0.1), pt(3.6, 2.7333), stroke: 0.7pt + ink),
  ..range(4).map(x => range(1, 4).map(y => dot(x, y, 3 * y <= 2 * x + 1))).flatten(),
  ..range(4).map(x => tag(ox + x * u, oy + 7pt, str(x), fill: soft)),
  ..range(1, 4).map(y => tag(ox - 9pt, oy - y * u, str(y), fill: soft)),
  tag(ox - 22pt, oy + 7pt, [`i` =], fill: soft),
  tag(ox - 22pt, oy + 18pt, [floor =]),
  ..(0, 1, 1, 2).enumerate().map(((x, v)) => tag(ox + x * u, oy + 18pt, str(v))),
  tag(176pt, 12pt, [$y = (2 x + 1) \/ 3$], width: 90pt),
  tag(176pt, 40pt, [`floor_sum(4, 3, 2, 1)` = 4:], width: 90pt),
  tag(176pt, 50pt, [the black points, those with], width: 90pt),
  tag(176pt, 60pt, [$0 <= x < n$ and], width: 90pt),
  tag(176pt, 70pt, [$0 < y <= (a x + b) \/ m$], width: 90pt),
)
