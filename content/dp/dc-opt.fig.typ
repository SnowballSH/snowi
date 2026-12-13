#import "/typst/fig.typ": *
// Top: old[j] + cost(j, i) for the Example's second layer.
// Bottom: one call, rows [l, r) and columns [lo, hi].
#let w = 22pt
#let gx = 76pt
#let row(i, values, best) = {
  tag(gx - 22pt, 13pt + (i - 2) * 10pt + 5pt, [`i` = #i])
  cells(gx, 13pt + (i - 2) * 10pt, values, w: w, index: false, marks: (str(best): tint))
}
#let (x0, x1, y0, y1) = (62pt, 198pt, 86pt, 146pt)
#let (xb, ym, band) = (128pt, 116pt, 8pt)
#canvas(
  216pt,
  176pt,
  ..range(4).map(j => tag(gx + j * w + w / 2, 7pt, [`j` = #(j + 1)])),
  row(2, ([17],), 0),
  row(3, ([32], [34]), 0),
  row(4, ([52], [50], [68]), 1),
  row(5, ([137], [125], [113], [125]), 2),
  place(dx: 0pt, dy: 56pt, box(width: 216pt, align(center)[
    `old[j] + cost(j, i)` in the second layer of the Example. The
    first minimum of each row (shaded) never moves left.
  ])),
  region(x0, y0, xb - x0 + 4pt, ym - band / 2 - y0, radius: 0pt),
  region(xb - 4pt, ym + band / 2, x1 - xb + 4pt, y1 - ym - band / 2, radius: 0pt),
  region(x0, y0, x1 - x0, y1 - y0, fill: none, stroke: 0.5pt + ink, radius: 0pt),
  region(x0, ym - band / 2, x1 - x0, band, fill: none, stroke: 0.5pt + ink, radius: 0pt),
  node(xb, ym, [], r: 2pt, fill: ink),
  tag(x0, y0 - 6pt, [`lo`]),
  tag(xb, y0 - 6pt, [`best`]),
  tag(x1, y0 - 6pt, [`hi`]),
  tag(24pt, y0 - 6pt, [`j` →], fill: soft),
  tag(50pt, y0 + 4pt, [`l`]),
  tag(50pt, ym, [`m`]),
  tag(48pt, y1 - 4pt, [`r - 1`]),
  tag(24pt, ym, [`i` ↓], fill: soft),
  tag((x0 + xb) / 2, (y0 + ym - band / 2) / 2, [`i < m`: `j <= best`]),
  tag((xb + x1) / 2, (y1 + ym + band / 2) / 2, [`i > m`: `j >= best`]),
  place(dx: 0pt, dy: 152pt, box(width: 216pt, align(center)[
    One call: row `m` scans every `j < m` in `[lo, hi]` and keeps the
    first minimum. The rows above then search only the left block,
    the rows below only the right block.
  ])),
)
