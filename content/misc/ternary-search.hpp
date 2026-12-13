/**
 * Title: Ternary search
 * Description: `ternary(lo, hi, f)` returns the smallest integer `x`
 *   in `[lo, hi]` that minimizes `f`, by binary search for the
 *   first `x` with `f(x) <= f(x + 1)`. `golden(a, b, f)` returns a
 *   real `x` in `[a, b]` that minimizes `f`, by golden-section
 *   search. Both return the position `x`, not the value `f(x)`.
 * Precondition: `ternary`: `lo <= hi`; `f` strictly decreases up to
 *   its first minimum and never decreases after it. Every convex
 *   `f` qualifies (a flat bottom is fine); a flat stretch before
 *   the minimum breaks it. `golden`: `a <= b`; `f` strictly
 *   decreases, then strictly increases, except on a flat bottom.
 * Time: `ternary`: $2 ceil(log_2 n)$ calls of `f` for $n$ values.
 *   `golden`: 102 calls; each shrinks the interval by 0.618.
 * Interface:
 *   `ll ternary(ll lo, ll hi, F f)` searches the integers `lo, ..., hi`,
 *     both ends included. It returns the first `x` in `[lo, hi)` with
 *     `f(x) <= f(x + 1)`, and `hi` if there is none; under the
 *     precondition that is the smallest minimizer. `f` is called only
 *     on `[lo, hi]`, and not at all when `lo == hi`. `hi - lo` must fit
 *     in `ll`.
 *   `double golden(double a, double b, F f)` searches the reals in
 *     `[a, b]` and returns the middle of the final interval, whose
 *     width is `b - a` times $0.618^100 approx 10^(-21)$. On a flat
 *     bottom it returns some point of it; equal values move the search
 *     right, so a constant `f` gives `b`.
 *   `T f(ll x)` for `ternary`, `T f(double x)` for `golden`: the function
 *     to minimize. `T` is any type with `<` and `<=`. It must return
 *     the same value whenever it is called with the same `x`.
 *   `ternary(lo, hi, [&](ll x) { return -f(x); })` returns the smallest
 *     maximizer of `f`; negate inside `golden` in the same way.
 * Usage:
 *   ll x = ternary(0, n - 1, [&](ll i) { return cost(i); });
 *   double t = golden(0, 1e9, [&](double y) { return g(y); });
 * Tweak: In both, `f` may return any type with `<` and `<=` (`ll`,
 *   `double`, `pair`).
 * Example:
 *   ternary(-10, 10, [](ll x) { return (x - 3) * (x - 3); }); // 3
 *   // |x - 4| + |x - 7| is 3 on all of 4..7: the smallest is 4
 *   ternary(0, 10, [](ll x) {
 *     return abs(x - 4) + abs(x - 7);
 *   }); // 4
 *   // Points move along a line, x_i(t) = p[i] + v[i] t. The
 *   // spread max - min is convex in t (a max of lines minus a
 *   // min of lines): find the time when they are closest.
 *   vector<double> p{0, 10, 3}, v{2, -1, 0};
 *   auto spread = [&](double t) {
 *     double lo = 1e18, hi = -1e18;
 *     rep(i, 0, sz(p)) {
 *       double x = p[i] + v[i] * t;
 *       lo = min(lo, x), hi = max(hi, x);
 *     }
 *     return hi - lo;
 *   };
 *   double t = golden(0, 1e9, spread), best = spread(t);
 *   // t = 3.333333, best = 3.666667
 * Notes: Unimodality does not survive sums but convexity does:
 *   sums and maxima of convex functions are convex ($sum_i |x -
 *   a_i|$, the farthest of several points, the spread of moving
 *   points). If $F(x, y)$ is convex in both together,
 *   $min_y F(x, y)$ is convex in $x$: nest two searches. A product
 *   of monotone functions such as $i dot f(i)$ is often not
 *   unimodal: print `f` on small cases before trusting it. Near a
 *   smooth minimum `f` is flat, so `golden` finds the minimizer
 *   only to about $10^(-8)$ relative error, but the minimum value
 *   to full precision: print `f(x)`, not a formula in `x`.
 *   On integers prefer `ternary`; rounding `golden`'s answer can
 *   miss the best integer. Golden section costs one call per step
 *   (factor 0.618), plain ternary search two (factor 0.667 per
 *   step, 0.816 per call). Cues: "choose a time, position or
 *   parameter minimizing the maximum (or the total) cost", "the
 *   answer first improves, then gets worse".
 * Source: kactl (CC0).
 * Status: stress-tested against brute force
 */
#pragma once

template<class F> ll ternary(ll lo, ll hi, F f) {
  while (lo < hi) {
    ll mid = lo + (hi - lo) / 2;
    if (f(mid) <= f(mid + 1)) hi = mid;
    else lo = mid + 1;
  }
  return lo;
}
template<class F> double golden(double a, double b, F f) {
  double r = (sqrt(5.0) - 1) / 2, x1 = b - r * (b - a),
         x2 = a + r * (b - a);
  auto f1 = f(x1), f2 = f(x2);
  rep(it, 0, 100) {
    if (f1 < f2) {
      b = x2, x2 = x1, f2 = f1;
      x1 = b - r * (b - a), f1 = f(x1);
    } else {
      a = x1, x1 = x2, f1 = f2;
      x2 = a + r * (b - a), f2 = f(x2);
    }
  }
  return (a + b) / 2;
}
