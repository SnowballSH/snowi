#import "/typst/fig.typ": *
#let w = 22pt
#canvas(
  210pt,
  46pt,
  tag(32pt, 9pt, [variable]),
  tag(32pt, 23pt, [literal "true"]),
  tag(32pt, 37pt, [literal "false"]),
  cells(68pt, 4pt, ([0], [1], [2], [`x`]), w: w, index: false),
  cells(68pt, 18pt, ([`0`], [`1`], [`2`], [`x`]), w: w, index: false),
  cells(68pt, 32pt, ([`-1`], [`-2`], [`-3`], [`~x`]), w: w, index: false),
  tag(182pt, 37pt, [$= -x - 1$], fill: soft),
)
