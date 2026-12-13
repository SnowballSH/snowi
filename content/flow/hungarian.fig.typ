#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#canvas(
  220pt,
  40pt,
  tag(28pt, 17pt, [row 0], fill: soft),
  tag(28pt, 27pt, [row 1], fill: soft),
  cells(44pt, 12pt, ([7], [3], [9], [1]), marks: ("3": tint)),
  cells(44pt, 22pt, ([8], [2], [6], [5]), marks: ("1": tint), index: false),
  tag(70pt, 37pt, [columns `0..m-1` above], fill: soft),
  tag(160pt, 14pt, [#cpp[`match = {3, 1}`]#py[`match = [3, 1]`]]),
  tag(160pt, 26pt, [`cost` $= 1 + 2 = 3$]),
)
