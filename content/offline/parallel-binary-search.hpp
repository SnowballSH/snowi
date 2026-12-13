/**
 * Title: Parallel binary search
 * Description: For each query `i`, finds the fewest updates `t`
 *   (from `0..T`) after which `pred(i)` holds, or `T + 1` if it
 *   never does.
 * Precondition: `pred(i)` is monotone: once true, it stays true as
 *   more updates are applied. `reset()` restores the state before
 *   any update, `apply(t)` applies update `t` (`0 <= t < T`), and
 *   `pred(i)` only reads the state.
 * Time: $ceil(log_2(T + 2))$ rounds, each with one `reset`, $T$
 *   calls of `apply`, one `pred` per unfinished query and
 *   $O(T + Q)$ extra work.
 * Interface:
 *   `vi parallel_bs(int T, int Q, reset, apply, pred)` takes the
 *     number of updates `T` (numbered `0..T-1`) and of queries `Q`
 *     (numbered `0..Q-1`) and returns `res` with `Q` entries.
 *     `res[i]` is the smallest `t` in `0..T` such that `pred(i)` is
 *     true when exactly the updates `0, ..., t - 1` have been applied:
 *     0 if it is true before any update, and `T + 1` if it is still
 *     false after all `T`. For `1 <= res[i] <= T` the update that
 *     made it true is number `res[i] - 1`.
 *   `void reset()` puts your structure back into the state with no
 *     update applied. It is called once per round.
 *   `void apply(int t)` applies update `t`. In every round it is
 *     called for `t = 0, 1, ..., T - 1` in this order.
 *   `bool pred(int i)` tells whether query `i` is satisfied by the
 *     current state, without changing it. It is called at most once
 *     per round for each `i`.
 *   When the function returns, your structure holds all `T` updates
 *     (if `Q >= 1`).
 * Usage:
 *   // ds/fenwick; update t: a[p[t]] += w[t] with w[t] >= 0
 *   Fenwick fw(n);
 *   vi res = parallel_bs(T, Q, [&] { fw = Fenwick(n); },
 *       [&](int t) { fw.add(p[t], w[t]); },
 *       [&](int i) { return fw.query(r[i]) >= need[i]; });
 * Tweak: Over values (k-th smallest of `a[l, r)`): sort the
 *   positions by value, update `t` marks the `t`-th of them, and
 *   `pred(i)` is "at least `k` marks in `[l, r)`"; the answer is
 *   `a` at the `res[i] - 1`-th sorted position. DSU state (first
 *   edge prefix joining `u` and `v`): `reset` makes a fresh DSU,
 *   `apply(t)` joins edge `t`. Faster rounds: stop applying after
 *   the largest midpoint.
 * Example:
 *   vi w = {2, 0, 3}, need = {0, 1, 5, 6};
 *   int s = 0; // the state: the sum of the applied w[t]
 *   vi res = parallel_bs(3, 4, [&] { s = 0; },
 *       [&](int t) { s += w[t]; },
 *       [&](int i) { return s >= need[i]; });
 *   // res = {0, 1, 3, 4}: need 0 holds at once, need 1 after
 *   // update 0, need 5 after all three, need 6 never (T + 1)
 *   // METEORS (POI 2011), using ds/fenwick. Read m sectors,
 *   // Q states and T showers. Sector j belongs to state own[j].
 *   // Shower t adds x[t] >= 0 to sectors l[t] through r[t],
 *   // wrapping if l[t] > r[t]. Use zero-based indices. Find
 *   // when each state i collects at least need[i].
 *   vector<vi> sec(Q);
 *   rep(j, 0, m) sec[own[j]].push_back(j);
 *   Fenwick fw(m); // differences: value of j is query(j + 1)
 *   vi day = parallel_bs(T, Q, [&] { fw = Fenwick(m); },
 *       [&](int t) {
 *         fw.add(l[t], x[t]), fw.add(r[t] + 1, -x[t]);
 *         if (l[t] > r[t]) fw.add(0, x[t]); // wraps around
 *       },
 *       [&](int i) {
 *         ll s = 0; // stop early: the full sum can overflow
 *         for (int j : sec[i])
 *           if ((s += fw.query(j + 1)) >= need[i]) break;
 *         return s >= need[i];
 *       });
 *   // day[i] = T + 1: "NIE"; else shower number day[i] (1-based)
 * Notes: Think of it for "for each query, the first day (edge,
 *   update) after which ..." when one check needs the state after
 *   `t` updates and rebuilding it per query is too slow; also for
 *   "the smallest value `v` such that ..." with values sorted into
 *   updates. A round costs one sweep, so the total is
 *   $O((T + Q) log T)$ structure operations: about 18 rounds for
 *   $T = 2 dot 10^5$. Allow both "already true" (0, which is why
 *   `lo` starts at $-1$) and "never" ($T + 1$). Negative updates
 *   break monotonicity. The recursive form ("overall binary
 *   search") splits the queries and the updates at the middle
 *   value together; it needs no `reset`, only an undo or
 *   subtracting what the left half gave. Online alternatives: a
 *   Kruskal reconstruction tree (DSU), a persistent segment tree
 *   or wavelet matrix (k-th smallest).
 * Source: UCup S4-S5 Training Packet 14; POI 2011 Meteors.
 * Status: stress-tested against brute force; rounds bounded
 */
#pragma once

template<class Reset, class Apply, class Pred> vi
parallel_bs(int T, int Q, Reset reset, Apply apply, Pred pred) {
  vi lo(Q, -1), hi(Q, T + 1); // answer in (lo, hi]
  while (1) {
    vector<vi> at(T + 1);
    bool more = false;
    rep(i, 0, Q)
      if (hi[i] - lo[i] > 1) {
        at[(lo[i] + hi[i]) / 2].push_back(i);
        more = true;
      }
    if (!more) return hi;
    reset();
    rep(t, 0, T + 1) {
      for (int i : at[t]) (pred(i) ? hi : lo)[i] = t;
      if (t < T) apply(t);
    }
  }
}
