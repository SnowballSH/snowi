#import "/typst/fig.typ": *
#let wide(x, y, body) = place(dx: x - 80pt, dy: y - 10pt, box(width: 160pt, height: 20pt, align(center + horizon, body)))
#let w = 17pt
#canvas(
  226pt,
  64pt,
  edge((10pt, 12pt), (10pt, 48pt)),
  edge((10pt, 48pt), (38pt, 30pt)),
  edge((38pt, 30pt), (10pt, 12pt)),
  edge((38pt, 27pt), (74pt, 27pt)),
  edge((38pt, 33pt), (74pt, 33pt)),
  node(10pt, 12pt, [0]),
  node(10pt, 48pt, [1]),
  node(38pt, 30pt, [2]),
  node(74pt, 30pt, [3]),
  tag(4pt, 30pt, [0], fill: soft),
  tag(26pt, 44pt, [1], fill: soft),
  tag(26pt, 16pt, [2], fill: soft),
  tag(56pt, 22pt, [3], fill: soft),
  tag(56pt, 38pt, [4], fill: soft),
  tag(42pt, 57pt, [edge ids in grey], fill: soft),
  tag(104pt, 19pt, [`vs`]),
  cells(116pt, 14pt, ([0], [1], [2], [3], [2], [0]), w: w),
  tag(104pt, 43pt, [`es`]),
  cells(116pt + w / 2, 38pt, ([0], [1], [3], [4], [2]), w: w),
  wide(167pt, 57pt, [edge `es[i]` joins `vs[i]` and `vs[i + 1]`]),
)
