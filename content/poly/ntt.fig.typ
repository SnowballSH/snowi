#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let w = 22pt
#let note(y, body) = place(dx: 0pt, dy: y, box(width: 220pt, align(center, body)))
#let idx(name, ..ids) = ids.pos().map(i => raw(name + "[" + str(i) + "]"))
#canvas(
  220pt,
  80pt,
  tag(40pt, 9pt, [`b`]),
  cells(55pt, 4pt, idx("b", 0, 1, 2, 3, 4), w: w, index: false),
  tag(34pt, 21pt, [`a`, `d = 1`]),
  cells(55pt + w, 16pt, idx("a", 0, 1, 2), w: w, index: false, marks: ("0": tint, "1": tint, "2": tint)),
  tag(18pt, 45pt, [`d` =]),
  cells(33pt, 40pt, ([$-2$], [$-1$], [0], [1], [2], [3], [4]), w: w, marks: ("2": tint, "3": tint, "4": tint)),
  note(55pt, [Correlation $r_d = sum_i a_i b_(i + d)$: slide `a` along `b` by `d`.]),
  note(64pt, [#cpp[`c = conv(reverse of a, b)`]#py[`c = conv(a[::-1], b)`] holds $r_d$ at
    index #cpp[`sz(a) - 1 + d`]#py[`len(a) - 1 + d`]:]),
  note(73pt, [the cells of `c` above show `d`; shaded: `a` lies inside `b`.]),
)
#py[#canvas(
  220pt,
  36pt,
  cells(
    32pt,
    8pt,
    ([$w^0$], [$w^4$], [$w^2$], [$w^6$], [$w^1$], [$w^5$], [$w^3$], [$w^7$]),
    w: 20pt,
  ),
  note(22pt, [After `ntt(a)` with `n = 8`, `a[i]` is the value at this power of $w$:]),
  note(31pt, [Reverse the bits: $3 = 011_2 -> 110_2 = 6$, so `a[3]` holds $f(w^6)$.]),
)]
