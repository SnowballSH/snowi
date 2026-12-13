#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let w = 22pt
#canvas(
  216pt,
  36pt,
  cells(20pt, 9pt, ([3], [1], [4], [1], [5], [9], [2], [6]), w: w, marks: (
    "1": tint,
    "2": tint,
    "4": tint,
    "7": tint,
  )),
  place(dx: 0pt, dy: 25pt, box(width: 216pt, align(center)[
    `lis(a)` gives indices #cpp[`{1, 2, 4, 7}`]#py[`[1, 2, 4, 7]`]. Values: $1 < 4 < 5 < 6$.
  ])),
)
