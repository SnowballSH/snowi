#import "/typst/fig.typ": *
#let g = 5.5pt
#canvas(
  200pt,
  64pt,
  arrow((14pt, 32pt), (80pt, 10pt), gap: g, paint: soft),
  arrow((14pt, 32pt), (80pt, 54pt), gap: g, thickness: 1.2pt),
  arrow((80pt, 54pt), (80pt, 10pt), gap: g, thickness: 1.2pt),
  arrow((80pt, 10pt), (118pt, 32pt), gap: g, thickness: 1.2pt),
  arrow((118pt, 32pt), (80pt, 54pt), gap: g, paint: soft),
  node(14pt, 32pt, [0]),
  node(80pt, 10pt, [1]),
  node(118pt, 32pt, [2]),
  node(80pt, 54pt, [3]),
  tag(44pt, 15pt, [5], fill: soft),
  tag(44pt, 49pt, [4]),
  tag(74pt, 32pt, [1]),
  tag(103pt, 16pt, [1]),
  tag(103pt, 48pt, [1], fill: soft),
  tag(164pt, 20pt, [`solve(0)`: cost 6]),
  tag(164pt, 32pt, [`par = [-1, 3, 1, 0]`]),
  tag(164pt, 46pt, [picked edges are bold], fill: soft),
)
