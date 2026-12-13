#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let w = 16pt
#let x0 = 64pt
#let label(y, body) = place(dx: 0pt, dy: y - 5pt, box(width: x0 - 6pt, height: 10pt, align(right + horizon, body)))
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 224pt, align(center, body)))
#canvas(
  224pt,
  132pt,
  label(15pt, [tree `x`]),
  cells(x0, 10pt, ([7], [2], [9], [4], [1], [8]), w: w, marks: ("0": tint, "1": tint)),
  span(x0 + 1pt, x0 + 2 * w - 1pt, 25pt, [`a`: first 2]),
  span(x0 + 2 * w + 1pt, x0 + 6 * w - 1pt, 25pt, [`b`: the rest]),
  note(36pt, [#cpp[`auto [a, b] = split(x, 2)`]#py[`a, b = split(x, 2)`]: positions `[0, 2)` and `[2, 6)` of `x`.]),
  label(62pt, [`merge(b, a)`]),
  cells(x0, 57pt, ([9], [4], [1], [8], [7], [2]), w: w, marks: ("4": tint, "5": tint)),
  note(69pt, [Both trees are numbered from position 0 again.]),
  label(98pt, [`tr.root`]),
  cells(x0, 93pt, ([7], [2], [9], [4], [1], [8]), w: w, marks: ("1": tint, "2": tint, "3": tint)),
  span(x0 + 1pt, x0 + w - 1pt, 108pt, [`a`]),
  span(x0 + w + 1pt, x0 + 4 * w - 1pt, 108pt, [`b`: `[l, r)`]),
  span(x0 + 4 * w + 1pt, x0 + 6 * w - 1pt, 108pt, [`c`]),
  note(119pt, [#cpp[`on(1, 4, f)` calls `f(b)`:]#py[A range `[1, 4)`:] `split(root, 1)`, then `split(bc, 4 - 1)`.]),
)
