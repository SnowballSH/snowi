#import "/typst/fig.typ": *
#let lane(x, y1, y2) = edge((x, y1), (x, y2), stroke: (paint: soft, thickness: 0.5pt, dash: "dotted"))
#let send(y, body) = {
  arrow((104pt, y), (204pt, y))
  tag(154pt, y - 4.5pt, body)
}
#let recv(y, body) = {
  arrow((204pt, y), (104pt, y), paint: soft)
  tag(154pt, y - 4.5pt, body, fill: soft)
}
#canvas(
  220pt,
  96pt,
  tag(104pt, 5pt, [your program]),
  tag(204pt, 5pt, [judge, $x = 2$], width: 60pt),
  lane(104pt, 11pt, 94pt),
  lane(204pt, 11pt, 94pt),
  recv(24pt, [`4`]),
  tag(48pt, 24pt, [`n = reply()`], width: 96pt),
  send(40pt, [`? 2`]),
  recv(50pt, [`1`]),
  tag(48pt, 45pt, [`ask(2)` returns 1], width: 96pt),
  send(66pt, [`? 1`]),
  recv(76pt, [`0`]),
  tag(48pt, 71pt, [`ask(1)` returns 0], width: 96pt),
  send(90pt, [`! 2`]),
  tag(48pt, 90pt, [`answer(2)`], width: 96pt),
)
