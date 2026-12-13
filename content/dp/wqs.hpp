/**
 * Title: Aliens trick (WQS binary search)
 * Description: Minimum cost $F(k)$ using exactly `k` items when
 *   $F$ is convex in `k`, from a solver of the relaxed problem
 *   with no count limit where each item costs an extra `lam`.
 *   Finds the smallest `lam` whose solver count is at most `k`;
 *   then $F(k) = v - "lam" dot k$.
 * Precondition: `solve(lam)` returns `{v, c}`: the least cost
 *   plus `lam * count`, and the smallest count `c` reaching it.
 *   The feasible counts form an interval containing `k`, all
 *   costs fit in `ll`, and every slope $F(j + 1) - F(j)$ lies in
 *   $[-"hi", -"lo"]$. Use `__int128` in `solve` if a penalised
 *   cost or an intermediate product can overflow `ll`.
 * Time: $O(log("hi" - "lo"))$ calls to `solve`.
 * Interface:
 *   `ll wqs(ll k, ll lo, ll hi, S solve)` returns $F(k)$, the least
 *     cost of a solution with exactly `k` items. It calls `solve`
 *     about $log_2 ("hi" - "lo") + 1$ times, with `lo <= lam <= hi`.
 *   `pair<V, ll> solve(ll lam)` solves the problem with the count
 *     free and `lam` added to the cost of every item used (`lam < 0`
 *     is a reward). It returns `{v, c}` with
 *     $v = min_j (F(j) + "lam" dot j)$ and `c` the smallest `j` that
 *     reaches this minimum. `V` is `ll` or `__int128`.
 *   `lo`, `hi` are integers with `lo <= F(j) - F(j + 1) <= hi` for all
 *     feasible `j` and `j + 1`: `-C` and `C` when one more item changes
 *     the best cost by at most `C`. A range that is too narrow gives a
 *     wrong answer without any warning.
 *   `-wqs(k, lo, hi, solve)` is the largest value with exactly `k`
 *     items when `solve` minimises negated values, as in the Example.
 * Usage:
 *   ll best = wqs(k, -C, C, solve); // |slopes| <= C
 * Tweak: Ties toward more items: search the largest `lam` with
 *   count `>= k`. At most `k` items: `lo = 0`. Smallest count in
 *   the solver: minimise $v dot 2^20 + c$ as one `ll` if
 *   $|v| < 2^42$ and $0 <= c < 2^20$.
 * Example:
 *   // Largest sum of exactly k pairwise non-adjacent a[i].
 *   // Pairs compare (value, count): min breaks ties toward
 *   // fewer items in every transition. For a = 0, M, 0, ...,
 *   // M, 0 the last slope is the whole sum: with n = 2e5 and
 *   // a[i] <= 1e9, lam * count reaches 1e19, so use __int128.
 *   typedef pair<__int128, ll> P;
 *   auto solve = [&](ll lam) {
 *     P skip{0, 0}, take{LLONG_MAX, 0};
 *     for (ll x : a) {
 *       P t{skip.first - x + lam, skip.second + 1};
 *       skip = min(skip, take), take = t;
 *     }
 *     return min(skip, take);
 *   };
 *   ll best = -wqs(k, -C, C, solve); // C = sum of |a[i]|
 *   // a = {5, 1, 1, 5, 2}, C = 14: k = 0..3 give 0, 5, 10, 8.
 *   // solve(5) is {0, 0}: taking 0, 1 or 2 items ties at 0.
 * Notes: Why the tie rule: with ties toward fewer items, the
 *   reported count is the smallest optimal count, which never
 *   increases with `lam`, and it first drops to `k` or below at
 *   $"lam" = F(k) - F(k + 1)$, where `k` and `k + 1` are both
 *   optimal. So `k` is optimal there and $F(k) = v - "lam" k$ even
 *   if the solver reports fewer items. Use `k` in the formula.
 *   For the largest feasible `k`, the search returns `lo`.
 *   Where $F$ is straight, many counts tie at one `lam`; a solver
 *   that breaks ties inconsistently (one comparison on values
 *   alone) makes the search overshoot to a `lam` where `k` is not
 *   optimal (see Tweak). Convexity sources: min-cost flow (`k`
 *   units), matroids (spanning tree with `k` white edges),
 *   partitions with a quadrangle-inequality cost (`dp/dc-opt`),
 *   exchange arguments.
 *   If unsure, print $F$ from a brute force and check
 *   $2 F(k) <= F(k - 1) + F(k + 1)$. Real-valued slopes: 60 rounds
 *   of bisection on a `double` `lam`. All $F(k)$ at once: query
 *   `lam` at chord slopes of known points; each call finds a new
 *   vertex or proves a segment straight.
 * Source: IOI 2016 "Aliens"; Packet 07 (UCup).
 * Status: stress-tested against exhaustive search
 */
#pragma once

template<class S> ll wqs(ll k, ll lo, ll hi, S solve) {
  while (lo < hi) {
    ll lam = lo + ll(((__int128)hi - lo) / 2);
    if (solve(lam).second <= k) hi = lam;
    else lo = lam + 1;
  }
  return solve(lo).first - (__int128)lo * k;
}
