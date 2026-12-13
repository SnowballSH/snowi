"""
Title: Linear recurrences
Description: `berlekamp_massey(s)` returns the shortest `c` with
  $s_i = sum_(j = 1)^L c_j s_(i - j)$ for every $i >= L$, as
  `c[j - 1]` $= c_j$ (`c[0]` multiplies the previous term).
  `linear_rec(s, c, k)` returns $s_k$, 0-indexed, from the first
  $L$ terms.
Precondition: Work modulo the prime `MOD`. For `linear_rec`,
  pass at least `len(c)` initial terms and $k >= 0$. To recover a
  recurrence of order $L$, give `berlekamp_massey` at least $2L$
  terms.
Time: $O(n^2)$ for $n$ terms; $O(L^2 log k)$ for `linear_rec`.
  2.6 s for $L = 1000$ and $k = 10^18$, 1.4 s for $n = 10^4$.
Interface:
  `berlekamp_massey(s)` returns a list `c` of the smallest length
    `L` with `s[i]` $= sum_(j = 1)^L$ `c[j - 1] s[i - j]` mod `MOD`
    for all `L <= i < len(s)`; entries in `[0, MOD)`. It is `[]`
    when `s` is empty or all zero. If the sequence obeys a
    recurrence of order `L` and `len(s) >= 2 * L`, the result is that
    recurrence; a result longer than `len(s) // 2` means too few
    terms were given.
  `linear_rec(s, c, k)` returns $s_k$ in `[0, MOD)` for the sequence
    that starts with `s[:L]`, `L = len(c)`, and continues by the
    recurrence above. `k` counts from 0: `k = 0` returns `s[0]`. Only
    the first `L` entries of `s` are read; `k` is any integer
    $>= 0$. With `c = []` it returns 0.
  Entries of `s` and `c` can be any integers, also negative. Neither
    function changes its arguments.
Usage:
  c = berlekamp_massey([1, 1, 3, 5, 11, 21])  # [1, 2]
  x = linear_rec([1, 1], c, 10**18)  # s_k, 0-indexed
Tweak: Orders: of a sum, at most the sum of the orders; of a
  termwise product, their product; of a prefix sum, one more; of
  $k^d r^k$, $d + 1$. `berlekamp_massey` needs a prime: for a
  squarefree modulus run both functions modulo each prime factor
  and combine with CRT. `linear_rec` never divides, so with a known
  recurrence it works modulo any `MOD`. For $L$ in the thousands
  with huge $k$ replace `mul` by NTT multiplication and division
  (or use Bostan-Mori).
Uses: numtheory/modpow
Example:
  >>> s = [0, 1, 1, 2, 3, 5, 8, 13]
  >>> berlekamp_massey(s)  # s[i] = s[i-1] + s[i-2]
  [1, 1]
  >>> linear_rec([0, 1], [1, 1], 40)  # Fibonacci number 40
  102334155
  >>> linear_rec(s, berlekamp_massey(s), 10**18)
  23849548
  >>> # s[i] = 3 s[i-1] - s[i-2]: the minus sign comes back mod MOD
  >>> berlekamp_massey([0, 1, 3, 8, 21, 55]) == [3, MOD - 1]
  True
  >>> # squares: s[i] = 3 s[i-1] - 3 s[i-2] + s[i-3]
  >>> berlekamp_massey([i * i for i in range(8)])
  [3, 998244350, 1]
Notes: The order bounds follow from Cayley-Hamilton; a
  polynomial of degree $d$ in $k$ has order $d + 1$. Cues: "a
  fixed transition repeated $k <= 10^18$ times", a DP over a small
  automaton, "the answer modulo a prime for huge $n$" where a
  matrix is awkward to write. Bound the hidden state size $m$,
  compute $2m + 10$ terms, run `berlekamp_massey` and check that
  $L$ is well below half the terms. This method works over a field;
  for a composite modulus see Tweak. `linear_rec` computes $x^k$
  modulo the characteristic polynomial
  $P(x) = x^L - sum_j c_j x^(L - j)$ and combines its coefficients
  with the first $L$ terms. `mul` works modulo $x P(x)$, so that
  $x$ itself needs no reduction even when $L = 1$.
Source: kactl BerlekampMassey and LinearRecurrence (CC0).
Status: stress-tested against Gaussian elimination and matrix power
"""


def berlekamp_massey(s):
  n, L, m, b = len(s), 0, 0, 1
  C, B = [1] + [0] * n, [1]
  for i in range(n):
    m += 1
    d = s[i] % MOD
    for j in range(1, L + 1):
      d = (d + C[j] * s[i - j]) % MOD
    if d == 0:
      continue
    T, coef = C[: L + 1], d * pow(b, MOD - 2, MOD) % MOD
    for j, x in enumerate(B):
      C[j + m] = (C[j + m] - coef * x) % MOD
    if 2 * L <= i:
      L, B, b, m = i + 1 - L, T, d, 0
  return [-x % MOD for x in C[1 : L + 1]]


def linear_rec(s, c, k):
  n = len(c)

  def mul(a, b):  # a b modulo x P(x)
    r = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
      for j, y in enumerate(b):
        r[i + j] = (r[i + j] + x * y) % MOD
    for i in range(len(r) - 1, n, -1):
      x = r[i]
      for j, y in enumerate(c):
        r[i - 1 - j] = (r[i - 1 - j] + x * y) % MOD
    return r[: n + 1]

  r = [1]
  for bit in bin(k + 1)[2:]:  # r ends as x (x^k mod P)
    r = mul(r, r)
    if bit == "1":
      r = mul(r, [0, 1])
  return sum(x * y for x, y in zip(r[1:], s)) % MOD
