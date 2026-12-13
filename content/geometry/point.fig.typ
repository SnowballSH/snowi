#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let dot(p, r: 1.4pt) = place(dx: p.at(0) - r, dy: p.at(1) - r, circle(radius: r, fill: ink))
#let dash = (paint: soft, thickness: 0.5pt, dash: "dashed")
#let ray(c, r, deg) = (c.at(0) + r * calc.cos(deg * 1deg), c.at(1) - r * calc.sin(deg * 1deg))
#let c = (172pt, 42pt)
#canvas(
  225pt,
  86pt,
  // left: the sign of the cross product
  edge((62pt, 38pt), (112pt, 26pt), stroke: dash),
  arrow((12pt, 50pt), (62pt, 38pt)),
  arrow((62pt, 38pt), (74pt, 12pt), paint: soft),
  arrow((62pt, 38pt), (88pt, 60pt), paint: soft),
  dot((12pt, 50pt)),
  dot((62pt, 38pt)),
  dot((74pt, 12pt)),
  dot((88pt, 60pt)),
  dot((104pt, 28pt)),
  tag(8pt, 57pt, [`o`]),
  tag(58pt, 45pt, [`a`]),
  tag(67pt, 8pt, [`b`]),
  tag(96pt, 63pt, [`b`]),
  tag(106pt, 21pt, [`b`]),
  tag(36pt, 16pt, [$> 0$: left turn]),
  tag(48pt, 64pt, [$< 0$: right turn]),
  tag(120pt, 34pt, [$= 0$]),
  tag(58pt, 80pt, [sign of #cpp[`o.cross(a, b)`]#py[`cross3(o, a, b)`]], fill: soft),
  // right: the order of angle_less
  place(polygon(fill: tint, ..range(0, 19).map(i => ray(c, 24pt, i * 10)))),
  ..range(0, 8).map(i => arrow(c, ray(c, 24pt, i * 45))),
  ..range(0, 8).map(i => tag(..ray(c, 30pt, i * 45), [#(i + 1)])),
  tag(172pt, 3pt, [`half` false: $[0, pi)$], fill: soft),
  tag(172pt, 82pt, [`half` true: $[pi, 2 pi)$], fill: soft),
  tag(214pt, 42pt, [$+x$], fill: soft),
)
