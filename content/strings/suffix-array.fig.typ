#import "/typst/fig.typ": *
#let ltag(x, y, body, fill: ink) = place(
  dx: x,
  dy: y - 10pt,
  box(height: 20pt, align(left + horizon, text(fill: fill, body))),
)
#let rows = ((5, "a"), (3, "ana"), (1, "anana"), (0, "banana"), (4, "na"), (2, "nana"))
#let lcp = (1, 3, 0, 0, 2)
#let y(i) = 18pt + i * 9pt
#canvas(
  216pt,
  88pt,
  tag(30pt, 7pt, [`i`], fill: soft),
  tag(58pt, 7pt, [`sa[i]`]),
  ltag(84pt, 7pt, [suffix `s[sa[i], n)`]),
  tag(176pt, 7pt, [`lcp[i]`]),
  edge((16pt, 12.5pt), (200pt, 12.5pt), stroke: 0.4pt + soft),
  ..rows.enumerate().map(((i, row)) => tag(30pt, y(i), str(i), fill: soft)),
  ..rows.enumerate().map(((i, row)) => tag(58pt, y(i), str(row.at(0)))),
  ..rows.enumerate().map(((i, row)) => ltag(84pt, y(i), raw(row.at(1)))),
  ..lcp.enumerate().map(((i, v)) => tag(176pt, y(i) + 4.5pt, str(v))),
  ..lcp.enumerate().map(((i, v)) => edge((150pt, y(i) + 4.5pt), (166pt, y(i) + 4.5pt), stroke: 0.4pt + soft)),
  place(dx: 0pt, dy: 70pt, box(width: 216pt, align(center)[
    `s = banana`. `lcp[i]` sits between rows `i` and `i + 1`. Suffixes 5 and 1 have ranks 0 and 2: they share `min(lcp[0], lcp[1]) = 1`.
  ])),
)
