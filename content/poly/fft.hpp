/**
 * Title: Fast Fourier transform
 * Description: `fft_conv(a, b)` returns
 *   $c_k = sum_(i + j = k) a_i b_j$ for real coefficients, in
 *   doubles. `fft(a)` replaces `a[k]` by $sum_j a_j omega^(j k)$,
 *   $omega = e^((2 pi i) / n)$, `n = sz(a)`.
 * Precondition: `fft`: `n` is a power of two; `fft_conv` pads
 *   itself. Integer coefficients: rounding the result was exact in
 *   tests while the Euclidean norms satisfy
 *   $norm(a) norm(b) < 4 dot 10^14$. A simpler sufficient bound is
 *   $n dot max abs(a_i) dot max abs(b_j) < 4 dot 10^14$ with $n$ the
 *   longer input length, e.g. $2^18$ coefficients up to
 *   $3 dot 10^4$ in magnitude.
 * Time: $O(n log n)$. A $2^19 times 2^19$ product takes about 0.15 s.
 * Interface:
 *   `vd fft_conv(const vd& a, const vd& b)` returns `c` with
 *     $c_k = sum_(i + j = k) a_i b_j$ as doubles: `sz(a) + sz(b) - 1`
 *     entries, or `{}` if `a` or `b` is empty. Entry `i` is the
 *     coefficient of $x^i$. The inputs can have any lengths and
 *     signs and are not changed. For integer inputs take
 *     `llround(c[k])`; it is exact under the bound in Precondition.
 *   `void fft(vector<cd>& a)` overwrites `a`. With `n = sz(a)` and
 *     $omega = e^((2 pi i) / n)$, the new `a[k]` is
 *     $sum_j a_j omega^(j k)$, the polynomial's value at $omega^k$,
 *     for `k = 0..n-1` in this order. `n` must be a power of two
 *     (1 is allowed); pad with zeros yourself. Nothing is divided by
 *     `n`.
 *   `fft(a); reverse(a.begin() + 1, a.end());` and then dividing
 *     every entry by `n` is the inverse transform: values back to
 *     coefficients.
 *   `cd` is `complex<double>` and `vd` is `vector<double>`.
 * Usage:
 *   vd c = fft_conv({1, 2, 3}, {4, 5}); // about {4, 13, 22, 15}
 *   ll x = llround(c[2]); // 22
 * Tweak: Inverse transform: `fft(a)`, then
 *   `reverse(a.begin() + 1, a.end())` and divide by `n`.
 * Example:
 *   vector<cd> a{1, 2, 0, 0}; // 1 + 2x
 *   fft(a); // values at 1, i, -1, -i: {3, 1+2i, -1, 1-2i}
 *   fft(a), reverse(a.begin() + 1, a.end());
 *   for (cd& x : a) x /= 4; // back to about {1, 2, 0, 0}
 * Notes: `fft_conv` packs `a` and $2^e b$ into one complex vector
 *   and squares it, so a product costs two transforms. The packed
 *   error grows with $norm(a)^2 + norm(b)^2$, so $2^e$ (exact in
 *   floating point) evens out the norms; without it weights times a
 *   0/1 mask round wrongly. Roots come from `polar` directly rather
 *   than repeated multiplication, which keeps them accurate. The
 *   error depends on the input norms even when coefficients cancel
 *   in the result. The worst case found (unbalanced magnitudes, a
 *   result length just past a power of two) is off by 0.41 at
 *   $norm(a) norm(b) = 4 dot 10^14$ and rounds wrongly near
 *   $4.7 dot 10^14$. Use `conv_mod` if you need residues for larger
 *   inputs. Cues: integer convolutions whose exact values exceed the
 *   NTT modulus (counts of pair sums, wildcard string matching via
 *   $sum (x - y)^2 x y$), real-valued signals.
 * Source: kactl FastFourierTransform (CC0).
 * Status: stress-tested against the schoolbook product
 */
#pragma once

typedef complex<double> cd;
typedef vector<double> vd;
void fft(vector<cd>& a) {
  int n = sz(a), L = __lg(n);
  static vector<cd> rt(2, 1);
  for (static int k = 2; k < n; k *= 2) {
    rt.resize(n);
    rep(i, k, 2 * k) rt[i] = polar(1.0, M_PI * (i - k) / k);
  }
  vi rev(n);
  rep(i, 0, n) rev[i] = (rev[i / 2] | (i & 1) << L) / 2;
  rep(i, 0, n)
    if (i < rev[i]) swap(a[i], a[rev[i]]);
  for (int k = 1; k < n; k *= 2)
    for (int i = 0; i < n; i += 2 * k)
      rep(j, 0, k) {
        cd z = rt[j + k] * a[i + j + k];
        a[i + j + k] = a[i + j] - z;
        a[i + j] += z;
      }
}
vd fft_conv(const vd& a, const vd& b) {
  if (a.empty() || b.empty()) return {};
  vd res(sz(a) + sz(b) - 1);
  double na = inner_product(all(a), begin(a), 0.0);
  double nb = inner_product(all(b), begin(b), 0.0);
  if (!na || !nb) return res;
  int n = 1;
  while (n < sz(res)) n *= 2;
  int e = (ilogb(na) - ilogb(nb)) / 2; // |a| ~ |2^e b|
  vector<cd> in(n), out(n);
  copy(all(a), begin(in));
  rep(i, 0, sz(b)) in[i].imag(ldexp(b[i], e));
  fft(in);
  for (cd& x : in) x *= x;
  rep(i, 0, n) out[i] = in[-i & (n - 1)] - conj(in[i]);
  fft(out);
  rep(i, 0, sz(res)) res[i] = ldexp(imag(out[i]), -e) / (4 * n);
  return res;
}
