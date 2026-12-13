/**
 * Title: Linear recurrences
 * Description: `berlekamp_massey(s)` returns the shortest `c` with
 *   $s_i = sum_(j = 1)^L c_j s_(i - j)$ for every $i >= L$, as
 *   `c[j - 1]` $= c_j$ (`c[0]` multiplies the previous term).
 *   `linear_rec(s, c, k)` returns $s_k$, 0-indexed, from the
 *   first $L$ terms.
 * Precondition: Work modulo the prime `MOD`. For `linear_rec`,
 *   pass at least `sz(c)` initial terms and $k >= 0$. Entries of
 *   `s` and `c` may be negative if their absolute value is below
 *   `MOD`. To recover a recurrence of order $L$, give
 *   `berlekamp_massey` at least $2L$ terms.
 * Time: $O(n^2)$ for $n$ terms; $O(L^2 log k)$ for `linear_rec`.
 *   0.4 s for $L = 1000$ and $k = 10^18$, 0.3 s for $n = 10^4$.
 * Interface:
 *   `vl berlekamp_massey(const vl& s)` returns `c` of the smallest
 *     length `L` with `s[i]` $= sum_(j = 1)^L$ `c[j - 1] s[i - j]`
 *     mod `MOD` for all `L <= i < sz(s)`; entries in `[0, MOD)`. It
 *     is `{}` when `s` is empty or all zero. If the sequence obeys a
 *     recurrence of order `L` and `sz(s) >= 2 * L`, the result is
 *     that recurrence; a result longer than `sz(s) / 2` means too few
 *     terms were given.
 *   `ll linear_rec(const vl& s, const vl& c, ll k)` returns $s_k$
 *     in `[0, MOD)` for the sequence that starts with `s[0..L)`,
 *     `L = sz(c)`, and continues by the recurrence above. `k`
 *     counts from 0: `k = 0` returns `s[0]`. Only the first `L`
 *     entries of `s` are read; `k` may be anything up to
 *     $9 dot 10^18$. With `c = {}` it returns 0.
 *   `vl` is `vector<ll>`. Neither function changes its arguments.
 * Usage:
 *   vl c = berlekamp_massey({1, 1, 3, 5, 11, 21}); // {1, 2}
 *   ll x = linear_rec({1, 1}, c, 6); // 43 (zero-indexed)
 * Tweak: Orders: of a sum, at most the sum of the orders; of a
 *   termwise product, their product; of a prefix sum, one more; of
 *   $k^d r^k$, $d + 1$. `berlekamp_massey` needs a prime: for a squarefree
 *   modulus run both functions modulo each prime factor and combine
 *   with CRT. `linear_rec` never divides, so with a known
 *   recurrence it works modulo any `MOD` up to $3 dot 10^9$. For $L$
 *   in the thousands with huge $k$ replace `mul` by NTT
 *   multiplication and division (or use Bostan-Mori).
 * Example:
 *   vl s{0, 1, 1, 2, 3, 5, 8, 13};
 *   vl fib = berlekamp_massey(s); // {1, 1}: s[i] = s[i-1] + s[i-2]
 *   ll f40 = linear_rec(s, fib, 40); // 102334155
 *   // s[i] = 3 s[i-1] - s[i-2]: a minus sign comes back as MOD - 1
 *   vl c = berlekamp_massey({0, 1, 3, 8, 21, 55}); // {3, MOD - 1}
 *   // squares: s[i] = 3 s[i-1] - 3 s[i-2] + s[i-3]
 *   vl q = berlekamp_massey({0, 1, 4, 9, 16, 25, 36, 49});
 *   // q = {3, MOD - 3, 1}
 * Notes: The order bounds follow from Cayley-Hamilton; a
 *   polynomial of degree $d$ in $k$ has order $d + 1$. Cues: "a
 *   fixed transition repeated $k <= 10^18$ times", a DP over a small
 *   automaton, "the answer modulo a prime for huge $n$" where a
 *   matrix is awkward to write. Bound the hidden state size $m$,
 *   compute $2m + 10$ terms, run `berlekamp_massey` and check that
 *   $L$ is well below half the terms. This method works over a field;
 *   for a composite modulus see Tweak. `linear_rec` computes $x^k$
 *   modulo the characteristic polynomial
 *   $P(x) = x^L - sum_j c_j x^(L - j)$ and combines its coefficients
 *   with the first $L$ terms. `mul` works modulo $x P(x)$, so that
 *   $x$ itself needs no reduction even when $L = 1$.
 * Source: kactl BerlekampMassey and LinearRecurrence (CC0).
 * Status: stress-tested against Gaussian elimination and matrix power
 */
#pragma once
#include "../numtheory/modpow.hpp"

typedef vector<ll> vl;
vl berlekamp_massey(const vl& s) {
  int n = sz(s), L = 0, m = 0;
  vl C(n + 1), B{1}, T;
  C[0] = 1;
  ll b = 1;
  rep(i, 0, n) {
    ++m;
    ll d = s[i] % MOD;
    rep(j, 1, L + 1) d = (d + C[j] * s[i - j]) % MOD;
    if (!d) continue;
    T = vl(C.begin(), C.begin() + L + 1);
    ll coef = d * modinv(b) % MOD;
    rep(j, 0, sz(B)) C[j + m] = (C[j + m] - coef * B[j]) % MOD;
    if (2 * L > i) continue;
    L = i + 1 - L, B = T, b = d, m = 0;
  }
  C.resize(L + 1), C.erase(C.begin());
  for (ll& x : C) x = (MOD - x) % MOD;
  return C;
}
ll linear_rec(const vl& s, const vl& c, ll k) {
  int n = sz(c);
  auto mul = [&](const vl& a, const vl& b) { // a b mod x P(x)
    vl r(sz(a) + sz(b) - 1);
    rep(i, 0, sz(a))
      rep(j, 0, sz(b))
        r[i + j] = (r[i + j] + a[i] * b[j]) % MOD;
    for (int i = sz(r) - 1; i > n; i--)
      rep(j, 0, n)
        r[i - 1 - j] = (r[i - 1 - j] + r[i] * c[j]) % MOD;
    r.resize(min(sz(r), n + 1));
    return r;
  };
  vl r{1}; // ends as x^(k + 1) mod x P(x) = x (x^k mod P(x))
  auto steps = (unsigned long long)k + 1;
  for (int t = __lg(steps); t >= 0; t--) {
    r = mul(r, r);
    if (steps >> t & 1) r = mul(r, {0, 1});
  }
  ll res = 0;
  rep(i, 1, sz(r)) res = (res + r[i] * s[i - 1]) % MOD;
  return (res + MOD) % MOD;
}
