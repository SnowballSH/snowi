#import "/typst/fig.typ": *
#let y = 16pt
#let xs = (30pt, 70pt, 110pt, 160pt)
#canvas(
  216pt,
  62pt,
  region(96pt, 3pt, 78pt, 36pt),
  arrow((xs.at(0), y), (xs.at(1), y), gap: 7pt),
  arrow((xs.at(1), y), (xs.at(2), y), gap: 7pt),
  arrow((xs.at(2) + 5pt, y - 4pt), (xs.at(3) - 5pt, y - 4pt), gap: 2pt),
  arrow((xs.at(3) - 5pt, y + 4pt), (xs.at(2) + 5pt, y + 4pt), gap: 2pt),
  node(xs.at(0), y, [1], r: 6.5pt),
  node(xs.at(1), y, [2], r: 6.5pt),
  node(xs.at(2), y, [4], r: 6.5pt),
  node(xs.at(3), y, [8], r: 6.5pt),
  tag(xs.at(0), y + 13pt, [`x` = 0], fill: soft),
  tag(xs.at(1), y + 13pt, [1], fill: soft),
  tag(xs.at(2), y + 13pt, [2, 4, 6, ..], fill: soft),
  tag(xs.at(3), y + 13pt, [3, 5, 7, ..], fill: soft),
  tag(194pt, y, [cycle], fill: soft, width: 30pt),
  tag(50pt, y - 11pt, [tail], fill: soft),
  tag(108pt, 47pt, [$2^x mod 12$: each arrow multiplies by `a` = 2. `discrete_log(2, 8, 12)` = 3,], width: 216pt),
  tag(108pt, 56pt, [the first visit. 1 and 2 are never seen again; 3 is never reached: −1.], width: 216pt),
)
