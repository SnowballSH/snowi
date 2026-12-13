#import "/typst/fig.typ": *
#let dot(p, r: 1.4pt) = place(dx: p.at(0) - r, dy: p.at(1) - r, circle(radius: r, fill: ink))
#let dash = (paint: soft, thickness: 0.5pt, dash: "dashed")
#let (a, b, c, d) = ((70pt, 50pt), (136pt, 50pt), (104pt, 8pt), (112pt, 30pt))
#canvas(
  225pt,
  58pt,
  place(polygon(fill: tint, a, b, c)),
  edge(a, d, stroke: dash),
  edge(b, d, stroke: dash),
  edge(c, d, stroke: dash),
  arrow(a, b, gap: 2pt),
  arrow(b, c, gap: 2pt),
  arrow(c, a, gap: 2pt),
  dot(a),
  dot(b),
  dot(c),
  tag(64pt, 54pt, [`a`]),
  tag(142pt, 54pt, [`b`]),
  tag(104pt, 2pt, [`c`]),
  tag(34pt, 26pt, [seen from outside:], fill: soft),
  tag(34pt, 34pt, [counterclockwise], fill: soft),
  tag(182pt, 26pt, [$(b-a) times (c-a)$], fill: soft),
  tag(182pt, 34pt, [points toward you], fill: soft),
)
