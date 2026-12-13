#import "/typst/fig.typ": *
#let w = 15pt
#let h = 10pt
#let grid(x, y, rows, w: w, marks: (:)) = {
  for (i, row) in rows.enumerate() {
    cells(x, y + i * h, row, w: w, h: h, marks: if i == 0 { marks } else { (:) }, index: false)
  }
}
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 220pt, align(center, body)))
#canvas(
  220pt,
  62pt,
  grid(
    18pt,
    6pt,
    (($c_1$, $c_2$, $c_3$), ([1], [0], [0]), ([0], [1], [0])),
    marks: ("0": tint, "1": tint, "2": tint),
  ),
  tag(70pt, 21pt, $times$),
  grid(78pt, 6pt, (($f_(n-1)$,), ($f_(n-2)$,), ($f_(n-3)$,)), w: 26pt),
  tag(112pt, 21pt, $=$),
  grid(120pt, 6pt, (($f_n$,), ($f_(n-1)$,), ($f_(n-2)$,)), w: 26pt),
  note(42pt, [Companion matrix of $f_n = c_1 f_(n-1) + c_2 f_(n-2) + c_3 f_(n-3)$: the]),
  note(51pt, [state is a column, so $M^k$ times $(f_2, f_1, f_0)$ starts with $f_(k+2)$.]),
)
