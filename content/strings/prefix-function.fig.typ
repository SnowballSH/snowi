#import "/typst/fig.typ": *
#let w = 20pt
#let x = 40pt
#let ch(..letters) = letters.pos().map(c => raw(c))
#canvas(
  216pt,
  62pt,
  tag(x - 12pt, 13pt, [`s`]),
  cells(x, 8pt, ch("a", "b", "a", "a", "b", "a", "a", "b"), w: w),
  tag(x - 12pt, 23pt, [`pi`]),
  cells(x, 18pt, ([0], [0], [1], [1], [2], [3], [4], [5]), w: w, index: false, marks: ("5": tint)),
  span(x + 1pt, x + 3 * w - 1pt, 34pt, [`s[0, 3)`]),
  span(x + 3 * w + 1pt, x + 6 * w - 1pt, 34pt, [`s[3, 6)`]),
  place(dx: 0pt, dy: 49pt, box(width: 216pt, align(center)[
    `pi[5] = 3`: `aba` is the longest prefix of `s` that also ends at 5.
  ])),
)
