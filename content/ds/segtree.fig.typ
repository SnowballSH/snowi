#import "/typst/fig.typ": *
#let w = 26pt
#let bar(col, len, y, body, fill: white) = {
  place(dx: 4pt + col * w, dy: y, rect(width: len * w, height: 9pt, fill: fill, stroke: 0.5pt + ink))
  tag(4pt + col * w + len * w / 2, y + 4.5pt, body)
}
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 216pt, align(center, body)))
#let bracket(col1, col2, y, paint: ink) = {
  let (x1, x2) = (4pt + col1 * w, 4pt + col2 * w)
  place(line(start: (x1, y), end: (x2, y), stroke: 0.6pt + paint))
  place(line(start: (x1, y - 2.5pt), end: (x1, y + 0.3pt), stroke: 0.6pt + paint))
  place(line(start: (x2, y - 2.5pt), end: (x2, y + 0.3pt), stroke: 0.6pt + paint))
}
#canvas(
  216pt,
  80pt,
  bar(0, 8, 2pt, [1]),
  bar(0, 4, 13pt, [2]),
  bar(4, 4, 13pt, [3]),
  bar(0, 2, 24pt, [4]),
  bar(2, 2, 24pt, [5], fill: tint),
  bar(4, 2, 24pt, [6], fill: tint),
  bar(6, 2, 24pt, [7]),
  ..range(8).map(i => bar(i, 1, 35pt, str(8 + i), fill: if i == 1 { tint } else { white })),
  ..range(6).map(i => tag(4pt + i * w + w / 2, 50pt, raw("a[" + str(i) + "]"), fill: soft)),
  tag(4pt + 6 * w + w / 2, 50pt, [`e`], fill: soft),
  tag(4pt + 7 * w + w / 2, 50pt, [`e`], fill: soft),
  note(60pt, [`n = 6`, `size = 8`; the numbers are indices into `t`.]),
  note(69pt, [`query(1, 6)` combines `t[9]`, `t[5]`, `t[6]`, in that order.]),
)
#v(2pt)
#canvas(
  216pt,
  84pt,
  cells(4pt + w, 8pt, ([3], [1], [4], [1], [5], [9]), w: w),
  bracket(2, 5, 27pt),
  note(30pt, [`max_right(1, s <= 6)` = 4: `[1, 4)` sums to 6,]),
  note(38pt, [and `a[4]` would make it 11.]),
  bracket(4, 6, 56pt),
  note(59pt, [`min_left(5, s <= 6)` = 3: `[3, 5)` sums to 6,]),
  note(67pt, [and `a[2]` would make it 10.]),
)
