#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let w = 16pt
#let x0 = 36pt
#let label(y, body, fill: ink) = tag(x0 - 18pt, y, body, fill: fill, width: 36pt)
#canvas(
  216pt,
  92pt,
  label(3pt, [`v`], fill: soft),
  label(13pt, [`lo[v]`]),
  cells(x0, 8pt, (0, 0, 1, 2, 2, 3, 3, 4, 4, 4, 4).map(str), w: w),
  label(34pt, [`i`], fill: soft),
  label(44pt, [#cpp[`n / i`]#py[`n // i`]], fill: soft),
  label(55pt, [`hi[i]`]),
  cells(x0 + w, 39pt, (100, 50, 33, 25, 20, 16, 14, 12, 11, 10).map(str), w: w, first: 1, marks: range(10).map(i => (str(i), tint)).to-dict()),
  cells(x0 + w, 50pt, (25, 15, 11, 9, 8, 6, 6, 5, 5, 4).map(str), w: w, index: false),
  tag(108pt, 73pt, [#cpp[`PrimeCount pc(100)`]#py[`pc = PrimeCount(100)`], `r` = 10. `pc(v)` is `lo[v]` for `v <= r`, else #cpp[`hi[n / v]`]#py[`hi[n // v]`]:], width: 216pt),
  tag(108pt, 83pt, [right only for `v` in the top row or a shaded cell.], width: 216pt),
)
