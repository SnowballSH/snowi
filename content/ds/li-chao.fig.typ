#import "/typst/fig.typ": *
#let px(x) = 18pt + x * 20pt
#canvas(
  216pt,
  50pt,
  edge((8pt, 30pt), (208pt, 30pt), stroke: 0.5pt + soft),
  span(px(2), px(7), 14pt, []),
  tag(px(2), 7pt, [`l` = 2]),
  tag(px(7), 7pt, [`r` = 7]),
  ..(1, 3, 4, 7, 9).map(x => node(px(x), 30pt, str(x), fill: if x == 3 or x == 4 { tint } else { white })),
  place(dx: 0pt, dy: 40pt, box(width: 216pt, align(center)[
    `xs` = 1, 3, 4, 7, 9: `add_segment(k, m, 2, 7)` reaches 3 and 4, not 7.
  ])),
)
