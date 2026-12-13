#import "/typst/fig.typ": *
#let no = text(fill: soft)[no]
#canvas(
  214pt,
  112pt,
  tag(150pt, 4pt, [`ternary(0, 6, f)` returns the first "yes"], width: 200pt),
  tag(36pt, 23pt, [`f(x)`], width: 70pt),
  cells(78pt, 18pt, ([9], [6], [4], [3], [3], [5], [8]), w: 18pt, marks: ("3": tint)),
  tag(36pt, 35pt, [`f(x) <= f(x + 1)`], width: 76pt),
  cells(78pt, 30pt, (no, no, no, [yes], [yes], [yes], []), w: 18pt, index: false, marks: ("3": tint)),
  tag(141pt, 46pt, [returns 3], width: 60pt),
  tag(195pt, 46pt, [`hi`: not tested], fill: soft, width: 60pt),
  tag(107pt, 64pt, [A flat stretch before the minimum: "yes" too early, wrong answer], fill: soft, width: 214pt),
  tag(36pt, 83pt, [`f(x)`], width: 70pt),
  cells(78pt, 78pt, ([9], [7], [6], [6], [6], [3], [5]), w: 18pt, marks: ("2": tint)),
  tag(36pt, 95pt, [`f(x) <= f(x + 1)`], width: 76pt),
  cells(78pt, 90pt, (no, no, [yes], [yes], no, [yes], []), w: 18pt, index: false, marks: ("2": tint)),
  tag(123pt, 106pt, [returns 2], width: 60pt),
  tag(177pt, 106pt, [minimum], fill: soft, width: 60pt),
)
