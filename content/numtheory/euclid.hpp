/**
 * Title: Extended Euclid and CRT
 * Description: `euclid(a, b, x, y)` returns $g = gcd(a, b)$ and sets
 *   `x`, `y` with $a x + b y = g$; if $a, b > 0$ then $|x| <= b/g$
 *   and $|y| <= a/g$. `inv_mod(a, m)` is the inverse of `a` modulo
 *   any `m`, or -1 if $gcd(a, m) != 1$. `crt(a, m, b, n)` solves
 *   $x equiv a thick (mod m)$, $x equiv b thick (mod n)$ for any
 *   moduli, coprime or not: it returns $(x, op("lcm")(m, n))$ with
 *   $0 <= x < op("lcm")$, or $(-1, -1)$ if there is no solution.
 *   `crt_all(r, m)` solves all $x equiv r_i thick (mod m_i)$ alike.
 * Precondition: `euclid`: $a, b >= 0$. Moduli are positive. `crt`
 *   needs $0 <= a < m$, and the lcm must fit in `ll`.
 * Time: $O(log min(a, b))$ per call.
 * Interface:
 *   `ll euclid(ll a, ll b, ll& x, ll& y)` returns $g = gcd(a, b) >= 0$
 *     for $a, b >= 0$ and overwrites `x` and `y` so that
 *     $a x + b y = g$. One of them is usually negative. For $a, b > 0$:
 *     $|x| <= b/g$ and $|y| <= a/g$, so nothing overflows. `b = 0`
 *     gives `x = 1`, `y = 0`, and `euclid(0, 0, x, y)` returns 0. With a
 *     negative argument `g` can come out negative: pass absolute
 *     values and fix the signs as in the Example.
 *   `ll inv_mod(ll a, ll m)` takes any `a` and $m >= 1$ and returns the
 *     `x` in `[0, m)` with $a x equiv 1 thick (mod m)$, or -1 when
 *     $gcd(a, m) != 1$. For `m = 1` it returns 0.
 *   `pair<ll, ll> crt(ll a, ll m, ll b, ll n)` returns `{x, l}`:
 *     $l = op("lcm")(m, n)$ and `x` is the only value in `[0, l)` with
 *     $x equiv a thick (mod m)$ and $x equiv b thick (mod n)$. All
 *     solutions are $x + k l$. It returns `{-1, -1}` when there is
 *     none, which is when $gcd(m, n)$ does not divide $b - a$. `a` must
 *     lie in `[0, m)`; `b` may be any `ll`.
 *   `pair<ll, ll> crt_all(const vector<ll>& r, const vector<ll>& m)`
 *     returns `{x, l}` with `l` the lcm of all `m[i]` and `x` the only
 *     value in `[0, l)` with $x equiv r_i thick (mod m_i)$ for every
 *     `i`, or `{-1, -1}` if the congruences contradict each other.
 *     Empty lists give `{0, 1}`. The `r[i]` may be any `ll`, negative
 *     or above `m[i]`.
 * Usage:
 *   ll x, y, g = euclid(a, b, x, y);
 *   ll inv = inv_mod(3, 10); // 7
 *   auto [r, l] = crt(2, 4, 4, 6); // (10, 12)
 *   auto [r2, l2] = crt_all({1, 2, 3}, {2, 3, 5}); // (23, 30)
 * Example:
 *   ll x, y, g = euclid(240, 46, x, y); // g = 2, x = -9, y = 47
 *   inv_mod(-3, 10); // 3
 *   inv_mod(4, 10); // -1: gcd(4, 10) = 2
 *   crt(2, 4, 3, 6); // {-1, -1}: x is even mod 4, odd mod 6
 *   crt_all({5, -1}, {3, 4}); // {11, 12}
 *   // a x + b y = c, any signs, a or b nonzero: solvable iff g | c
 *   g = euclid(abs(a), abs(b), x, y);
 *   if (c % g == 0) {
 *     x *= c / g * (a < 0 ? -1 : 1);
 *     y *= c / g * (b < 0 ? -1 : 1);
 *   } // all solutions: x + k * (b / g), y - k * (a / g)
 *   // 6 x - 10 y = 8: g = 2, then x = 8, y = 4
 * Notes: A linear congruence $a x equiv c thick (mod m)$ is solvable
 *   iff $g = gcd(a, m)$ divides `c`. It then has `g` solutions modulo
 *   `m`: divide `a`, `c` and `m` by `g`, multiply by
 *   `inv_mod(a/g, m/g)`, and add multiples of $m/g$. Use CRT when the
 *   modulus is composite (solve modulo each prime power, then
 *   combine) or when a quantity is known modulo several periods.
 *   Multiplying `x` by `c / g` in the Example can overflow `ll`; do it
 *   in `__int128` (`x` is already at most $b/g$, so reducing it first
 *   does not help).
 * Source: kactl Euclid and CRT (CC0); AtCoder Library inv_mod/crt
 *   (CC0).
 * Status: stress-tested against brute-force search
 */
#pragma once

ll euclid(ll a, ll b, ll& x, ll& y) {
  if (!b) return x = 1, y = 0, a;
  ll g = euclid(b, a % b, y, x);
  return y -= a / b * x, g;
}
ll inv_mod(ll a, ll m) {
  ll x, y, g = euclid((a %= m) < 0 ? a + m : a, m, x, y);
  return g == 1 ? (x < 0 ? x + m : x) : -1;
}
pair<ll, ll> crt(ll a, ll m, ll b, ll n) {
  ll x, y, g = euclid(m, n, x, y), k = n / g;
  if ((b - a) % g) return {-1, -1};
  ll t = (ll)((__int128)((b - a) / g) * x % k);
  return {a + (t < 0 ? t + k : t) * m, m * k};
}
pair<ll, ll> crt_all(const vector<ll>& r, const vector<ll>& m) {
  pair<ll, ll> res{0, 1};
  rep(i, 0, sz(r)) {
    res = crt(res.first, res.second, r[i], m[i]);
    if (res.second < 0) break;
  }
  return res;
}
