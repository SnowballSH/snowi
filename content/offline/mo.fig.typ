#import "/typst/fig.typ": *
#let w = 13pt
#let x0 = 9pt
#let at(i) = x0 + i * w
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 226pt, align(center, body)))
#canvas(
  226pt,
  100pt,
  tag(at(14), 3pt, [old window `[12, 16)`]),
  span(at(12), at(16), 9pt, []),
  arrow((at(12) - 1pt, 21pt), (at(9) + 1pt, 21pt)),
  tag(at(10.5), 16pt, [*1*]),
  arrow((at(16) - 1pt, 21pt), (at(14) + 1pt, 21pt)),
  tag(at(15), 16pt, [*4*]),
  cells(
    x0,
    34pt,
    range(16).map(i => []),
    w: w,
    marks: ("9": tint, "10": tint, "11": tint, "12": tint, "13": tint),
  ),
  span(at(9), at(14), 50pt, [query `[9, 14)`, shaded]),
  note(65pt, [Step *1*: `add(11)`, `add(10)`, `add(9)`. Step *4*: `remove(15)`, `remove(14)`.]),
  note(75pt, [A move makes, in this order, the calls for the new indices on the left,]),
  note(84pt, [the new ones on the right, the old ones on the left and the old ones]),
  note(93pt, [on the right, then `answer(q)`. A call passes an index, never a value.]),
)
