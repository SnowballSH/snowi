#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let dot(p, r: 1.4pt, fill: ink) = place(
  dx: p.at(0) - r,
  dy: p.at(1) - r,
  circle(radius: r, fill: fill, stroke: 0.5pt + ink),
)
#let dash = (paint: soft, thickness: 0.5pt, dash: "dashed")
#let shape(fill, stroke, ..pts) = place(polygon(fill: fill, stroke: stroke, ..pts.pos()))
#canvas(
  225pt,
  80pt,
  // in_polygon: a non-convex polygon and the three answers
  shape(tint, 0.5pt + ink, (10pt, 58pt), (86pt, 58pt), (86pt, 12pt), (52pt, 34pt), (14pt, 10pt)),
  dot((34pt, 44pt)),
  tag(41pt, 44pt, [1]),
  dot((86pt, 36pt)),
  tag(93pt, 36pt, [0]),
  dot((52pt, 34pt)),
  tag(52pt, 41pt, [0]),
  dot((52pt, 16pt)),
  tag(61pt, 15pt, [$-1$]),
  dot((100pt, 58pt)),
  tag(100pt, 51pt, [$-1$]),
  tag(48pt, 76pt, [`in_polygon(v, p)`], fill: soft),
  // polygon_cut: the part left of s -> e is kept
  shape(none, dash, (132pt, 56pt), (196pt, 56pt), (214pt, 30pt), (180pt, 8pt), (136pt, 20pt)),
  shape(tint, 0.5pt + ink, (132pt, 56pt), (174pt, 56pt), (158pt, 14pt), (136pt, 20pt)),
  arrow((178pt, 66.5pt), (154pt, 3.5pt)),
  dot((178pt, 66.5pt)),
  dot((174pt, 56pt), fill: white),
  dot((158pt, 14pt), fill: white),
  tag(171pt, 67pt, [`s`]),
  tag(148pt, 5pt, [`e`]),
  tag(151pt, 37pt, [kept]),
  tag(193pt, 37pt, [cut off], fill: soft),
  tag(172pt, 76pt, [`polygon_cut(v, s, e)`], fill: soft),
)
