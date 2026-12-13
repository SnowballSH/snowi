#import "/typst/fig.typ": *
#let w = 26pt
#let bar(col, len, y, body, fill: white) = {
  place(dx: 4pt + col * w, dy: y, rect(width: len * w, height: 9pt, fill: fill, stroke: 0.5pt + ink))
  tag(4pt + col * w + len * w / 2, y + 4.5pt, body)
}
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 216pt, align(center, body)))
#canvas(
  216pt,
  96pt,
  cells(4pt, 8pt, range(8).map(i => raw("a[" + str(i) + "]")), w: w, index: false),
  bar(0, 1, 22pt, [`t[0]`]),
  bar(2, 1, 22pt, [`t[2]`]),
  bar(4, 1, 22pt, [`t[4]`]),
  bar(6, 1, 22pt, [`t[6]`], fill: tint),
  bar(0, 2, 33pt, [`t[1]`]),
  bar(4, 2, 33pt, [`t[5]`], fill: tint),
  bar(0, 4, 44pt, [`t[3]`], fill: tint),
  bar(0, 8, 55pt, [`t[7]`]),
  note(68pt, [`t[i]` is the sum of the cells above it and ends at `a[i]`.]),
  note(77pt, [`query(7)` = `t[6] + t[5] + t[3]`, the shaded blocks.]),
  note(86pt, [`add(2, d)` changes `t[2]`, `t[3]` and `t[7]`.]),
)
