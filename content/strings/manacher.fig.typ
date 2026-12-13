#import "/typst/fig.typ": *
#let w = 26pt
#let x = 52pt
#let ch(..letters) = letters.pos().map(c => raw(c))
#let plen = (1, 0, 3, 0, 1, 6, 1, 0, 3, 0, 1)
#canvas(
  220pt,
  82pt,
  tag(x - 18pt, 13pt, [`s`]),
  cells(x, 8pt, ch("a", "b", "a", "a", "b", "a"), w: w),
  tag(x - 18pt, 25pt, [`c`]),
  tag(x - 18pt, 34pt, [`plen[c]`]),
  ..range(11).map(c => tag(x + (c + 1) * w / 2, 25pt, str(c), fill: soft)),
  ..range(11).map(c => tag(x + (c + 1) * w / 2, 34pt, str(plen.at(c)))),
  span(x + 1pt, x + 3 * w - 1pt, 44pt, [`c = 2`: `s[0, 3)`]),
  span(x + 3 * w + 1pt, x + 6 * w - 1pt, 44pt, [`c = 8`: `s[3, 6)`]),
  span(x + 1pt, x + 6 * w - 1pt, 57pt, [`c = 5`: `s[0, 6)`]),
  place(dx: 0pt, dy: 71pt, box(width: 220pt, align(center)[
    Even `c` sits under a character, odd `c` under a gap.
  ])),
)
