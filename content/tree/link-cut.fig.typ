#import "/typst/fig.typ": *
#let wide(x, y, body, fill: ink) = place(
  dx: x - 110pt,
  dy: y - 10pt,
  box(width: 220pt, height: 20pt, align(center + horizon, text(fill: fill, body))),
)
#let root = 1.2pt + ink
#canvas(
  228pt,
  101pt,
  edge((34pt, 10pt), (34pt, 30pt)),
  edge((34pt, 30pt), (34pt, 50pt)),
  edge((72pt, 10pt), (72pt, 30pt)),
  node(34pt, 10pt, [`a`], stroke: root),
  node(34pt, 30pt, [`u`], fill: tint),
  node(34pt, 50pt, [`c`]),
  node(72pt, 10pt, [`r`], stroke: root),
  node(72pt, 30pt, [`v`], fill: tint),
  arrow((90pt, 30pt), (138pt, 30pt)),
  tag(114pt, 24pt, [`link(u, v)`]),
  edge((170pt, 8pt), (170pt, 26pt)),
  edge((170pt, 26pt), (170pt, 44pt)),
  edge((170pt, 44pt), (156pt, 62pt)),
  edge((170pt, 44pt), (184pt, 62pt)),
  node(170pt, 8pt, [`r`], stroke: root),
  node(170pt, 26pt, [`v`], fill: tint),
  node(170pt, 44pt, [`u`], fill: tint),
  node(156pt, 62pt, [`a`]),
  node(184pt, 62pt, [`c`]),
  wide(114pt, 76pt, [bold: roots. `u`'s tree is turned so that `u` is on top,]),
  wide(114pt, 85pt, [then hung below `v`; the root `r` of `v`'s tree stays.]),
  wide(114pt, 94pt, [Then `cut(u)` leaves the roots `r`, `u`; `cut(u, v)` leaves `v`, `u`.]),
)
