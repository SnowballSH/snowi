#import "/typst/fig.typ": *
// F = 60, 38, 24, 16, 8, 6, 10 at j = 0..6; lam = 8 touches j = 2, 3, 4.
#let px(j) = 50pt + j * 24pt
#let py(f) = 6pt + (60 - f) * 1.05pt
#let values = (60, 38, 24, 16, 8, 6, 10)
#canvas(
  216pt,
  104pt,
  edge((px(0), 2pt), (px(0), 78pt), stroke: 0.5pt + soft),
  edge((px(0), 78pt), (px(6) + 10pt, 78pt), stroke: 0.5pt + soft),
  ..range(6).map(j => edge((px(j), py(values.at(j))), (px(j + 1), py(values.at(j + 1))), stroke: 0.4pt + soft)),
  edge((px(0), py(40)), (px(5), py(0))),
  ..range(7).map(j => node(px(j), py(values.at(j)), [], r: 1.8pt, fill: if j == 3 { white } else { ink })),
  ..range(7).map(j => tag(px(j), 84pt, text(size: 0.85em, str(j)), fill: soft)),
  tag(px(6) + 18pt, 84pt, [$j$], fill: soft),
  tag(px(1) + 12pt, py(52), [$F(j)$], fill: soft),
  node(px(0), py(40), [], r: 1.8pt, fill: white),
  tag(px(0) - 18pt, py(40), [`v` = 40]),
  tag(px(2) + 16pt, py(24) - 5pt, [`c` = 2]),
  tag(px(3) + 20pt, py(16) - 5pt, [`k` = 3: 16]),
  tag(px(1) + 8pt, py(14), [slope $-$`lam`], fill: soft),
  place(dx: 0pt, dy: 89pt, box(width: 216pt, align(center)[
    `lam` = 8: the line touches $F$ at $j$ = 2, 3, 4. `solve(8)` returns
    `v` = 40 and `c` = 2, and $F(3) = 40 - 8 dot 3 = 16$.
  ])),
)
