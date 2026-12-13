#import "/typst/fig.typ": *
#let slot(x, y, width, body, fill: white) = {
  place(dx: x - width / 2, dy: y - 6pt, rect(width: width, height: 12pt, fill: fill, stroke: 0.5pt + ink, radius: 2pt))
  tag(x, y, body)
}
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 216pt, align(center, body)))
#canvas(
  216pt,
  52pt,
  slot(22pt, 10pt, 30pt, [`s`]),
  slot(108pt, 10pt, 40pt, [`g(s)`]),
  slot(190pt, 10pt, 44pt, [`f(g(s))`]),
  arrow((37pt, 10pt), (88pt, 10pt)),
  tag(62pt, 4pt, [`g`: waiting tag]),
  arrow((128pt, 10pt), (168pt, 10pt)),
  tag(148pt, 4pt, [`f`: newer]),
  edge((22pt, 16pt), (22pt, 27pt)),
  edge((22pt, 27pt), (190pt, 27pt)),
  arrow((190pt, 27pt), (190pt, 16pt)),
  tag(106pt, 33pt, [`composition(f, g)`]),
  note(42pt, [If `g` adds 3 and `f` doubles, the result is $2(s+3)$, not $2s+3$.]),
)
#v(2pt)
#canvas(
  216pt,
  62pt,
  edge((108pt, 10pt), (56pt, 34pt)),
  edge((108pt, 10pt), (160pt, 34pt)),
  slot(108pt, 10pt, 76pt, [`d[v]`, `lz[v]`], fill: tint),
  slot(56pt, 34pt, 76pt, [`d[2v]`, `lz[2v]`]),
  slot(160pt, 34pt, 76pt, [`d[2v+1]`, `lz[2v+1]`]),
  note(45pt, [`d[v]` already includes `lz[v]`. Push to each child with `mapping`.]),
  note(53pt, [For an internal child, store `composition(lz[v], old)` as its tag.]),
)
