#import "/typst/fig.typ": *
#let w = 15pt
#let h = 10pt
// A matrix with its top-left corner at (x, y): tinted cells are pivots,
// and a heavier rule separates the last column.
#let grid(x, y, rows, pivots: ()) = {
  for (i, row) in rows.enumerate() {
    let marks = (:)
    for (pi, pj) in pivots { if pi == i { marks.insert(str(pj), tint) } }
    cells(x, y + i * h, row, w: w, h: h, marks: marks, index: false)
  }
  let cut = x + (rows.at(0).len() - 1) * w
  edge((cut, y - 2pt), (cut, y + rows.len() * h + 2pt), stroke: 1.2pt + ink)
}
#let heads(x, y) = {
  for j in range(3) { tag(x + j * w + w / 2, y, text(size: 0.85em, str(j)), fill: soft) }
  tag(x + 3 * w + w / 2, y, text(size: 0.85em, [`b`]), fill: soft)
}
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 220pt, align(center, body)))
#canvas(
  220pt,
  82pt,
  heads(22pt, 5pt),
  grid(22pt, 11pt, (([1], [2], [1], [4]), ([2], [4], [3], [9]), ([3], [6], [4], [13]))),
  arrow((90pt, 26pt), (130pt, 26pt)),
  tag(110pt, 19pt, [`gauss(a, 3)`]),
  heads(138pt, 5pt),
  grid(
    138pt,
    11pt,
    (([1], [2], [0], [3]), ([0], [0], [1], [1]), ([0], [0], [0], [0])),
    pivots: ((0, 0), (1, 2)),
  ),
  note(47pt, [Pivot columns 0 and 2: rank 2. Column 1 has no pivot, so]),
  note(56pt, [`x[1]` is free and set to 0; $x = (3, 0, 1)$ is read from column `b`.]),
  note(65pt, [A row that is 0 left of the rule and nonzero in `b` means]),
  note(74pt, [no solution. `mat_inv` appends `I` instead of `b`.]),
)
