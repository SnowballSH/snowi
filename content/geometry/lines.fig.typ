#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let dot(p, r: 1.4pt) = place(dx: p.at(0) - r, dy: p.at(1) - r, circle(radius: r, fill: ink))
#let dash = (paint: soft, thickness: 0.5pt, dash: "dashed")
#let none-found = [#cpp[`{}`]#py[`[]`]]
#canvas(
  225pt,
  70pt,
  // side_of and line_dist on the left, line_proj on the right
  edge((4pt, 36pt), (221pt, 36pt), stroke: dash),
  arrow((24pt, 36pt), (104pt, 36pt)),
  dot((24pt, 36pt)),
  dot((104pt, 36pt)),
  tag(24pt, 43pt, [`a`]),
  tag(104pt, 43pt, [`b`]),
  tag(64pt, 10pt, [left: `side_of` $= 1$]),
  tag(64pt, 20pt, [`line_dist` $> 0$]),
  tag(64pt, 54pt, [right: `side_of` $= -1$]),
  tag(64pt, 64pt, [`line_dist` $< 0$]),
  tag(134pt, 30pt, [on it: 0]),
  edge((212pt, 10pt), (212pt, 62pt), stroke: dash),
  dot((212pt, 10pt)),
  dot((212pt, 36pt)),
  dot((212pt, 62pt)),
  tag(204pt, 10pt, [`p`]),
  tag(172pt, 42pt, [`line_proj(a, b, p)`], fill: soft),
  tag(156pt, 62pt, [`line_proj(a, b, p, `#cpp[`true`]#py[`True`]`)`], fill: soft),
)
#canvas(
  225pt,
  46pt,
  // seg_inter: the four outcomes
  edge((8pt, 30pt), (46pt, 6pt)),
  edge((10pt, 6pt), (44pt, 30pt)),
  dot((27.2pt, 18.1pt)),
  tag(27pt, 40pt, [cross: 1 point]),
  edge((64pt, 28pt), (104pt, 28pt)),
  edge((84pt, 28pt), (94pt, 6pt)),
  dot((84pt, 28pt)),
  tag(84pt, 40pt, [touch: 1 point]),
  edge((122pt, 19pt), (152pt, 19pt)),
  edge((138pt, 21pt), (170pt, 21pt), stroke: 0.5pt + soft),
  dot((138pt, 20pt)),
  dot((152pt, 20pt)),
  tag(136pt, 11pt, [`v[0]`]),
  tag(154pt, 11pt, [`v[1]`]),
  tag(146pt, 40pt, [overlap: its 2 ends]),
  edge((188pt, 28pt), (204pt, 8pt)),
  edge((202pt, 28pt), (220pt, 16pt)),
  tag(204pt, 40pt, [apart: #none-found]),
)
