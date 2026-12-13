#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 224pt, align(center, body)))
#let r = 9pt
#let pos = (
  "000": (112pt, 82pt),
  "001": (62pt, 58pt),
  "010": (112pt, 58pt),
  "100": (162pt, 58pt),
  "011": (62pt, 32pt),
  "101": (112pt, 32pt),
  "110": (162pt, 32pt),
  "111": (112pt, 8pt),
)
#let link(a, b) = edge(pos.at(a), pos.at(b), stroke: 0.4pt + soft)
#let mask(m, fill: white, stroke: 0.5pt + ink) = {
  let (px, py) = pos.at(m)
  place(dx: px - 12pt, dy: py - 6pt, rect(width: 24pt, height: 12pt, radius: 3pt, fill: fill, stroke: stroke))
  tag(px, py, raw(m))
}
#canvas(
  224pt,
  118pt,
  link("000", "001"), link("000", "010"), link("000", "100"),
  link("001", "011"), link("001", "101"), link("010", "011"),
  link("010", "110"), link("100", "101"), link("100", "110"),
  link("011", "111"), link("101", "111"), link("110", "111"),
  mask("000", fill: tint),
  mask("001", fill: tint),
  mask("010"),
  mask("100", fill: tint),
  mask("011"),
  mask("101", fill: tint, stroke: 1.2pt + ink),
  mask("110"),
  mask("111", stroke: 1.2pt + ink),
  tag(24pt, 82pt, [$emptyset$ = index 0], width: 60pt),
  tag(200pt, 8pt, [all = index 7], width: 60pt),
  note(96pt, [Masks of 3 elements; a line adds one element. For `S = 101` (index 5):]),
  note(105pt, [#cpp[`'|'`]#py[`"|"`] sums the shaded submasks, `a[0] + a[1] + a[4] + a[5]`;]),
  note(114pt, [#cpp[`'&'`]#py[`"&"`] sums the bold supermasks, `a[5] + a[7]`.]),
)
