#import "/typst/fig.typ": *
#let dot(x, y) = node(x, y, [], r: 2.2pt)
#let lab(x, y, body) = node(x, y, text(size: 0.85em, body), r: 4.2pt)
#canvas(
  226pt,
  62pt,
  // PATH
  edge((6pt, 22pt), (46pt, 22pt)),
  dot(6pt, 22pt), dot(16pt, 22pt), dot(26pt, 22pt), dot(36pt, 22pt), dot(46pt, 22pt),
  tag(26pt, 50pt, [`PATH`]),
  // STAR
  edge((80pt, 22pt), (80pt, 9pt)),
  edge((80pt, 22pt), (92.4pt, 18pt)),
  edge((80pt, 22pt), (87.6pt, 32.5pt)),
  edge((80pt, 22pt), (72.4pt, 32.5pt)),
  edge((80pt, 22pt), (67.6pt, 18pt)),
  dot(80pt, 22pt), dot(80pt, 9pt), dot(92.4pt, 18pt), dot(87.6pt, 32.5pt), dot(72.4pt, 32.5pt), dot(67.6pt, 18pt),
  tag(80pt, 50pt, [`STAR`]),
  // CATERPILLAR
  edge((112pt, 22pt), (154pt, 22pt), stroke: 1.1pt + ink),
  edge((112pt, 22pt), (112pt, 9pt)),
  edge((126pt, 22pt), (121pt, 9pt)),
  edge((126pt, 22pt), (131pt, 9pt)),
  edge((126pt, 22pt), (126pt, 35pt)),
  edge((154pt, 22pt), (154pt, 35pt)),
  dot(112pt, 22pt), dot(126pt, 22pt), dot(140pt, 22pt), dot(154pt, 22pt),
  dot(112pt, 9pt), dot(121pt, 9pt), dot(131pt, 9pt), dot(126pt, 35pt), dot(154pt, 35pt),
  tag(133pt, 50pt, [`CATERPILLAR`]),
  tag(127pt, 58pt, [a path with leaves on it], fill: soft),
  // PARENT
  edge((198pt, 7pt), (184pt, 21pt)),
  edge((198pt, 7pt), (198pt, 21pt)),
  edge((198pt, 7pt), (212pt, 21pt)),
  edge((184pt, 21pt), (177pt, 36pt)),
  edge((184pt, 21pt), (190pt, 36pt)),
  edge((198pt, 21pt), (203pt, 36pt)),
  lab(198pt, 7pt, [0]), lab(184pt, 21pt, [1]), lab(198pt, 21pt, [2]), lab(212pt, 21pt, [4]),
  lab(177pt, 36pt, [3]), lab(190pt, 36pt, [6]), lab(203pt, 36pt, [5]),
  tag(196pt, 50pt, [`PARENT`]),
  tag(198pt, 58pt, [`i` below a `j < i`], fill: soft, width: 60pt),
)
