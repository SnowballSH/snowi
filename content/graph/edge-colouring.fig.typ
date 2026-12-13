#import "/typst/fig.typ": *
#let wide(x, y, body) = place(dx: x - 80pt, dy: y - 10pt, box(width: 160pt, height: 20pt, align(center + horizon, body)))
#canvas(
  200pt,
  76pt,
  edge((60pt, 12pt), (140pt, 12pt), stroke: 1.2pt + ink),
  edge((60pt, 54pt), (140pt, 54pt), stroke: 1.2pt + ink),
  edge((60pt, 12pt), (140pt, 54pt)),
  edge((60pt, 54pt), (140pt, 12pt)),
  node(60pt, 12pt, [0]),
  node(60pt, 54pt, [1]),
  node(140pt, 12pt, [0]),
  node(140pt, 54pt, [1]),
  tag(100pt, 7pt, [1]),
  tag(100pt, 59pt, [1]),
  tag(90pt, 22pt, [0]),
  tag(90pt, 45pt, [0]),
  tag(28pt, 33pt, [left `u`], fill: soft),
  tag(172pt, 33pt, [right `v`], fill: soft),
  wide(100pt, 70pt, [Each color forms a matching. Bold: `col[e] = 1`.]),
)
