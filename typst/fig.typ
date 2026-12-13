// Small drawing helpers for figures (content/**/<item>.fig.typ and
// notes). Coordinates are points, x to the right and y downward,
// from the top-left corner of the canvas. Draw edges before nodes:
// later items cover earlier ones.

#let ink = luma(28)
#let soft = luma(82)
#let tint = luma(214)
#let fig-size = 6.8pt
// Figures are drawn at full size and printed slightly smaller.
#let fig-scale = 88%

/// A centered drawing area. `items` are the helpers below.
#let canvas(width, height, ..items) = align(center, scale(fig-scale, reflow: true, box(
  width: width,
  height: height,
  {
    set text(size: fig-size, fill: ink, hyphenate: false)
    set par(justify: false)
    show raw: set text(size: fig-size)
    for item in items.pos() { item }
  },
)))

/// Text centered on (x, y).
#let tag(x, y, body, fill: ink, width: 100pt) = place(
  dx: x - width / 2,
  dy: y - 10pt,
  box(width: width, height: 20pt, align(center + horizon, text(fill: fill, body))),
)

/// A round vertex centered on (x, y).
#let node(x, y, body, r: 5.5pt, fill: white, stroke: 0.5pt + ink) = {
  place(dx: x - r, dy: y - r, circle(radius: r, fill: fill, stroke: stroke))
  tag(x, y, body)
}

/// A square vertex centered on (x, y), for nodes of a second kind.
#let square-node(x, y, body, r: 5.5pt, fill: white, stroke: 0.5pt + ink) = {
  place(dx: x - r, dy: y - r, rect(width: 2 * r, height: 2 * r, fill: fill, stroke: stroke))
  tag(x, y, body)
}

/// A straight edge between two points.
#let edge(a, b, stroke: 0.5pt + ink) = place(line(start: a, end: b, stroke: stroke))

/// An edge with an arrowhead at `b`. `gap` stops short of a node there.
#let arrow(a, b, gap: 0pt, paint: ink, thickness: 0.5pt) = {
  let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  let len = calc.sqrt(dx.pt() * dx.pt() + dy.pt() * dy.pt())
  let (ux, uy) = (dx.pt() / len, dy.pt() / len)
  let tip = (b.at(0) - gap * ux, b.at(1) - gap * uy)
  let back = (tip.at(0) - 4pt * ux, tip.at(1) - 4pt * uy)
  place(line(start: a, end: back, stroke: thickness + paint))
  place(polygon(
    fill: paint,
    tip,
    (back.at(0) - 1.6pt * uy, back.at(1) + 1.6pt * ux),
    (back.at(0) + 1.6pt * uy, back.at(1) - 1.6pt * ux),
  ))
}

/// A closed outline around a group of vertices (a subtree, a block).
#let region(x, y, width, height, fill: tint, stroke: none, radius: 4pt) = place(
  dx: x,
  dy: y,
  rect(width: width, height: height, fill: fill, stroke: stroke, radius: radius),
)

/// A row of array cells with its left edge at x and top at y. `marks`
/// maps a cell index (as a string) to a fill. With `index`, each cell's
/// position is printed above it, starting from `first`.
#let cells(x, y, values, w: 13pt, h: 10pt, marks: (:), index: true, first: 0) = {
  for (i, value) in values.enumerate() {
    let fill = marks.at(str(i), default: white)
    place(dx: x + i * w, dy: y, rect(width: w, height: h, fill: fill, stroke: 0.5pt + ink))
    tag(x + i * w + w / 2, y + h / 2, value)
    if index { tag(x + i * w + w / 2, y - 5pt, text(size: 0.95em, str(first + i)), fill: soft) }
  }
}

/// A horizontal bracket from x1 to x2 at height y with a label below
/// it: marks a range of cells.
#let span(x1, x2, y, body, paint: ink) = {
  place(line(start: (x1, y), end: (x2, y), stroke: 0.6pt + paint))
  place(line(start: (x1, y - 2.5pt), end: (x1, y + 0.3pt), stroke: 0.6pt + paint))
  place(line(start: (x2, y - 2.5pt), end: (x2, y + 0.3pt), stroke: 0.6pt + paint))
  tag((x1 + x2) / 2, y + 5.5pt, body, fill: paint)
}
