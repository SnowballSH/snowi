#import "/typst/fig.typ": *
#let w = 16pt
#let x0 = 52pt
#let label(y, body) = place(dx: 0pt, dy: y - 5pt, box(width: x0 - 6pt, height: 10pt, align(right + horizon, body)))
#let after(y, body) = place(dx: x0 + 6 * w + 6pt, dy: y - 5pt, box(height: 10pt, align(left + horizon, body)))
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 224pt, align(center, body)))
#let row(y, values, h) = {
  let marks = (:)
  for (i, v) in values.enumerate() {
    if calc.odd(calc.quo(v, calc.pow(2, h))) { marks.insert(str(i), tint) }
  }
  cells(x0, y, values.map(v => [#v]), w: w, marks: marks)
}
#canvas(
  224pt,
  127pt,
  label(15pt, [level `h = 2`]),
  row(10pt, (5, 1, 4, 1, 3, 6), 2),
  after(15pt, [`zeros[2] = 3`]),
  span(x0 + w + 1pt, x0 + 5 * w - 1pt, 25pt, [positions `[1, 5)`]),
  label(49pt, [level `h = 1`]),
  row(44pt, (1, 1, 3, 5, 4, 6), 1),
  after(49pt, [`zeros[1] = 4`]),
  span(x0 + 1pt, x0 + 3 * w - 1pt, 59pt, [bit 2 is 0: `[0, 3)`]),
  span(x0 + 4 * w + 1pt, x0 + 5 * w - 1pt, 59pt, []),
  tag(x0 + 5 * w + 6pt, 64.5pt, [bit 2 is 1: `[4, 5)`]),
  label(83pt, [level `h = 0`]),
  row(78pt, (1, 1, 5, 4, 3, 6), 0),
  after(83pt, [`zeros[0] = 2`]),
  note(94pt, [`a = 5 1 4 1 3 6`. Row `h` is the order in which level `h` stores the]),
  note(102pt, [values; shaded cells have bit `h` set. The unshaded cells, then the]),
  note(110pt, [shaded ones, each group in its old order, form the next row. The]),
  note(118pt, [values of `a[1, 5)` stay together: one range for each value of the bit.]),
)
