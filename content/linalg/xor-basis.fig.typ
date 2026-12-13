#import "/typst/fig.typ": *
#let w = 11pt
#let h = 9pt
// One basis slot per row, highest bit first; the leading 1 is tinted.
#let slots(x, y, rows) = {
  for j in range(4) { tag(x + j * w + w / 2, y - 5pt, text(size: 0.85em, str(3 - j)), fill: soft) }
  for (i, row) in rows.enumerate() {
    let (bits, lead) = row
    let marks = if lead == none { (:) } else { (str(lead): tint) }
    cells(x, y + i * h, bits.clusters().map(c => [#c]), w: w, h: h, marks: marks, index: false)
    tag(x - 13pt, y + i * h + h / 2, raw("p[" + str(3 - i) + "]"))
  }
}
#let side(x, y, i, body) = place(dx: x, dy: y + i * h - 0.5pt, box(height: h, align(horizon, body)))
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 226pt, align(center, body)))
#canvas(
  226pt,
  82pt,
  tag(52pt, 4pt, [`XorBasis`: insert 6, 5, 3, 9]),
  slots(28pt, 19pt, (("1001", 0), ("0110", 1), ("0011", 2), ("0000", none))),
  side(75pt, 19pt, 0, [9]),
  side(75pt, 19pt, 1, [6]),
  side(75pt, 19pt, 2, [5 #sym.xor 6]),
  side(75pt, 19pt, 3, [empty]),
  tag(168pt, 4pt, [`PrefixXorBasis`: `a = 5, 6, 3, 4`], width: 120pt),
  slots(134pt, 19pt, (("0000", none), ("0100", 1), ("0011", 2), ("0001", 3))),
  side(181pt, 19pt, 0, [empty]),
  side(181pt, 19pt, 1, [`pos` 3: `a[3]`]),
  side(181pt, 19pt, 2, [`pos` 2: `a[2]`]),
  side(181pt, 19pt, 3, [`pos` 1: 6 #sym.xor 3 #sym.xor 4]),
  note(62pt, [`p[b]` has its highest set bit at `b`. Inserting 3 meets `p[1]`,]),
  note(71pt, [becomes 0 and is rejected. `max_xor(l)` uses the slots with `pos[b] >= l`.]),
)
