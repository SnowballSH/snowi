#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let w = 56pt
#let x0 = 40pt
#let slot(i, body, fill: white) = {
  place(dx: x0 + i * w, dy: 14pt, rect(width: w, height: 11pt, fill: fill, stroke: 0.5pt + ink))
  tag(x0 + i * w + w / 2, 19.5pt, body)
}
#let times(..values) = values.pos().enumerate().map(((i, t)) => tag(x0 + i * w, 31pt, str(t), fill: soft)).join()
#canvas(
  216pt,
  56pt,
  slot(0, [`join(0, 1)`]),
  slot(1, [`join(2, 3)`], fill: tint),
  slot(2, [`join(1, 3)`], fill: tint),
  tag(16pt, 31pt, [`time()`], fill: soft),
  cpp(times(0, 2, 4, 6)),
  py(times(0, 1, 2, 3)),
  edge((x0 + 3 * w, 14pt), (x0 + 3 * w, 6pt)),
  edge((x0 + 3 * w, 6pt), (x0 + w, 6pt)),
  arrow((x0 + w, 6pt), (x0 + w, 14pt)),
  tag(x0 + 2 * w, 2pt, [#cpp[`rollback(2)`]#py[`rollback(1)`]]),
  place(dx: 0pt, dy: 42pt, box(width: 216pt, align(center)[
    The shaded joins are undone; the sets are `{0, 1}`, `{2}`, `{3}` again.
  ])),
)
