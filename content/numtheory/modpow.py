"""
Title: Modular arithmetic
Description: `MOD` and the Fermat inverse that other snippets use;
  `pow(a, -1, m)` inverts modulo any `m` coprime to `a`.
Precondition: `MOD` prime for the Fermat inverse `modinv`.
Time: $O(log e)$.
Interface:
  `MOD` is the global modulus, 998244353 unless you change it.
  `modinv(a)` returns `pow(a, MOD - 2, MOD)`. When `MOD` is prime and
    does not divide `a` (any sign), that is the `x` in `[1, MOD)` with
    $a x equiv 1$. For a multiple of `MOD` it returns 0, with no error.
  `pow(b, e, m)` is built in: $b^e mod m$ in `[0, m)` for $e >= 0$ and
    any sign of `b`.
  `pow(a, -1, m)` is the inverse of `a` in `[0, m)` for any $m >= 1$,
    prime or not. It raises `ValueError` when $gcd(a, m) != 1$.
Usage:
  x = pow(3, 10**12, MOD); y = modinv(x)
Example:
  >>> modinv(2) * 2 % MOD, modinv(-2) * -2 % MOD
  (1, 1)
  >>> pow(5, -1, 7), pow(-2, 3, 7)  # 5 * 3 = 15 = 1; -8 mod 7
  (3, 6)
  >>> modinv(0)  # no inverse, but no error either
  0
Status: stress-tested against repeated multiplication
"""

MOD = 998244353


def modinv(a):
  return pow(a, MOD - 2, MOD)
