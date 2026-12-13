#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let dot(p, r: 1.4pt) = place(dx: p.at(0) - r, dy: p.at(1) - r, circle(radius: r, fill: ink))
#let dash = (paint: soft, thickness: 0.5pt, dash: "dashed")
#let shape(..pts) = place(polygon(fill: tint, ..pts.pos()))
// A directed line through two corners, drawn past them, with its arrow.
#let line-through(a, b) = {
  let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  edge((a.at(0) - 0.3 * dx, a.at(1) - 0.3 * dy), (b.at(0) + 0.3 * dx, b.at(1) + 0.3 * dy), stroke: dash)
  arrow(a, (a.at(0) + 0.6 * dx, a.at(1) + 0.6 * dy))
}
#let q = ((130pt, 52pt), (196pt, 56pt), (206pt, 20pt), (150pt, 10pt))
#canvas(
  225pt,
  70pt,
  // one half-plane: the side left of s -> e
  shape((6pt, 6pt), (96pt, 6pt), (96pt, 28pt), (6pt, 50pt)),
  edge((6pt, 50pt), (96pt, 28pt), stroke: dash),
  arrow((22pt, 46.1pt), (78pt, 32.4pt)),
  dot((22pt, 46.1pt)),
  dot((78pt, 32.4pt)),
  tag(22pt, 53pt, [`s`]),
  tag(80pt, 39pt, [`e`]),
  tag(46pt, 20pt, [kept: on or left of `s -> e`]),
  tag(60pt, 58pt, [dropped], fill: soft),
  // the result: corners counter-clockwise
  shape(..q),
  ..range(0, 4).map(i => line-through(q.at(i), q.at(calc.rem(i + 1, 4)))),
  ..q.map(p => dot(p)),
  tag(170pt, 30pt, [result, corners]),
  tag(170pt, 38pt, [counter-clockwise]),
)
