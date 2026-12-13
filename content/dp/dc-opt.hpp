/**
 * Title: Divide and conquer optimisation
 * Description: One layer of a DP,
 *   $"new"[i] = min_(0 <= j < i) "old"[j] + "cost"(j, i)$ for
 *   every `i`, by divide and conquer on `i`.
 * Precondition: The smallest optimal `j` is non-decreasing in `i`.
 *   The quadrangle inequality on `cost` (DP techniques) ensures
 *   it; a monotone choice among tied `j` is not enough.
 *   Unreachable states are `LLONG_MAX / 4`, which is also `new[0]`
 *   and a cap on results; `old[j] + cost(j, i)` fits in `ll`.
 * Time: $O(n log n)$ calls to `cost` per layer.
 * Interface:
 *   `vector<ll> dc_layer(const vector<ll>& old, F cost)` returns `res`
 *     with `n = sz(old)` entries: `res[0] = LLONG_MAX / 4`, and for
 *     `1 <= i < n`, `res[i]` is the smallest `old[j] + cost(j, i)` over
 *     `0 <= j < i`, capped at `LLONG_MAX / 4`. It returns values only,
 *     no optimal `j`. `old` is not changed.
 *   `ll cost(int j, int i)` is the price of the step from state `j` to
 *     state `i`. When a state is a prefix length, it is the cost of
 *     one group made of the elements `j..i-1` (0-indexed; the
 *     half-open range `[j, i)`, never empty). It is called only with
 *     `0 <= j < i < n`, in no fixed order, also for a `j` whose
 *     `old[j]` is unreachable. Quadrangle inequality:
 *     `cost(a, c) + cost(b, d) <= cost(a, d) + cost(b, c)` for all
 *     `a <= b <= c <= d`.
 *   `dp = dc_layer(dp, cost)` run `K` times from `dp[0] = 0` and
 *     `LLONG_MAX / 4` elsewhere leaves in `dp[i]` the least cost of
 *     cutting the first `i` elements into exactly `K` non-empty
 *     groups, and `LLONG_MAX / 4` when `i < K`.
 * Usage:
 *   // dp[i]: best split of the first i elements; cost(j, i)
 *   // is the cost of one group [j, i).
 *   vector<ll> dp(n + 1, LLONG_MAX / 4);
 *   dp[0] = 0;
 *   rep(k, 0, K) dp = dc_layer(dp, cost); // dp[n]: K groups
 * Tweak: Only some `i` needed, or `j <= i` allowed: change the
 *   root call and the scan bound `m`. A cost without an $O(1)$
 *   formula (equal pairs in `[j, i)`): move a Mo-style window to
 *   `[j, i)` inside `cost`, $O(n log n)$ moves per layer. All `K`
 *   layers in $O(n^2)$: Knuth's bound
 *   $"opt"_(k - 1)[i] <= "opt"_k [i] <= "opt"_k [i + 1]$, `i`
 *   filled downwards.
 * Example:
 *   // Split a into K groups, minimising the sum of the squared
 *   // group sums; pre[i] = a[0] + ... + a[i - 1], a[i] >= 0.
 *   auto cost = [&](int j, int i) {
 *     ll s = pre[i] - pre[j];
 *     return s * s;
 *   };
 *   vector<ll> dp(n + 1, LLONG_MAX / 4);
 *   dp[0] = 0;
 *   rep(k, 0, K) dp = dc_layer(dp, cost);
 *   ll ans = dp[n];
 *   // a = {4, 1, 3, 2, 5}: K = 1, 2, 3 give 225, 113, 75
 * Notes: The quadrangle inequality says that two crossing
 *   intervals cost at most as much as the nested pair on the same
 *   four endpoints. It holds for $f(S_i - S_j)$ with $f$
 *   convex and $S$ non-decreasing (squared sums), for "pairs
 *   inside the group" counts such as inversions or equal pairs,
 *   and for sums of such costs. When unsure, brute-force the
 *   smallest optimal `j` on small cases and check that it never
 *   decreases. Window costs (Tweak) also fit distinct values for a
 *   maximum. To rebuild the groups, store `best` for every `m` of
 *   every layer. If the cost has the quadrangle inequality, the
 *   answer for exactly `K` groups is convex in `K`, so the Aliens
 *   trick (`dp/wqs`) with a fast inner DP avoids the factor `K`.
 *   This snippet does not apply to
 *   $"dp"[i] = min_(j < i) "dp"[j] + "cost"(j, i)$ on a single
 *   array, where `dp[j]` is still unknown: use CDQ divide and
 *   conquer on `i`, or a deque of candidates with binary search.
 * Source: Classic; cp-algorithms "Divide and Conquer DP".
 * Status: stress-tested against an $O(n^2)$ DP
 */
#pragma once

template<class F>
vector<ll> dc_layer(const vector<ll>& old, F cost) {
  int n = sz(old);
  vector<ll> res(n, LLONG_MAX / 4);
  // Solve i in [l, r) knowing the optimal j lies in [lo, hi].
  auto rec = [&](auto& self, int l, int r, int lo, int hi) {
    if (l >= r) return;
    int m = (l + r) / 2, best = lo;
    ll val = LLONG_MAX;
    rep(j, lo, min(m, hi + 1)) {
      ll v = old[j] + cost(j, m);
      if (v < val) val = v, best = j;
    }
    res[m] = min(res[m], val);
    self(self, l, m, lo, best);
    self(self, m + 1, r, best, hi);
  };
  rec(rec, 1, n, 0, n - 1);
  return res;
}
