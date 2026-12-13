#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let w = 30pt
#let x = 50pt
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 220pt, align(center, body)))
#let up(i, body) = {
  let cx = x + i * w + w / 2
  arrow((cx, 30pt), (cx, 19.5pt))
  tag(cx, 35pt, body)
}
#canvas(
  220pt,
  60pt,
  cells(
    x,
    8pt,
    ([$s_(i - 3)$], [$s_(i - 2)$], [$s_(i - 1)$], [$s_i$]),
    w: w,
    index: false,
    marks: ("3": tint),
  ),
  tag(x - 10pt, 13pt, [$dots$]),
  up(0, [`c[2]`]),
  up(1, [`c[1]`]),
  up(2, [`c[0]`]),
  note(44pt, [$s_i =$ `c[0]` $s_(i - 1) +$ `c[1]` $s_(i - 2) +$ `c[2]` $s_(i - 3)$: `c[0]` goes with the newest term.]),
  note(53pt, [Fibonacci is #cpp[`c = {1, 1}`]#py[`c = [1, 1]`]; $s_i = 3 s_(i - 1) - s_(i - 2)$ is #cpp[`c = {3, MOD - 1}`]#py[`c = [3, MOD - 1]`].]),
)
