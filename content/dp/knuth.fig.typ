#import "/typst/fig.typ": *
#let w = 26pt
#let bx(i) = 43pt + i * w
#canvas(
  216pt,
  76pt,
  cells(bx(0), 13pt, ([3], [1], [4], [1], [5]), w: w, index: false),
  ..range(6).map(i => tag(bx(i), 7pt, text(size: 0.85em, str(i)), fill: soft)),
  tag(14pt, 7pt, [boundary], fill: soft),
  tag(14pt, 18pt, [pile sizes], fill: soft),
  span(bx(1), bx(3) - 2pt, 29pt, [`dp[1][3]` = 5]),
  span(bx(3) + 2pt, bx(5), 29pt, [`dp[3][5]` = 6]),
  span(bx(1), bx(5), 45pt, [`dp[1][5]` = `w(1, 5)` + 5 + 6 = 22]),
  place(dx: 0pt, dy: 58pt, box(width: 216pt, align(center)[
    `n` = 5 piles between boundaries 0..5. `[l, r)` = `[1, 5)` is
    piles 1..4, split at boundary `k` = 3; `w(1, 5)` = 11, their sum.
  ])),
)
