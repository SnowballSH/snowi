#import "/typst/fig.typ": *
#import "/typst/notes.typ": cpp, py
#let w = 14pt
#let x0 = 30pt
#let primes = (2, 3, 5, 7, 11)
#let marks = primes.map(p => (str(p), tint)).to-dict()
#let row(y, name, values, index: false) = {
  tag(x0 - 15pt, y + 5pt, name, width: 30pt)
  cells(x0, y, values.map(v => str(v).replace("-", "−")), w: w, marks: marks, index: index)
}
#canvas(
  216pt,
  68pt,
  tag(x0 - 15pt, 3pt, [`i`], fill: soft, width: 30pt),
  row(8pt, [`spf[i]`], (0, 0, 2, 3, 2, 5, 2, 7, 2, 3, 2, 11, 2), index: true),
  row(20pt, [`phi[i]`], (0, 1, 1, 2, 2, 4, 2, 6, 4, 6, 4, 10, 4)),
  row(32pt, [`mu[i]`], (0, 1, -1, -1, 0, -1, 1, -1, 0, 0, 1, -1, 0)),
  tag(108pt, 50pt, [#cpp[`Sieve s(12)`]#py[`s = Sieve(12)`]: shaded columns are the primes, where `spf[i] == i`.], width: 216pt),
  tag(108pt, 60pt, [#cpp[`s.primes` = {2, 3, 5, 7, 11}; `s.factorize(12)` = {2, 2, 3}.]#py[`s.primes` = `[2, 3, 5, 7, 11]`; `s.factorize(12)` = `[2, 2, 3]`.]], width: 216pt),
)
