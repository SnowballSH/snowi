#import "/typst/fig.typ": *
#let m = 1.3pt + ink
#canvas(
  230pt,
  54pt,
  edge((14pt, 10pt), (14pt, 42pt), stroke: m),
  edge((14pt, 10pt), (44pt, 26pt)),
  edge((14pt, 42pt), (44pt, 26pt)),
  edge((44pt, 26pt), (74pt, 26pt), stroke: m),
  edge((74pt, 26pt), (104pt, 26pt)),
  edge((104pt, 26pt), (134pt, 26pt), stroke: m),
  node(14pt, 10pt, [0]),
  node(14pt, 42pt, [1]),
  node(44pt, 26pt, [2]),
  node(74pt, 26pt, [3]),
  node(104pt, 26pt, [4]),
  node(134pt, 26pt, [5]),
  tag(90pt, 44pt, [Bold pairs: `mate[mate[v]] = v`.], fill: soft, width: 120pt),
  tag(188pt, 12pt, [`mate`]),
  cells(149pt, 24pt, ([1], [0], [3], [2], [5], [4])),
)
