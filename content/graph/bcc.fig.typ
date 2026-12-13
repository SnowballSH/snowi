#import "/typst/fig.typ": *
#let wide(x, y, body) = place(dx: x - 80pt, dy: y - 10pt, box(width: 160pt, height: 20pt, align(center + horizon, body)))
#let block-node(x, y, body) = {
  place(dx: x - 5.5pt, dy: y - 5.5pt, rect(width: 11pt, height: 11pt, fill: tint, stroke: 0.5pt + ink))
  tag(x, y, body)
}
#canvas(
  230pt,
  74pt,
  // the graph: n = 6, each edge labeled with comp[e]
  edge((8pt, 12pt), (8pt, 48pt)),
  edge((8pt, 48pt), (36pt, 30pt)),
  edge((36pt, 30pt), (8pt, 12pt)),
  edge((36pt, 30pt), (68pt, 30pt)),
  edge((68pt, 27pt), (100pt, 27pt)),
  edge((68pt, 33pt), (100pt, 33pt)),
  place(dx: 100.5pt, dy: 15.5pt, circle(radius: 5.5pt, stroke: 0.5pt + ink)),
  node(8pt, 12pt, [0]),
  node(8pt, 48pt, [1]),
  node(36pt, 30pt, [2], fill: tint),
  node(68pt, 30pt, [3], fill: tint),
  node(100pt, 30pt, [4]),
  node(100pt, 52pt, [5]),
  tag(3pt, 30pt, [2], fill: soft),
  tag(25pt, 44pt, [2], fill: soft),
  tag(25pt, 15pt, [2], fill: soft),
  tag(52pt, 25pt, [1], fill: soft),
  tag(52pt, 36pt, [bridge], fill: soft),
  tag(84pt, 22pt, [0], fill: soft),
  tag(84pt, 38pt, [0], fill: soft),
  tag(106pt, 8pt, [loop: $-1$], fill: soft),
  wide(56pt, 68pt, [`comp[e]` on edges; `cut[v]` shaded]),
  // the block-cut forest
  edge((132pt, 12pt), (147pt, 30pt)),
  edge((132pt, 48pt), (147pt, 30pt)),
  edge((147pt, 30pt), (224pt, 30pt)),
  node(132pt, 12pt, [0]),
  node(132pt, 48pt, [1]),
  block-node(147pt, 30pt, [8]),
  node(163pt, 30pt, [2], fill: tint),
  block-node(179pt, 30pt, [7]),
  node(195pt, 30pt, [3], fill: tint),
  block-node(211pt, 30pt, [6]),
  node(224pt, 30pt, [4]),
  node(224pt, 52pt, [5]),
  tag(147pt, 41pt, [`n+2`], fill: soft),
  tag(179pt, 41pt, [`n+1`], fill: soft),
  tag(211pt, 41pt, [`n+0`], fill: soft),
  tag(179pt, 68pt, [`tree`: squares are blocks]),
)
