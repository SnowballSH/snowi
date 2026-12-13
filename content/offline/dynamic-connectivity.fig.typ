#import "/typst/fig.typ": *
#let w = 34pt
#let x0 = 76pt
#let h = 10pt
#let bar(l, r, y, body, fill: white) = {
  place(dx: x0 + l * w, dy: y, rect(width: (r - l) * w, height: h, fill: fill, stroke: 0.5pt + ink))
  tag(x0 + (l + r) * w / 2, y + h / 2, body)
}
#let left(y, body) = place(dx: 0pt, dy: y, box(width: x0 - 6pt, height: h, align(right + horizon, body)))
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 226pt, align(center, body)))
#canvas(
  226pt,
  116pt,
  for i in range(4) { tag(x0 + i * w + w / 2, 5pt, [query #i]) },
  for i in range(5) {
    edge((x0 + i * w, 10pt), (x0 + i * w, 80pt), stroke: (thickness: 0.3pt, paint: soft, dash: "dotted"))
  },
  left(12pt, [edge 0-1, `[0, 1)`]),
  bar(0, 1, 12pt, [], fill: tint),
  left(23pt, [edge 1-2, `[0, 3)`]),
  bar(0, 3, 23pt, [], fill: tint),
  left(34pt, [edge 2-3, `[1, 4)`]),
  bar(1, 4, 34pt, [], fill: tint),
  left(50pt, [segment tree]),
  bar(0, 4, 50pt, []),
  left(60pt, [over queries:]),
  bar(0, 2, 60pt, [1-2]),
  bar(2, 4, 60pt, [2-3]),
  bar(0, 1, 70pt, [0-1]),
  bar(1, 2, 70pt, [2-3]),
  bar(2, 3, 70pt, [1-2]),
  bar(3, 4, 70pt, []),
  note(86pt, [Each edge is stored in the $O(log q)$ nodes that tile its lifetime.]),
  note(95pt, [A DFS joins a node's edges on entry and rolls them back on exit;]),
  note(104pt, [at leaf `i` the DSU holds exactly the edges on the path from the root.]),
)
