#import "/typst/fig.typ": *
#let w = 22pt
#canvas(
  210pt,
  60pt,
  tag(32pt, 9pt, [variable]),
  tag(32pt, 23pt, [literal "true"]),
  tag(32pt, 37pt, [literal "false"]),
  cells(68pt, 4pt, ([0], [1], [2], [`x`]), w: w, index: false),
  cells(68pt, 18pt, ([`0`], [`1`], [`2`], [`x`]), w: w, index: false),
  cells(68pt, 32pt, ([`-1`], [`-2`], [`-3`], [`~x`]), w: w, index: false),
  tag(182pt, 37pt, [$= -x - 1$], fill: soft),
  tag(105pt, 53pt, [`add_clause(~0, 2)` encodes $x_0 => x_2$. Use `~0 = -1`, not `-0`.], width: 210pt),
)
