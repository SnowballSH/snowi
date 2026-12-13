/**
 * Title: Number theoretic transform
 * Description: `conv(a, b)` returns $c_k = sum_(i + j = k) a_i b_j$
 *   mod `MOD` (entry $i$: coefficient of $x^i$). `ntt(a)` replaces
 *   `a[k]` by $sum_j a_j w^(j k)$, $w = 3^(("MOD" - 1) / n)$,
 *   `n = sz(a)`.
 * Precondition: `MOD` $= 998244353 = 119 dot 2^23 + 1$, primitive
 *   root 3. Entries in `[0, MOD)`. `ntt`: `n` is a power of two.
 *   `conv` pads itself; `sz(a) + sz(b) - 1` $<= 2^23$.
 * Time: $O(n log n)$. A $2^19 times 2^19$ product takes about 0.25 s.
 * Interface:
 *   `vl conv(const vl& a, const vl& b)` returns `c` with
 *     $c_k = sum_(i + j = k) a_i b_j$ mod `MOD`: `sz(a) + sz(b) - 1`
 *     entries in `[0, MOD)`, or `{}` if `a` or `b` is empty. The
 *     inputs can have any lengths and are not changed.
 *   `void ntt(vl& a)` overwrites `a`. With `n = sz(a)` and
 *     $w = 3^(("MOD" - 1) / n)$, the new `a[k]` is
 *     $sum_j a_j w^(j k)$ mod `MOD`, the polynomial's value at $w^k$,
 *     for `k = 0..n-1` in this order. `n` must be a power of two
 *     (1 is allowed); pad with zeros yourself. Nothing is divided by
 *     `n`.
 *   `ntt(a); reverse(a.begin() + 1, a.end());` and then multiplying
 *     every entry by `modinv(n)` is the inverse transform: it turns
 *     the `n` values back into the `n` coefficients.
 *   `vl` is `vector<ll>`. `MOD` and `modinv` come from
 *     `numtheory/modpow`.
 * Usage:
 *   vl c = conv(a, b); // sz(a) + sz(b) - 1 entries
 * Tweak: Inverse transform: `ntt(a)`, then
 *   `reverse(a.begin() + 1, a.end())` and multiply by `modinv(n)`.
 *   Other primes: the table in Polynomial techniques.
 * Example:
 *   vl c = conv({1, 2}, {3, 4}); // {3, 10, 8}: 3 + 10x + 8x^2
 *   // Cyclic product of length 4: transform, multiply pointwise,
 *   // transform back. The x^4 term wraps around to x^0.
 *   vl a{1, 2, 0, 0}, b{5, 1, 1, 1}; // (1 + 2x)(5 + x + x^2 + x^3)
 *   ntt(a), ntt(b);
 *   rep(i, 0, 4) a[i] = a[i] * b[i] % MOD;
 *   ntt(a), reverse(a.begin() + 1, a.end());
 *   for (ll& x : a) x = x * modinv(4) % MOD; // a = {7, 11, 3, 3}
 *   // Correlation r[d] = sum_i p[i] q[i + d]: reverse p.
 *   vl p{1, 2, 3}, q{4, 5, 6, 7, 8};
 *   vl r = conv(vl(p.rbegin(), p.rend()), q);
 *   // r[2], r[3], r[4] = 32, 38, 44 for d = 0, 1, 2
 * Notes: `conv` multiplies directly (schoolbook) when the shorter
 *   input has at most 40 entries, which matters for
 *   divide-and-conquer products of many small polynomials. Pointwise
 *   products of transforms of length `n` give the cyclic product
 *   $c_k = sum_(i + j equiv k (mod n)) a_i b_j$, so `n` must be at
 *   least the length of the true product. Correlation
 *   $r_d = sum_i a_i b_(i + d)$: with `c = conv(reverse of a, b)`,
 *   $r_d$ is `c[sz(a) - 1 + d]`, also for negative `d` and for `d`
 *   where `a` hangs over the end of `b` (missing entries count as 0).
 *   Reduce negative values into `[0, MOD)` first. Cues: "for every
 *   $k$" with a sum over $i + j = k$, a product of many small
 *   polynomials, the modulus 998244353 itself.
 * Source: kactl NumberTheoreticTransform (CC0).
 * Status: stress-tested against the schoolbook product
 */
#pragma once
#include "../numtheory/modpow.hpp"

typedef vector<ll> vl;
void ntt(vl& a) {
  int n = sz(a), L = __lg(n);
  static vl rt(2, 1);
  for (static int k = 2, s = 2; k < n; k *= 2, s++) {
    rt.resize(n);
    ll z[] = {1, modpow(3, MOD >> s)};
    rep(i, k, 2 * k) rt[i] = rt[i / 2] * z[i & 1] % MOD;
  }
  vi rev(n);
  rep(i, 0, n) rev[i] = (rev[i / 2] | (i & 1) << L) / 2;
  rep(i, 0, n)
    if (i < rev[i]) swap(a[i], a[rev[i]]);
  for (int k = 1; k < n; k *= 2)
    for (int i = 0; i < n; i += 2 * k)
      rep(j, 0, k) {
        ll z = rt[j + k] * a[i + j + k] % MOD, &ai = a[i + j];
        a[i + j + k] = ai - z + (z > ai ? MOD : 0);
        ai += (ai + z >= MOD ? z - MOD : z);
      }
}
vl conv(const vl& a, const vl& b) {
  if (a.empty() || b.empty()) return {};
  int s = sz(a) + sz(b) - 1, n = 1;
  while (n < s) n *= 2;
  vl L(a), R(b), out(n);
  if (min(sz(a), sz(b)) <= 40) {
    rep(i, 0, sz(a))
      rep(j, 0, sz(b))
        out[i + j] = (out[i + j] + a[i] * b[j]) % MOD;
  } else {
    L.resize(n), R.resize(n), ntt(L), ntt(R);
    ll inv = modinv(n);
    rep(i, 0, n)
      out[-i & (n - 1)] = L[i] * R[i] % MOD * inv % MOD;
    ntt(out);
  }
  return {out.begin(), out.begin() + s};
}
