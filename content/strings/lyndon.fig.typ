#import "/typst/fig.typ": *
#let w = 20pt
#let x = 18pt
#let ch(..letters) = letters.pos().map(c => raw(c))
#let starts = ("0": tint, "3": tint, "6": tint, "8": tint)
#canvas(
  216pt,
  50pt,
  cells(x, 8pt, ch("a", "b", "b", "a", "b", "b", "a", "b", "a"), w: w, marks: starts),
  span(x + 1pt, x + 3 * w - 1pt, 24pt, [$w_1$]),
  span(x + 3 * w + 1pt, x + 6 * w - 1pt, 24pt, [$w_2$]),
  span(x + 6 * w + 1pt, x + 8 * w - 1pt, 24pt, [$w_3$]),
  span(x + 8 * w + 1pt, x + 9 * w - 1pt, 24pt, [$w_4$]),
  place(dx: 0pt, dy: 37pt, box(width: 216pt, align(center)[
    `duval(s)` $=$ `{0, 3, 6, 8}`, the grey cells; the smallest suffix is `s[8, 9)`.
  ])),
)
