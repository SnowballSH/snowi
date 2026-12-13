"""
Title: Gaussian elimination (real)
Description: Gaussian elimination with partial pivoting for
  real matrices. `solve_real` classifies the system and returns
  the status and a solution, or `(0, None)` if inconsistent.
Precondition: `a` is `n x m` and `b` has length `n`. `det_real`
  needs a square matrix. A pivot of magnitude at most `eps` counts
  as zero.
Time: $O(n m min(n, m))$; in PyPy $n = m = 300$ takes about 0.25 s,
  $n = m = 500$ about 1 s.
Interface:
  `gauss_real(a, m, eps=1e-9)` reduces `a`, a list of `n` rows
    (lists of floats) with at least `m` entries each, to reduced row
    echelon form in place, with pivots only in the first `m` columns;
    later columns are carried along. Returns `(piv, d)`: `piv` lists
    the pivot columns in increasing order, `len(piv)` is the rank,
    and row `i` has its leading 1 in column `piv[i]`. A column gets no
    pivot when all its candidates are at most `eps` in absolute value;
    such entries stay in `a` as tiny nonzero values. `d` is 0 if the
    rank is below `n`; for a square `a` with `m = n` it is $det a$.
  `det_real(a, eps=1e-9)` returns $det a$ for a square `a`: 0 when
    some pivot is at most `eps`, and 1 for `[]`. `a` is not changed.
  `solve_real(a, b, m, eps=1e-9)` solves the `n = len(a)` equations
    `a * x = b` in `m` unknowns and returns `(k, x)`. `k` is 0 if
    there is no solution (then `x` is `None`), 1 if there is exactly
    one, and 2 if there are infinitely many. For 1 and 2, `x` is a
    solution as a list of `m` values, with every free (non-pivot)
    unknown set to 0. `a` and `b` are not changed.
Usage:
  k, x = solve_real(a, b, m)  # k: 0 none, 1 unique, 2 many
  d = det_real(a)
  piv = gauss_real(a, m)[0]  # last: in place, a becomes its RREF
Tweak: Exact answers on small inputs: pass `Fraction` entries and
  `eps=0` to any of the three functions (free variables come back
  as `0.0`). For badly scaled equations, divide each nonzero row
  and its right-hand side by the largest absolute coefficient
  in that row.
Example:
  >>> solve_real([[2.0, 1.0], [1.0, 3.0]], [4.0, 7.0], 2)
  (1, [1.0, 2.0])
  >>> solve_real([[1.0, 1.0], [2.0, 2.0]], [1.0, 2.0], 2)
  (2, [1.0, 0.0])
  >>> solve_real([[1.0, 1.0], [2.0, 2.0]], [1.0, 3.0], 2)
  (0, None)
  >>> det_real([[1.0, 2.0], [3.0, 4.0]])
  -2.0
  >>> a = [[0.0, 2.0, 4.0], [1.0, 1.0, 1.0]]
  >>> gauss_real(a, 2)[0], a  # column 2 is carried along
  ([0, 1], [[1.0, 0.0, -1.0], [0.0, 1.0, 2.0]])
  >>> # Random walk on 0..3, reflecting at 0: expected steps to
  >>> # reach 3. E_3 = 0, else E_v = 1 + average of E_w over the
  >>> # neighbours w. The system has cycles, so no plain DP.
  >>> n = 4
  >>> a = [[float(i == j) for j in range(n)] for i in range(n)]
  >>> b = [1.0] * (n - 1) + [0.0]
  >>> for v in range(n - 1):
  ...   nb = [1] if v == 0 else [v - 1, v + 1]
  ...   for w in nb:
  ...     a[v][w] -= 1 / len(nb)
  >>> [round(e, 9) for e in solve_real(a, b, n)[1]]
  [9.0, 8.0, 5.0, 0.0]
Notes: The answer type decides the method: a probability or
  expectation as a real number needs this, "mod p" answers need
  the mod p version (exact). `eps` near $10^(-9)$ suits entries
  around 1 and $n <= 500$; entries near $10^6$ need a larger one
  or rescaling. Partial pivoting keeps errors small for
  well-conditioned systems, but a nearly singular system can
  still flip between "unique" and "many": if the model says the
  solution is unique, trust that. Cues: Markov chains with cycles
  (expected time, hitting probabilities), electrical networks
  (potentials from Kirchhoff's laws), fitting a polynomial through
  points.
Source: Standard; kactl SolveLinear (CC0).
Status: stress-tested against exact rational elimination
"""


def gauss_real(a, m, eps=1e-9):
  n, r, det, piv = len(a), 0, 1, []
  for c in range(m):
    if r == n:
      break
    p = r
    for i in range(r + 1, n):
      if abs(a[i][c]) > abs(a[p][c]):
        p = i
    if abs(a[p][c]) <= eps:
      continue
    if p != r:
      a[p], a[r] = a[r], a[p]
      det = -det
    row, w = a[r], len(a[r])
    det *= row[c]
    inv = 1 / row[c]
    for j in range(c, w):
      row[j] *= inv
    for i in range(n):
      ai = a[i]
      f = ai[c]
      if f and i != r:
        for j in range(c, w):
          ai[j] -= f * row[j]
    piv.append(c)
    r += 1
  return piv, (det if r == n else 0)


def det_real(a, eps=1e-9):
  return gauss_real([row[:] for row in a], len(a), eps)[1]


def solve_real(a, b, m, eps=1e-9):
  rows = [row + [v] for row, v in zip(a, b)]
  piv = gauss_real(rows, m, eps)[0]
  r = len(piv)
  if any(abs(row[m]) > eps for row in rows[r:]):
    return 0, None
  x = [0.0] * m
  for i, c in enumerate(piv):
    x[c] = rows[i][m]
  return (2 if r < m else 1), x
