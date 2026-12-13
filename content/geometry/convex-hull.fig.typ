#import "/typst/fig.typ": *
#let dot(p, r: 1.4pt, fill: ink) = place(
  dx: p.at(0) - r,
  dy: p.at(1) - r,
  circle(radius: r, fill: fill, stroke: 0.5pt + ink),
)
#let at(x, y) = (70pt + x * 11pt, 62pt - y * 11pt)
#let hull = (at(0, 1), at(4, 0), at(7, 2), at(5, 5), at(1, 4))
#canvas(
  225pt,
  70pt,
  place(polygon(fill: tint, ..hull)),
  ..range(0, 5).map(i => arrow(hull.at(i), hull.at(calc.rem(i + 1, 5)), gap: 2pt)),
  ..hull.map(p => dot(p)),
  dot(at(5.5, 1), fill: white),
  dot(at(3, 2), fill: white),
  dot(at(4, 3.5), fill: white),
  dot(at(2, 3), fill: white),
  tag(58pt, 51pt, [`h[0]`]),
  tag(114pt, 67pt, [`h[1]`]),
  tag(159pt, 40pt, [`h[2]`]),
  tag(125pt, 3pt, [`h[3]`]),
  tag(70pt, 14pt, [`h[4]`]),
  tag(30pt, 60pt, [smallest `x`,], fill: soft),
  tag(30pt, 67pt, [then `y`], fill: soft),
  tag(176pt, 58pt, [on an edge: left out], fill: soft),
  edge((142pt, 56pt), (133pt, 52pt), stroke: 0.4pt + soft),
)
