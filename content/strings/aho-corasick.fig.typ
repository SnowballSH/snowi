#import "/typst/fig.typ": *
#let r = 5.5pt
#let link(a, b) = {
  place(line(start: a, end: b, stroke: (paint: soft, thickness: 0.5pt, dash: "dashed")))
  arrow(
    (a.at(0) + 0.8 * (b.at(0) - a.at(0)), a.at(1) + 0.8 * (b.at(1) - a.at(1))),
    b,
    gap: r,
    paint: soft,
  )
}
#let p = (
  (16pt, 22pt),
  (60pt, 35pt),
  (105pt, 35pt),
  (60pt, 9pt),
  (105pt, 9pt),
  (150pt, 9pt),
  (82pt, 61pt),
  (127pt, 61pt),
  (150pt, 35pt),
  (195pt, 35pt),
)
#let ends = (2, 5, 7, 9)
#canvas(
  216pt,
  92pt,
  edge(p.at(0), p.at(1)),
  edge(p.at(0), p.at(3)),
  edge(p.at(1), p.at(2)),
  edge(p.at(2), p.at(8)),
  edge(p.at(8), p.at(9)),
  edge(p.at(3), p.at(4)),
  edge(p.at(4), p.at(5)),
  edge(p.at(1), p.at(6)),
  edge(p.at(6), p.at(7)),
  link(p.at(4), p.at(1)),
  link(p.at(5), p.at(2)),
  link(p.at(7), p.at(3)),
  link(p.at(9), p.at(3)),
  ..range(10).map(v => node(..p.at(v), str(v), fill: if v in ends { tint } else { white })),
  tag(36pt, 33pt, [`h`]),
  tag(36pt, 11pt, [`s`]),
  tag(82pt, 4pt, [`h`]),
  tag(127pt, 4pt, [`e`]),
  tag(84pt, 40pt, [`e`]),
  tag(129pt, 40pt, [`r`]),
  tag(172pt, 40pt, [`s`]),
  tag(66pt, 50pt, [`i`]),
  tag(104pt, 66pt, [`s`]),
  place(dx: 0pt, dy: 72pt, box(width: 216pt, align(center)[
    `pats = {he, she, his, hers}`, `node = {2, 5, 7, 9}` (grey). Dashed: `link`; every other link goes to 0. `words[5] = 2`: `she` and `he` end there.
  ])),
)
