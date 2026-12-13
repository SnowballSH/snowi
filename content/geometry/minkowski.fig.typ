#import "/typst/fig.typ": *
#let dot(p, r: 1.4pt) = place(dx: p.at(0) - r, dy: p.at(1) - r, circle(radius: r, fill: ink))
#let u = 16pt
#let poly(x, y, pts) = {
  let at = pts.map(p => (x + p.at(0) * u, y - p.at(1) * u))
  place(polygon(fill: tint, stroke: 0.5pt + ink, ..at))
  for p in at { dot(p) }
}
#canvas(
  225pt,
  68pt,
  poly(14pt, 40pt, ((0, 0), (2, 0), (0, 1))),
  tag(30pt, 48pt, [`a`]),
  tag(62pt, 30pt, [$+$]),
  poly(78pt, 40pt, ((0, 0), (1, 0), (1, 1), (0, 1))),
  tag(86pt, 48pt, [`b`]),
  tag(112pt, 30pt, [$=$]),
  poly(134pt, 40pt, ((0, 0), (3, 0), (3, 1), (1, 2), (0, 2))),
  tag(128pt, 40pt, [0]),
  tag(188pt, 40pt, [1]),
  tag(188pt, 21pt, [2]),
  tag(152pt, 3pt, [3]),
  tag(128pt, 5pt, [4]),
  tag(158pt, 52pt, [`minkowski(a, b)`], fill: soft),
  tag(112pt, 63pt, [Parallel bottom edges combine into one edge of length $2 + 1 = 3$.], width: 225pt),
)
