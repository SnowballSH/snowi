#import "/typst/fig.typ": *
#let w = 20pt
#let x = 40pt
#let ch(..letters) = letters.pos().map(c => raw(c))
#canvas(
  216pt,
  72pt,
  tag(x - 12pt, 13pt, [`s`]),
  cells(x, 8pt, ch("a", "b", "a", "a", "b", "a", "a", "b"), w: w),
  tag(x - 12pt, 23pt, [`z`]),
  cells(x, 18pt, ([8], [0], [1], [5], [0], [1], [2], [0]), w: w, index: false, marks: ("3": tint)),
  span(x + 1pt, x + 5 * w - 1pt, 34pt, [`s[0, 5)`]),
  span(x + 3 * w + 1pt, x + 8 * w - 1pt, 46pt, [`s[3, 8)`]),
  place(dx: 0pt, dy: 60pt, box(width: 216pt, align(center)[
    `z[3] = 5`: `s[3, 8)` equals `s[0, 5)`; the two overlap.
  ])),
)
