#import "/typst/fig.typ": *
#let ox = 26pt
#let oy = 84pt
#let u = 13pt
#let dot(x, y, fill: ink) = place(
  dx: ox + x * u - 2.2pt,
  dy: oy - y * u - 2.2pt,
  circle(radius: 2.2pt, fill: fill, stroke: 0.5pt + ink),
)
#let at(x, y, body, ..args) = tag(ox + x * u, oy - y * u, body, ..args)
#canvas(
  226pt,
  96pt,
  region(ox, oy - 4 * u, 5 * u, 4 * u, radius: 0pt),
  arrow((ox, oy), (ox + 8.2 * u, oy)),
  arrow((ox, oy), (ox, oy - 5.9 * u)),
  at(8.6, 0, [`b`]),
  at(0, 6.2, [`c`]),
  edge((ox + 5 * u, oy), (ox + 5 * u, oy - 5.8 * u), stroke: (thickness: 0.4pt, paint: soft, dash: "dashed")),
  edge((ox, oy - 4 * u), (ox + 8 * u, oy - 4 * u), stroke: (thickness: 0.4pt, paint: soft, dash: "dashed")),
  dot(1, 3),
  dot(2, 5.1),
  dot(3.4, 1.2),
  dot(6.6, 2.2),
  dot(4.2, 2.6),
  dot(2.2, 2, fill: white),
  dot(7, 5, fill: white),
  dot(5, 4, fill: white),
  at(5.6, 4.5, [`i`]),
  at(5, -0.5, text(size: 0.85em, [`b[i]`]), fill: soft),
  at(-0.9, 4, text(size: 0.85em, [`c[i]`]), fill: soft),
  place(dx: 142pt, dy: 6pt, box(width: 84pt, {
    set par(leading: 0.45em)
    [Points sorted by `a`: #box(circle(radius: 2.2pt, fill: ink)) is in the left half `[l, m)`,
      #box(circle(radius: 2.2pt, stroke: 0.5pt + ink)) in the right half `[m, r)`. Sweeping `b`
      upwards, each left point is added to the Fenwick tree at its `c`; right point
      `i` then asks for the prefix up to `c[i]`: the 3 left points in the shaded box.]
  })),
)
