#import "/typst/fig.typ": *
#let c = 13pt
#let (ox, oy) = (70pt, 16pt)
#canvas(
  216pt,
  88pt,
  region(ox + 2 * c, oy + 1 * c, 3 * c, 2 * c, radius: 0pt),
  ..range(5).map(i => edge((ox, oy + i * c), (ox + 6 * c, oy + i * c))),
  ..range(7).map(j => edge((ox + j * c, oy), (ox + j * c, oy + 4 * c))),
  ..range(4).map(i => tag(ox - 6pt, oy + i * c + c / 2, str(i), fill: soft)),
  ..range(6).map(j => tag(ox + j * c + c / 2, oy - 5pt, str(j), fill: soft)),
  tag(ox - 22pt, oy + 2 * c, [`x`]),
  arrow((ox - 16pt, oy + 4pt), (ox - 16pt, oy + 4 * c - 4pt)),
  tag(ox + 6 * c + 22pt, oy - 5pt, [`y`]),
  arrow((ox + 6 * c + 4pt, oy - 5pt), (ox + 6 * c + 17pt, oy - 5pt)),
  place(dx: 0pt, dy: 74pt, box(width: 216pt, align(center)[
    `rect(1, 2, 3, 5)`: rows `x` = 1, 2 and columns `y` = 2, 3, 4.
  ])),
)
