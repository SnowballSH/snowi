#import "/typst/fig.typ": *
#let w = 22pt
#canvas(
  216pt,
  62pt,
  cells(20pt, 8pt, ([5], [2], [4], [2], [7], [1], [3], [6]), w: w, marks: ("3": tint, "4": tint)),
  span(20pt + 1 * w, 20pt + 5 * w, 24pt, [`t[2][1]` = 2]),
  span(20pt + 3 * w, 20pt + 7 * w, 37pt, [`t[2][3]` = 1]),
  place(dx: 0pt, dy: 51pt, box(width: 216pt, align(center)[
    `query(1, 7)` = `op(t[2][1], t[2][3])`; cells 3 and 4 are used twice.
  ])),
)
