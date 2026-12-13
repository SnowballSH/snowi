#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let w = 18pt
#canvas(
  216pt,
  60pt,
  arrow((28pt, 30pt), (28pt, 10pt), gap: 5.5pt),
  arrow((56pt, 30pt), (28pt, 10pt), gap: 5.5pt),
  arrow((56pt, 50pt), (56pt, 30pt), gap: 5.5pt),
  node(28pt, 10pt, [0]),
  node(28pt, 30pt, [1]),
  node(56pt, 30pt, [3]),
  node(56pt, 50pt, [4]),
  node(84pt, 10pt, [2]),
  cpp({
    tag(110pt, 21pt, [`e`])
    cells(122pt, 16pt, ([-4], [0], [-1], [0], [3]), w: w)
    place(dx: 100pt, dy: 34pt, box(width: 116pt, align(center)[
      a parent, or minus the set's size
    ]))
  }),
  py({
    tag(106pt, 15pt, [`parent`])
    cells(122pt, 10pt, ([0], [0], [2], [0], [3]), w: w)
    tag(106pt, 31pt, [`sizes`])
    cells(122pt, 26pt, ([4], [], [1], [], []), w: w, index: false)
    place(dx: 100pt, dy: 42pt, box(width: 116pt, align(center)[
      `sizes` counts only at representatives
    ]))
  }),
)
