/**
 * Title: Subset transforms
 * Description: On arrays indexed by masks, `bit_transform(a, op,
 *   inv)` replaces `a[S]`: `'|'` by the subset sum
 *   $sum_(T subset.eq S) a_T$ (zeta; `inv`: Möbius), `'&'` by the
 *   superset sum, `'^'` by Walsh-Hadamard
 *   $sum_T (-1)^(|S inter T|) a_T$. `bit_conv`: $c_S = sum a_i b_j$
 *   over `i op j == S`; `subset_conv` only over disjoint `i`, `j`.
 * Precondition: `a` and `b` have the same length $2^n$ (pad with
 *   zeros), entries in `[0, MOD)`; results mod `MOD`.
 * Time: $O(n 2^n)$ for the transforms and `bit_conv`; $O(n^2 2^n)$
 *   for `subset_conv`, 1 s and 200 MB for $n = 20$.
 * Interface:
 *   `void bit_transform(vl& a, char op, bool inv)` overwrites `a`.
 *     An index is a bitmask: bit `i` of `S` is set when element `i`
 *     is in the set, and `sz(a)` $= 2^n$. With `inv = 0` the new
 *     `a[S]` is, for `op = '|'`, $sum_(T subset.eq S) a_T$ (zeta: the
 *     sum over submasks); for `'&'`, $sum_(T supset.eq S) a_T$ (the
 *     sum over supermasks); for `'^'`,
 *     $sum_T (-1)^(|S inter T|) a_T$ (Walsh-Hadamard, not
 *     normalized).
 *   `bit_transform(a, op, 1)` is the exact inverse of the same `op`.
 *     `'|'` gives $sum_(T subset.eq S) (-1)^(|S| - |T|) a_T$
 *     (Möbius), `'&'` gives $sum_(T supset.eq S) (-1)^(|T| - |S|) a_T$,
 *     and `'^'` gives the forward sum divided by $2^n$. Every result
 *     is reduced into `[0, MOD)`.
 *   `vl bit_conv(vl a, vl b, char op)` returns `c` of the same length
 *     with $c_S = sum a_i b_j$ mod `MOD` over all pairs with
 *     `i op j == S`. As sets: `'|'` is
 *     $c_S = sum_(A union B = S) a_A b_B$, `'&'` is
 *     $sum_(A inter B = S)$, and `'^'` is the sum over pairs whose
 *     symmetric difference is `S`.
 *   `vl subset_conv(const vl& a, const vl& b)` returns `c` with
 *     $c_S = sum_(T subset.eq S) a_T b_(S without T)$ mod `MOD`: the
 *     pairs with $A union B = S$ and $A inter B = emptyset$.
 *   `bit_conv` and `subset_conv` leave the caller's vectors
 *     unchanged. `vl` is `vector<ll>`.
 * Usage:
 *   bit_transform(a, '|', 0); // a[S] = sum of a[T], T in S
 *   vl c = bit_conv(a, b, '^'); // c[i ^ j] += a[i] b[j]
 *   vl d = subset_conv(a, b); // i | j = S with i & j = 0
 * Tweak: Without a modulus: replace the last two lines of
 *   `bit_transform` by
 *   `if (inv && op == '^') for (ll& x : a) x /= n;` and drop
 *   `% MOD` in `bit_conv`. Max, min or OR over subsets: `v = max(v,
 *   u)` in the `'|'` line (`u = max(u, v)` for `'&'`), delete the
 *   last two lines, no inverse.
 * Example:
 *   vl a{1, 2, 0, 3}, b{2, 0, 1, 1}; // masks 00, 01, 10, 11
 *   vl x = bit_conv(a, b, '^'); // {5, 7, 3, 9}
 *   vl o = bit_conv(a, b, '|'); // {2, 4, 1, 17}
 *   vl d = subset_conv(a, b);   // {2, 4, 1, 9}: disjoint only,
 *   // d[3] = a[0] b[3] + a[1] b[2] + a[2] b[1] + a[3] b[0]
 *   vl z = a;
 *   bit_transform(z, '|', 0); // {1, 3, 1, 6}: z[3] = 1 + 2 + 0 + 3
 *   bit_transform(z, '|', 1); // {1, 2, 0, 3} again
 *   // Number of k-tuples of masks whose OR is exactly S; cnt[S]
 *   // counts the given masks equal to S. Zeta: masks inside S;
 *   // power: tuples inside S; Mobius: tuples with OR exactly S.
 *   int k = 2;
 *   vl cnt{1, 1, 1, 1};
 *   bit_transform(cnt, '|', 0); // {1, 2, 2, 4}
 *   for (ll& v : cnt) v = modpow(v, k);
 *   bit_transform(cnt, '|', 1); // {1, 3, 3, 9}
 * Notes: `bit_transform` leaves values unreduced (at most $2^n$
 *   times larger) and reduces once at the end. `subset_conv` keeps
 *   for each mask a polynomial in the rank $k$ (the size of the
 *   subset); a pair is disjoint exactly when the ranks add up to
 *   $|S|$. Ranks above $|S|$ are zero after the zeta transform, and
 *   only ranks from $|S|$ up are read back, so the loops skip the
 *   rest. Cues: "for every mask, sum over its submasks" (zeta);
 *   "exactly $S$" from "within $S$" (Möbius); pairs combined by OR,
 *   AND or XOR; "split the set into disjoint parts" or covers by
 *   non-overlapping pieces (subset convolution, $n <= 20$); the
 *   same random XOR move repeated $k$ times (power in the
 *   Walsh-Hadamard domain). OR is subsets, AND is supersets; check
 *   that $[S = "all"]$ is the identity of AND ($[S = 0]$ of OR).
 * Source: kactl FastSubsetTransform (CC0); ranked zeta transform for
 *   subset convolution (folklore).
 * Status: stress-tested against $O(4^n)$ definitions
 */
