"""
Title: Prime counting
Description: Lucy_Hedgehog's sieve: `pc(v)` is $pi(v)$, the number
  of primes $<= v$, for every $v = floor(n\/i)$ and every
  $v <= sqrt(n)$.
Precondition: $n >= 0$. Other values of `v` give wrong answers.
Time: $O(n^(3\/4) \/ log n)$, memory $O(sqrt(n))$. PyPy: 0.2 s for
  $n = 10^10$, 0.9 s for $10^11$.
Interface:
  `pc = PrimeCount(n)` does all the work, for an int $n >= 0$.
  `pc(v)` returns $pi(v)$, the number of primes $<= v$. Only two kinds
    of `v` are valid: $0 <= v <= r$, and $v = floor(n\/i)$ for an
    integer $1 <= i <= n$ (so `n` itself, `n // 2`, `n // 3`, ...). Any
    other `v` returns the count for a different number, with no error.
  `pc.r` is $floor(sqrt(n))$ and `pc.n` is `n`.
  `pc.lo[v]` is $pi(v)$ for $0 <= v <= r$.
  `pc.hi[i]` is $pi(floor(n\/i))$ for $1 <= i <= r$; `hi[0]` is unused.
Usage:
  pc = PrimeCount(n)
  a, b = pc(n), pc(n // 7)
Tweak: Sum of primes: start from $i(i + 1)\/2 - 1$ and
  $v(v + 1)\/2 - 1$, and subtract $p (S(floor(v\/p)) - S(p - 1))$;
  reduce modulo a prime if allowed, since big ints are slow. Any
  completely multiplicative weight works the same way, e.g. one
  table per power $p^k$.
Example:
  >>> pc = PrimeCount(10**6)
  >>> pc(10**6), pc(10**6 // 3), pc(1000)
  (78498, 28665, 168)
  >>> n, ans = 100, 0  # exactly 4 divisors: p^3 or p q, p < q
  >>> pc = PrimeCount(n)  # pc.r = 10
  >>> pc(40)  # wrong: 40 > r is not n // i. This is pi(50)
  15
  >>> for p in range(2, pc.r + 1):
  ...   if pc(p) > pc(p - 1):  # p is prime
  ...     ans += (p**3 <= n) + pc(n // p) - pc(p)
  >>> ans
  32
Notes: $pi(10^10) = 455052511$, $pi(10^11) = 4118054813$,
  $pi(10^12) = 37607912018$. In the Tweak, `S(v)` is the table
  entry for `v`: after sieving with the primes below
  `p`, it covers the numbers in $[2, v]$ that are prime or
  have no prime factor below `p`, so only $v >= p^2$ change.
  Cues: one query about primes with $n$ up to $10^11$, sums like
  $sum_p f(floor(n\/p))$, numbers with few prime factors (as in
  the example).
  Min_25 and Du's sieves: Number theory facts.
Source: Lucy_Hedgehog's post in the Project Euler problem 10
  forum; min_25's blog.
Status: stress-tested against a sieve
"""

from math import isqrt


class PrimeCount:
  def __init__(self, n):
    r = isqrt(n)
    # lo[v] = pi(v), hi[i] = pi(n // i)
    lo = [max(i - 1, 0) for i in range(r + 1)]
    hi = [0] + [n // i - 1 for i in range(1, r + 1)]
    for p in range(2, r + 1):
      if lo[p] == lo[p - 1]:  # p is not prime
        continue
      cnt, q = lo[p - 1], p * p
      m = min(r, n // q)
      k = min(m, r // p)
      for i in range(1, k + 1):
        hi[i] -= hi[i * p] - cnt
      for i in range(k + 1, m + 1):
        hi[i] -= lo[n // (i * p)] - cnt
      for v in range(r, q - 1, -1):
        lo[v] -= lo[v // p] - cnt
    self.n, self.r, self.lo, self.hi = n, r, lo, hi

  def __call__(self, v):
    return self.lo[v] if v <= self.r else self.hi[self.n // v]
