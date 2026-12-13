#import "/typst/fig.typ": *
#let w = 34pt
#let x0 = 44pt
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 226pt, align(center, body)))
#canvas(
  226pt,
  74pt,
  cells(x0, 8pt, range(5).map(t => raw("apply(" + str(t) + ")")), w: w, index: false),
  for t in range(6) {
    let x = x0 + t * w
    edge((x, 18pt), (x, 25pt))
    tag(x, 30pt, raw("t = " + str(t)))
    tag(x, 40pt, if t < 3 { [false] } else { [*true*] }, fill: if t < 3 { soft } else { ink })
  },
  tag(13pt, 40pt, [`pred(i)`], width: 30pt),
  arrow((x0 + 3 * w, 56pt), (x0 + 3 * w, 46pt)),
  tag(x0 + 3 * w + 28pt, 53pt, [`res[i] = 3`]),
  note(65pt, [$T = 5$: `pred(i)` at `t` sees the updates `0..t-1`; never true gives 6.]),
)
