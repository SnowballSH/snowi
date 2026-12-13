#import "/typst/fig.typ": *
#let w = 22pt
#let bar(x0, col, len, row, body, fill: white) = {
  let y = 14pt + row * 12pt
  place(dx: x0 + col * w, dy: y, rect(width: len * w, height: 10pt, fill: fill, stroke: 0.5pt + ink))
  tag(x0 + col * w + len * w / 2, y + 5pt, body)
}
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 224pt, align(center, body)))
#let xa = 10pt
#let xb = 126pt
#canvas(
  224pt,
  142pt,
  tag(xa + 2 * w, 6pt, [version `v`]),
  bar(xa, 0, 4, 0, [10]),
  bar(xa, 0, 2, 1, [3]),
  bar(xa, 2, 2, 1, [7]),
  ..range(4).map(i => bar(xa, i, 1, 2, [#(i + 1)])),
  ..range(4).map(i => tag(xa + i * w + w / 2, 55pt, text(size: 0.85em, str(i)), fill: soft)),
  tag(xb + 2 * w, 6pt, [`w = st.add(v, 2, 5)`]),
  bar(xb, 0, 4, 0, [15], fill: tint),
  bar(xb, 0, 2, 1, [3]),
  bar(xb, 2, 2, 1, [12], fill: tint),
  bar(xb, 0, 1, 2, [1]),
  bar(xb, 1, 1, 2, [2]),
  bar(xb, 2, 1, 2, [8], fill: tint),
  bar(xb, 3, 1, 2, [4]),
  ..range(4).map(i => tag(xb + i * w + w / 2, 55pt, text(size: 0.85em, str(i)), fill: soft)),
  note(62pt, [Each node shows its sum. Shaded: the nodes `add` creates, one per]),
  note(70pt, [level. The white nodes of `w` are `v`'s own nodes, shared, not copied.]),
  cells(73pt, 96pt, ([5], [1], [4], [1], [3], [9]), w: 13pt, marks: ("1": tint, "2": tint, "3": tint, "4": tint)),
  tag(60pt, 101pt, [`a`]),
  span(86pt, 138pt, 111pt, [`root[5]` minus `root[1]`]),
  note(124pt, [`root[j]` counts the values of `a[0, j)`, so `kth(root[1], root[5], k)`]),
  note(132pt, [answers for `a[1, 5)`: the difference counts exactly the shaded cells.]),
)
