/**
 * Title: Slope trick
 * Description: A convex piecewise-linear $f$ with integer
 *   slopes, kept as $f(x) = "min_f" + sum_(l in L) max(0, l - x)
 *   + sum_(r in R) max(0, x - r)$: `L` (max-heap) holds the
 *   breakpoints left of the minimum, `R` (min-heap) those right
 *   of it. $f$ is `min_f` on `[top_l(), top_r()]`
 *   (`INF` means unbounded). Shifts are lazy.
 * Precondition: Breakpoints, shifts and values stay below
 *   $10^18$ in absolute value. `slide` needs `a <= b`.
 * Time: $O(log n)$ per hinge, $O(1)$ for the rest (clearing is
 *   amortised), $O(n log n)$ for `eval`.
 * Interface:
 *   `SlopeTrick st` starts as $f(x) = 0$ for every `x`. Arguments and
 *     results are `ll`; `x` ranges over all integers (or reals).
 *   `st.min_f` is the minimum of $f$.
 *   `st.top_l()`, `st.top_r()` are the ends of the closed range of `x`
 *     where $f(x)$ equals `min_f`. An end is `-INF` or `INF`
 *     (`SlopeTrick::INF`, `LLONG_MAX / 4`) when $f$ stays flat forever
 *     on that side.
 *   `st.add_const(c)` adds `c` to $f$.
 *   `st.add_x_minus_a(a)` adds $max(0, x - a)$, a hinge rising to the
 *     right of `a`.
 *   `st.add_a_minus_x(a)` adds $max(0, a - x)$, a hinge rising to the
 *     left of `a`.
 *   `st.add_abs(a)` adds $|x - a|$, both hinges.
 *   `st.prefix_min()` replaces $f(x)$ by $min_(y <= x) f(y)$: $f$
 *     becomes flat right of its minimum.
 *   `st.suffix_min()` replaces $f(x)$ by $min_(y >= x) f(y)$.
 *   `st.slide(a, b)` replaces $f(x)$ by the minimum of $f(y)$ over
 *     $x - b <= y <= x - a$, for `a <= b` of any sign: the part left
 *     of the minimum moves by `a`, the part right of it by `b`.
 *     `slide(a, a)` shifts the graph right by `a`.
 *   `st.eval(x)` returns $f(x)$ and changes nothing. It copies both
 *     heaps, so it is slow.
 *   `st.L`, `st.R` hold each breakpoint once per unit of slope change,
 *     stored minus `add_l` or `add_r`; `L.top() + add_l` is the true
 *     point `top_l()`. Insert only through the `add_` methods.
 * Usage:
 *   SlopeTrick st; // f = 0
 *   st.add_abs(a); // f += |x - a|; also add_x_minus_a,
 *   // add_a_minus_x (one-sided hinges), add_const
 *   st.prefix_min(); // f(x) = min of f(y) over y <= x
 *   st.slide(a, b); // f(x) = min of f(y), x - b <= y <= x - a
 *   ll lo = st.top_l(), hi = st.top_r(), v = st.min_f;
 * Tweak: Weight $c dot |x - a|$: call `c` times, or store
 *   `(point, count)` pairs and split a pair when only part of it
 *   moves. Start pinned at $x_0$ ($f = 0$ there, $infinity$
 *   elsewhere): call `add_abs(x0)` `K` times, `K` above any slope
 *   added later. Domain $x >= 0$: add `K` times
 *   `add_a_minus_x(0)`, or show the optimum never leaves it.
 * Example:
 *   SlopeTrick s; // sum of distances to 4, 1, 6
 *   for (ll x : {4, 1, 6}) s.add_abs(x);
 *   s.min_f; s.top_l(); s.top_r(); // 5, 4, 4: the median
 *   s.eval(0); // 11
 *   s.slide(-2, 3); // x may move 2 left or 3 right
 *   s.top_l(); s.top_r(); s.eval(0); // 2, 7, 7
 *   // Fewest +-1 steps making a non-decreasing (CF 13C):
 *   // f_i(x) = |x - a_i| + min over y <= x of f_(i-1)(y).
 *   SlopeTrick st;
 *   for (ll x : a) st.prefix_min(), st.add_abs(x);
 *   ll steps = st.min_f; // a = {5, 2, 4, 1}: 6
 *   // An optimal b: store opt[i] = st.top_l() after step i,
 *   // then b[n-1] = opt[n-1], b[i] = min(b[i + 1], opt[i]).
 *   // Strictly increasing: run on a[i] - i. Neighbours within
 *   // d, |b[i] - b[i-1]| <= d: slide(-d, d) in place of
 *   // prefix_min(). Rising by 0 to d: slide(0, d) instead.
 *   // f += g for another SlopeTrick g, which is emptied (on a
 *   // tree, add the smaller of the two into the larger):
 *   st.add_const(g.min_f);
 *   for (; sz(g.L); g.L.pop()) st.add_a_minus_x(g.top_l());
 *   for (; sz(g.R); g.R.pop()) st.add_x_minus_a(g.top_r());
 * Notes: Think of it when a DP has one numeric state `x` (a
 *   value, position or time) and costs like $|x - a|$ or
 *   $max(0, x - a)$, with transitions "min over $y <= x$", "min
 *   over a window around $x$", "shift", or "add two functions".
 *   Signals: make an array monotone with fewest $plus.minus 1$
 *   steps, move at speed at most 1 and pay distances at given
 *   times (`slide(-t, t)`), equalise root-to-leaf path lengths
 *   on a tree (add the children's functions small-to-large, as
 *   at the end of the Example). `add_x_minus_a(a)` raises `min_f`
 *   by `top_l() - a` if `a` is left of the minimum, pushes `a`
 *   into `L` and moves the largest point of `L` to `R`;
 *   `add_a_minus_x` mirrors it. `min` of two different convex functions or a
 *   concave term break convexity. Track `min_f`; `eval` is for
 *   the final answer only. A concave function of a count works
 *   the same way with roles swapped: store its marginal gains in
 *   a heap (buy low, sell high: for each price `p`, if the
 *   cheapest kept price `q < p`, gain `p - q`, pop `q`, push `p`;
 *   always push `p`).
 * Source: Packet 13 (UCup); "Slope trick" by maspy.
 * Status: stress-tested against brute force on a grid
 */
