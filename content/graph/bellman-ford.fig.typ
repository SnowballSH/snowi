#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let g = 5.5pt
#canvas(
  222pt,
  62pt,
  region(76pt, 4pt, 104pt, 44pt),
  arrow((12pt, 18pt), (50pt, 18pt), gap: g),
  arrow((50pt, 18pt), (90pt, 18pt), gap: g),
  arrow((90pt, 15pt), (128pt, 15pt), gap: g),
  arrow((128pt, 21pt), (90pt, 21pt), gap: g),
  arrow((128pt, 18pt), (166pt, 18pt), gap: g),
  node(12pt, 18pt, [`s`]),
  node(50pt, 18pt, []),
  node(90pt, 18pt, []),
  node(128pt, 18pt, []),
  node(166pt, 18pt, []),
  node(206pt, 18pt, []),
  tag(31pt, 12pt, [4], fill: soft),
  tag(70pt, 12pt, [1], fill: soft),
  tag(109pt, 9pt, [2], fill: soft),
  tag(109pt, 27pt, [$-3$], fill: soft),
  tag(147pt, 12pt, [5], fill: soft),
  tag(12pt, 32pt, [0]),
  tag(50pt, 32pt, [4]),
  tag(128pt, 40pt, [`dist =` #cpp[`LLONG_MIN`]#py[`-INF`]]),
  tag(206pt, 32pt, [#cpp[`LLONG_MAX`]#py[`INF`]]),
  tag(111pt, 56pt, [The cycle costs $2 - 3 = -1$. Every shaded distance is unbounded below.], width: 222pt),
)
