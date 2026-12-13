/**
 * Title: Convolution modulo any m
 * Description: `conv_mod(a, b, m)` returns
 *   $c_k = sum_(i + j = k) a_i b_j$ mod any `m`, prime or not.
 * Precondition: $2 <= m < 2^31$, entries in `[0, m)`. Exact for
 *   result lengths up to $2^20$ when $m < 2^30$ (e.g. $10^9 + 7$),
 *   up to $2^19$ when $m < 2^31$; random inputs allow more.
 * Time: $O(n log n)$, twice `fft_conv`: $2^19 times 2^19$ takes
 *   about 0.3 s.
 * Interface:
 *   `vl conv_mod(const vl& a, const vl& b, ll m)` returns `c` with
 *     $c_k = sum_(i + j = k) a_i b_j$ mod `m`: `sz(a) + sz(b) - 1`
 *     entries in `[0, m)`, or `{}` if `a` or `b` is empty. Entry `i`
 *     is the coefficient of $x^i$. The inputs can have any lengths
 *     and are not changed; reduce every entry into `[0, m)` before
 *     the call. `m` is an argument, independent of the global `MOD`.
 *   `vl` is `vector<ll>`.
 * Usage:
 *   vl c = conv_mod(a, b, 1'000'000'007);
 * Example:
 *   ll M = 1'000'000'007; // 10^9 = -7 mod M
 *   vl c = conv_mod({M - 7, 5}, {M - 7, 3}, M);
 *   // {49, 999999951, 15}: 49 - 56x + 15x^2
 * Notes: Values are first shifted into $(-m/2, m/2]$ and split into
 *   balanced digits: low in $[-2^14, 2^14)$, high in $[-2^15, 2^15]$
 *   ($[-2^14, 2^14]$ for $m < 2^30$). Their products then cancel in
 *   the sums, which makes the doubles hundreds of times more accurate
 *   on random inputs than unsigned halves; values near 0 or $m$
 *   become small. The worst case is all values near $m/2$. When the
 *   shorter input has at most 40 entries it multiplies directly.
 *   Cues: an answer modulo $10^9 + 7$ that needs a convolution, or a
 *   small modulus like 1009 in a divide-and-conquer product.
 * Source: kactl FastFourierTransformMod (CC0); balanced digits are a
 *   standard precision trick.
 * Status: stress-tested against the schoolbook product
 */
#pragma once
#include "fft.hpp"

typedef vector<ll> vl;
vl conv_mod(const vl& a, const vl& b, ll m) {
  if (a.empty() || b.empty()) return {};
  vl res(sz(a) + sz(b) - 1);
  if (min(sz(a), sz(b)) <= 40) {
    rep(i, 0, sz(a))
      rep(j, 0, sz(b))
        res[i + j] = (res[i + j] + a[i] * b[j]) % m;
    return res;
  }
  int n = 1, h = 1 << 14, c = 2 * h;
  while (n < sz(res)) n *= 2;
  vector<cd> L(n), R(n), outl(n), outs(n);
  auto split = [=](ll x) {
    x -= x > m / 2 ? m : 0;
    ll lo = ((x + h) & (c - 1)) - h;
    return cd(double((x - lo) / c), double(lo));
  };
  rep(i, 0, sz(a)) L[i] = split(a[i]);
  rep(i, 0, sz(b)) R[i] = split(b[i]);
  fft(L), fft(R);
  rep(i, 0, n) {
    int j = -i & (n - 1);
    outl[j] = (L[i] + conj(L[j])) * R[i] / (2.0 * n);
    outs[j] = (L[i] - conj(L[j])) * R[i] / (2.0 * n) / 1i;
  }
  fft(outl), fft(outs);
  rep(i, 0, sz(res)) {
    ll x = llround(real(outl[i])), z = llround(imag(outs[i]));
    ll y = llround(imag(outl[i])) + llround(real(outs[i]));
    res[i] = ((x % m * c + y) % m * c + z) % m;
    res[i] += res[i] < 0 ? m : 0;
  }
  return res;
}
