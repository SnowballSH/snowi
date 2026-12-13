#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let dot(p, r: 1.4pt) = place(dx: p.at(0) - r, dy: p.at(1) - r, circle(radius: r, fill: ink))
#let ring(c, r) = place(dx: c.at(0) - r, dy: c.at(1) - r, circle(radius: r, stroke: 0.5pt + ink))
#let dash = (paint: soft, thickness: 0.5pt, dash: "dashed")
// Touch points of tangent `side` (1: first pair, -1: second) of the
// circles (x1, y, r1) and (x2, y, r2), in pt; r2 < 0 for an inner one.
#let touch(x1, x2, y, r1, r2, side) = {
  let d = x2 - x1
  let vx = (r1 - r2) / d
  let vy = side * calc.sqrt(1 - vx * vx)
  (((x1 + vx * r1) * 1pt, (y + vy * r1) * 1pt), ((x2 + vx * r2) * 1pt, (y + vy * r2) * 1pt))
}
#let pair(x1, x2, y, r1, r2, side) = {
  let (p, q) = touch(x1, x2, y, r1, r2, side)
  edge(p, q)
  dot(p)
  dot(q)
}
#canvas(
  225pt,
  66pt,
  // outer tangents
  edge((6pt, 30pt), (104pt, 30pt), stroke: dash),
  ring((30pt, 30pt), 16pt),
  ring((84pt, 30pt), 8pt),
  pair(30, 84, 30, 16, 8, 1),
  pair(30, 84, 30, 16, 8, -1),
  tag(30pt, 26pt, [`c1`]),
  tag(84pt, 26pt, [`c2`]),
  tag(58pt, 49pt, [pair 0]),
  tag(58pt, 11pt, [pair 1]),
  tag(26pt, 52pt, [`p1`], fill: soft),
  tag(92pt, 42pt, [`p2`], fill: soft),
  tag(55pt, 62pt, [`tangents(c1, r1, c2, r2)`], fill: soft),
  // inner tangents
  edge((116pt, 30pt), (221pt, 30pt), stroke: dash),
  ring((140pt, 30pt), 16pt),
  ring((200pt, 30pt), 8pt),
  pair(140, 200, 30, 16, -8, 1),
  pair(140, 200, 30, 16, -8, -1),
  tag(136pt, 26pt, [`c1`]),
  tag(203pt, 26pt, [`c2`]),
  tag(172pt, 47pt, [pair 0]),
  tag(172pt, 13pt, [pair 1]),
  tag(150pt, 51pt, [`p1`], fill: soft),
  tag(194pt, 17pt, [`p2`], fill: soft),
  tag(168pt, 62pt, [`tangents(c1, r1, c2, -r2)`], fill: soft),
)
#canvas(
  225pt,
  68pt,
  // circle_inter: first the point left of a -> b
  ring((40pt, 30pt), 20pt),
  ring((68pt, 30pt), 16pt),
  arrow((40pt, 30pt), (68pt, 30pt), paint: soft),
  dot((40pt, 30pt)),
  dot((68pt, 30pt)),
  dot((56.57pt, 18.8pt)),
  dot((56.57pt, 41.2pt)),
  tag(35pt, 34pt, [`a`]),
  tag(73pt, 34pt, [`b`]),
  tag(57pt, 7pt, [`[0]`]),
  tag(57pt, 52pt, [`[1]`]),
  tag(54pt, 63pt, [`circle_inter(a, r1, b, r2)`], fill: soft),
  // circle_line: in the order met going from a to b
  ring((165pt, 30pt), 20pt),
  edge((118pt, 38pt), (221pt, 38pt), stroke: dash),
  arrow((124pt, 38pt), (206pt, 38pt)),
  dot((124pt, 38pt)),
  dot((206pt, 38pt)),
  dot((146.67pt, 38pt)),
  dot((183.33pt, 38pt)),
  dot((165pt, 30pt)),
  tag(165pt, 24pt, [`c`]),
  tag(124pt, 44pt, [`a`]),
  tag(206pt, 44pt, [`b`]),
  tag(141pt, 32pt, [`[0]`]),
  tag(190pt, 32pt, [`[1]`]),
  tag(165pt, 63pt, [`circle_line(c, r, a, b)`], fill: soft),
)
