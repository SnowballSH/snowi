/**
 * Title: Floor sum
 * Description: `floor_sum(n, m, a, b)` is
 *   $sum_(i=0)^(n-1) floor((a i + b) / m)$, for any signs of `a` and
 *   `b`, by a Euclid-like reduction.
 * Precondition: $0 <= n < 2^32$, $1 <= m < 2^32$. The answer must
 *   fit in `ll`; intermediate values wrap modulo $2^64$ harmlessly.
 * Time: $O(log m)$, about 0.3 µs per call.
 * Interface:
 *   `ll floor_sum(ll n, ll m, ll a, ll b)` returns
 *     $sum_(i=0)^(n-1) floor((a i + b) / m)$: `i` runs over `[0, n)`, and
 *     `floor` rounds down, towards $-infinity$, unlike `/` in C++.
 *     $0 <= n < 2^32$ and $1 <= m < 2^32$; `a` and `b` may be any `ll`
 *     of either sign. `n = 0` gives 0. The result is exact whenever the
 *     true sum fits in `ll`.
 * Usage:
 *   ll s = floor_sum(n, m, a, b);
 * Tweak: For $i in [l, r)$, compute `b2 = (__int128)a * l + b`.
 *   If it fits in `ll`, call `floor_sum(r - l, m, a, b2)`. For
 *   an answer modulo a prime, reduce the products in the loop
 *   modulo that prime.
 * Example:
 *   floor_sum(4, 3, 2, 1); // 4 = 0 + 1 + 1 + 2 (figure)
 *   floor_sum(5, 4, -3, 2); // -7 = 0 - 1 - 1 - 2 - 3
 *   ll F = floor_sum(n, m, a, b);
 *   // a, b >= 0: F = #points 0 <= x < n, 0 < y <= (a x + b) / m
 *   // sum of (a i + b) mod m over i in [0, n):
 *   __int128 rem = (__int128)a * n * (n - 1) / 2
 *                + (__int128)b * n - (__int128)m * F;
 *   // Count i in [0, n) with (a i + b) mod m < c, 0 <= c <= m.
 *   ll A = (a % m + m) % m, B = (b % m + m) % m;
 *   ll cnt = floor_sum(n, m, A, B) - floor_sum(n, m, A, B - c);
 *   // n = 10, m = 7, a = 3, b = 5, c = 2: F = 22, rem = 31, cnt = 3
 * Notes: For $a, b >= 0$ it counts the lattice points under the line
 *   $y = (a x + b) / m$ (figure).
 *   Typical cues: a sum of `floor` or of `mod` over an arithmetic
 *   progression, counting `i` with $(a i + b) mod m < c$ (indicator
 *   $[x mod m < c] = floor(x / m) - floor((x - c) / m)$), or comparing
 *   residues of two progressions, as in "Planting Trees" (UCup
 *   S4-X2 A). Each step swaps the roles of `a` and `m` like Euclid.
 * Source: AtCoder Library floor_sum (CC0).
 * Status: stress-tested against direct summation
 */
#pragma once

ll floor_sum(ll n, ll m, ll a, ll b) {
  typedef unsigned long long ull;
  ull N = n, M = m, A = (a % m + m) % m, B = (b % m + m) % m;
  ull res = (a / m - (a % m < 0)) * (N * (N - 1) / 2) +
            (b / m - (b % m < 0)) * N;
  for (ull y; (y = A * N + B) >= M;) {
    N = y / M, B = y % M, swap(A, M);
    res += N * (N - 1) / 2 * (A / M) + N * (B / M);
    A %= M, B %= M;
  }
  return res;
}