#pragma once
#include "../numtheory/modpow.hpp"

typedef vector<ll> vl;
void bit_transform(vl& a, char op, bool inv) {
  int n = sz(a);
  for (int s = 1; s < n; s *= 2)
    for (int i = 0; i < n; i += 2 * s)
      rep(j, i, i + s) {
        ll &u = a[j], &v = a[j + s];
        if (op == '|') v += inv ? -u : u;
        else if (op == '&') u += inv ? -v : v;
        else tie(u, v) = pair(u + v, u - v);
      }
  ll k = inv && op == '^' ? modinv(n) : 1;
  for (ll& x : a) x = (x % MOD + MOD) * k % MOD;
}
vl bit_conv(vl a, vl b, char op) {
  bit_transform(a, op, 0), bit_transform(b, op, 0);
  rep(i, 0, sz(a)) a[i] = a[i] * b[i] % MOD;
  bit_transform(a, op, 1);
  return a;
}
vl subset_conv(const vl& a, const vl& b) {
  int n = sz(a), W = __lg(n) + 1;
  vector<unsigned> A(n * W), B(n * W); // [mask * W + rank]
  vi pc(n);
  rep(S, 1, n) pc[S] = pc[S / 2] + S % 2;
  rep(S, 0, n) A[S * W + pc[S]] = a[S], B[S * W + pc[S]] = b[S];
  auto add = [](unsigned& x, unsigned y) {
    if ((x += y) >= MOD) x -= MOD;
  };
  // Zeta per rank; ranks above |j| stay 0.
  for (int s = 1; s < n; s *= 2)
    for (int j = s; j < n; j = (j + 1) | s)
      rep(k, 0, pc[j]) {
        add(A[j * W + k], A[(j ^ s) * W + k]);
        add(B[j * W + k], B[(j ^ s) * W + k]);
      }
  rep(S, 0, n) { // rank polynomial product, ranks >= |S|
    int p = pc[S];
    unsigned *x = &A[S * W], *y = &B[S * W];
    for (int k = min(2 * p, W - 1); k >= p; k--) {
      ll t = 0;
      rep(i, k - p, p + 1) t = (t + (ll)x[i] * y[k - i]) % MOD;
      x[k] = unsigned(t);
    }
  }
  // Mobius on the ranks that are read: k >= |j|.
  for (int s = 1; s < n; s *= 2)
    for (int j = s; j < n; j = (j + 1) | s)
      rep(k, pc[j], W)
        add(A[j * W + k], MOD - A[(j ^ s) * W + k]);
  vl c(n);
  rep(S, 0, n) c[S] = A[S * W + pc[S]];
  return c;
}
