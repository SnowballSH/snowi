#import "/typst/fig.typ": *
#let w = 20pt
#let x = 28pt
#let ch(..letters) = letters.pos().map(c => raw(c))
#let grey = ("2": tint, "3": tint, "4": tint, "5": tint)
#canvas(
  216pt,
  64pt,
  cells(x, 8pt, ch("a", "b", "r", "a", "c", "a", "d", "a"), w: w, marks: grey),
  span(x + 1pt, x + 2 * w - 1pt, 24pt, [`h[2]`]),
  span(x + 1pt, x + 6 * w - 1pt, 37pt, [`h[6]`]),
  place(dx: 0pt, dy: 51pt, box(width: 216pt, align(center)[
    `get(2, 6)` $=$ `h[6]` $-$ `h[2]` $dot B^4 mod M$: the gray cells `s[2, 6)`.
  ])),
)
