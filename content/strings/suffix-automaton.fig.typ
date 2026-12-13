#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let r = 5.5pt
// Both ends moved `d` to the left of the direction of travel, so an
// edge and the link running back along it do not overlap.
#let aside(a, b, d) = {
  let (dx, dy) = ((b.at(0) - a.at(0)).pt(), (b.at(1) - a.at(1)).pt())
  let len = calc.sqrt(dx * dx + dy * dy)
  let (nx, ny) = (dy / len * d, -dx / len * d)
  ((a.at(0) + nx, a.at(1) + ny), (b.at(0) + nx, b.at(1) + ny))
}
#let go(a, b) = arrow(..aside(a, b, 1.6pt), gap: r)
#let link(a, b) = {
  let (p, q) = aside(a, b, 1.6pt)
  place(line(start: p, end: q, stroke: (paint: soft, thickness: 0.5pt, dash: "dashed")))
  arrow(
    (p.at(0) + 0.6 * (q.at(0) - p.at(0)), p.at(1) + 0.6 * (q.at(1) - p.at(1))),
    q,
    gap: r,
    paint: soft,
  )
}
#let (n0, n1, n2, n3, n4) = ((24pt, 14pt), (76pt, 14pt), (128pt, 14pt), (180pt, 14pt), (102pt, 44pt))
#let w = 30pt
#let x = 56pt
#canvas(
  220pt,
  124pt,
  go(n0, n1),
  go(n1, n2),
  go(n2, n3),
  go(n0, n4),
  go(n4, n3),
  link(n1, n0),
  link(n2, n4),
  link(n3, n4),
  link(n4, n0),
  node(..n0, [0]),
  node(..n1, [1]),
  node(..n2, [2]),
  node(..n3, [3]),
  node(..n4, [4], fill: tint),
  tag(50pt, 7pt, [`a`]),
  tag(102pt, 7pt, [`b`]),
  tag(154pt, 7pt, [`b`]),
  tag(57pt, 36pt, [`b`]),
  tag(148pt, 36pt, [`b`]),
  tag(x - 18pt, 62pt, [`v`], fill: soft),
  tag(x - 18pt, 73pt, [strings]),
  cells(x, 68pt, ([`""`], [`a`], [`ab`], [`abb bb`], [`b`]), w: w),
  tag(x - 18pt, 83pt, [`len[v]`]),
  cells(x, 78pt, ([0], [1], [2], [3], [1]), w: w, index: false),
  tag(x - 18pt, 93pt, [`link[v]`]),
  cells(x, 88pt, ([$-1$], [0], [4], [4], [0]), w: w, index: false),
  tag(x - 18pt, 103pt, [`cnt[v]`]),
  cells(x, 98pt, ([3], [1], [1], [1], [2]), w: w, index: false),
  place(dx: 0pt, dy: 112pt, box(width: 220pt, align(center)[
    `abb` after `count()`. Solid: #cpp[`next`]#py[`nxt`]. Dashed: `link`. Clone 4 counts both `b`s.
  ])),
)
