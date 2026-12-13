#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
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
#let p = ((42pt, 9pt), (160pt, 9pt), (70pt, 35pt), (24pt, 35pt), (24pt, 61pt), (160pt, 35pt), (160pt, 61pt))
#let w = 20pt
#let x = 72pt
#canvas(
  216pt,
  118pt,
  edge(p.at(0), p.at(2)),
  edge(p.at(0), p.at(3)),
  edge(p.at(3), p.at(4)),
  edge(p.at(1), p.at(5)),
  edge(p.at(5), p.at(6)),
  link(p.at(1), p.at(0)),
  link(p.at(2), p.at(1)),
  link(p.at(3), p.at(1)),
  link(p.at(4), p.at(2)),
  link(p.at(5), p.at(2)),
  link(p.at(6), p.at(3)),
  square-node(..p.at(0), [0]),
  square-node(..p.at(1), [1]),
  ..range(2, 7).map(v => node(..p.at(v), str(v))),
  tag(18pt, 9pt, [len $-1$], fill: soft),
  tag(182pt, 9pt, [empty], fill: soft),
  tag(82pt, 40pt, [`a`]),
  tag(12pt, 35pt, [`b`]),
  tag(8pt, 61pt, [`aba`]),
  tag(174pt, 35pt, [`aa`]),
  tag(180pt, 61pt, [`baab`]),
  tag(x - 22pt, 83pt, [`s`]),
  cells(x, 78pt, ([`a`], [`b`], [`a`], [`a`], [`b`]), w: w),
  tag(x - 22pt, 93pt, [`suf[i]`]),
  cells(x, 88pt, ([2], [3], [4], [5], [6]), w: w, index: false),
  place(dx: 0pt, dy: 102pt, box(width: 216pt, align(center)[
    `s = abaab`. Solid: #cpp[`next`]#py[`nxt`] (add its letter on both sides); dashed: `link`. `suf[3] = 5`: `aa` is the longest palindrome ending at `s[3]`.
  ])),
)
