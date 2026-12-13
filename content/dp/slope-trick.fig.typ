#import "/typst/fig.typ": *
// Breakpoints at x = 40, 80 (L) and 136, 176 (R); slopes -2 .. +2.
#let ys = (4pt, 28pt, 52pt, 52pt, 28pt, 4pt)
#let xs = (20pt, 40pt, 80pt, 136pt, 176pt, 196pt)
#let base = 66pt
#canvas(
  216pt,
  104pt,
  edge((10pt, base), (206pt, base), stroke: 0.5pt + soft),
  edge((10pt, 52pt), (206pt, 52pt), stroke: (paint: soft, thickness: 0.4pt, dash: "dashed")),
  ..range(1, 5).map(i => edge((xs.at(i), ys.at(i)), (xs.at(i), base), stroke: 0.4pt + soft)),
  ..range(5).map(i => edge((xs.at(i), ys.at(i)), (xs.at(i + 1), ys.at(i + 1)), stroke: 0.8pt + ink)),
  ..range(1, 5).map(i => node(xs.at(i), ys.at(i), [], r: 1.8pt, fill: ink)),
  tag(22pt, 22pt, [$-2$], fill: soft),
  tag(68pt, 33pt, [$-1$], fill: soft),
  tag(108pt, 47pt, [slope 0], fill: soft),
  tag(148pt, 33pt, [$+1$], fill: soft),
  tag(195pt, 22pt, [$+2$], fill: soft),
  tag(108pt, 57pt, [`min_f`]),
  tag(40pt, base + 6pt, [$l_1$]),
  tag(80pt, base + 6pt, [$l_2$ = `top_l()`]),
  tag(136pt, base + 6pt, [`top_r()` = $r_1$]),
  tag(176pt, base + 6pt, [$r_2$]),
  span(34pt, 86pt, base + 15pt, [`L`]),
  span(130pt, 182pt, base + 15pt, [`R`]),
  place(dx: 0pt, dy: 92pt, box(width: 216pt, align(center)[
    $f$ with `L` = ${l_1, l_2}$ and `R` = ${r_1, r_2}$: the slope
    changes by 1 at each point.
  ])),
)