#pragma once

struct SlopeTrick {
  static constexpr ll INF = LLONG_MAX / 4;
  ll min_f = 0, add_l = 0, add_r = 0;
  priority_queue<ll> L;
  priority_queue<ll, vector<ll>, greater<ll>> R;
  ll top_l() { return L.empty() ? -INF : L.top() + add_l; }
  ll top_r() { return R.empty() ? INF : R.top() + add_r; }
  void push_l(ll a) { L.push(a - add_l); }
  void push_r(ll a) { R.push(a - add_r); }
  void add_const(ll c) { min_f += c; }
  void add_x_minus_a(ll a) { // f += max(0, x - a)
    min_f += max(0LL, top_l() - a);
    push_l(a), push_r(top_l()), L.pop();
  }
  void add_a_minus_x(ll a) { // f += max(0, a - x)
    min_f += max(0LL, a - top_r());
    push_r(a), push_l(top_r()), R.pop();
  }
  void add_abs(ll a) { add_x_minus_a(a), add_a_minus_x(a); }
  void prefix_min() { R = {}; }
  void suffix_min() { L = {}; }
  void slide(ll a, ll b) { add_l += a, add_r += b; }
  ll eval(ll x) {
    ll res = min_f;
    for (auto l = L; sz(l); l.pop())
      res += max(0LL, l.top() + add_l - x);
    for (auto r = R; sz(r); r.pop())
      res += max(0LL, x - r.top() - add_r);
    return res;
  }
};
