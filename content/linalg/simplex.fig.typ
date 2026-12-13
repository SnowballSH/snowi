#import "/typst/fig.typ": *
#let u = 24pt
#let ox = 24pt
#let oy = 86pt
#let pt(x, y) = (ox + x * u, oy - y * u)
#let at(x, y, body, ..args) = tag(ox + x * u, oy - y * u, body, ..args)
#let dot(x, y, r: 1.6pt) = place(dx: ox + x * u - r, dy: oy - y * u - r, circle(radius: r, fill: ink))
#canvas(
  226pt,
  98pt,
  place(polygon(fill: tint, pt(0, 0), pt(3, 0), pt(3, 1), pt(2.5, 1.5), pt(0, 7 / 3))),
  arrow(pt(0, 0), pt(4.7, 0)),
  arrow(pt(0, 0), pt(0, 3)),
  at(4.9, 0, $x$),
  at(0, 3.2, $y$),
  edge(pt(3, 0), pt(3, 2.45), stroke: 0.4pt + soft),
  edge(pt(1.25, 2.75), pt(4, 0), stroke: 0.4pt + soft),
  edge(pt(0, 7 / 3), pt(4.3, 0.9), stroke: 0.4pt + soft),
  at(3, 2.65, $x <= 3$, fill: soft),
  at(1.3, 2.95, $x + y <= 4$, fill: soft),
  at(5.25, 0.75, $x + 3 y <= 7$, fill: soft),
  for i in range(1, 5) { at(i, -0.25, text(size: 0.85em, str(i)), fill: soft) },
  for i in range(1, 3) { at(-0.25, i, text(size: 0.85em, str(i)), fill: soft) },
  dot(3, 1),
  arrow(pt(3, 1), pt(3.75, 1.5), thickness: 0.9pt),
  at(4.5, 1.7, $c = (3, 2)$),
  at(6.5, 3.1, [maximise $3 x + 2 y$], width: 90pt),
  at(6.5, 2.7, [optimum 11 at $(3, 1)$], width: 90pt),
  at(1.4, 0.8, [$A x <= b$, $x >= 0$], width: 90pt),
)
