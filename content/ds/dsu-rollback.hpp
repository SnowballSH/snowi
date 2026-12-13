/**
 * Title: Union-find with rollback
 * Description: Union by size without path compression, so every
 *   `join` can be undone. `time()` returns a checkpoint;
 *   `rollback(t)` undoes all joins made after checkpoint `t`.
 * Precondition: Elements are `0..n-1`. Rollbacks are nested: `t`
 *   comes from an earlier `time()` not yet rolled past.
 * Time: $O(log n)$ per `find`/`join`, $O(1)$ amortized per undone
 *   join.
 * Interface:
 *   `RollbackDSU d(n)` starts with the `n` sets `{0}`, ..., `{n-1}`.
 *   `d.find(x)`, `d.size(x)` and `d.join(a, b)` are those of the
 *     plain DSU: `join` returns true if it merged two sets and
 *     false, changing nothing, otherwise. There is no `same`; compare
 *     `find(a) == find(b)`.
 *   `d.time()` returns a checkpoint for the current state: 0 at the
 *     start, and 2 larger after each join that merged.
 *   `d.rollback(t)` restores the state in which `time()` returned
 *     `t`, undoing every join made since. Needs `t <= time()`;
 *     checkpoints larger than `t` can no longer be used.
 *   `d.e[x]` is the parent of `x`, or minus the size of the set when
 *     `x` is a representative. `d.st` lists the overwritten entries
 *     as `(index, old value)`, two for each join.
 * Usage:
 *   RollbackDSU d(n);
 *   int t = d.time();
 *   d.join(a, b); d.find(a); d.size(a);
 *   d.rollback(t); // a and b are separate again
 * Tweak: Components: `n - time() / 2` (a join pushes two entries).
 *   Other state (a parity bit, per-set sums) needs its own stack:
 *   push once per `join`, pop back to size `t / 2` in `rollback`.
 * Example:
 *   RollbackDSU r(4);
 *   r.join(0, 1);
 *   int t0 = r.time();          // 2
 *   r.join(2, 3); r.join(1, 3); // one set, r.time() is 6
 *   r.rollback(t0);             // {0, 1}, {2}, {3} again
 *   // Offline dynamic connectivity: an edge alive during [l, r)
 *   // is stored in O(log q) nodes at[v] of a segment tree over
 *   // query times; each leaf answers its query.
 *   void dfs(int v, int lo, int hi) {
 *     int t = d.time();
 *     for (auto [a, b] : at[v]) d.join(a, b);
 *     if (hi - lo == 1) answer(lo);
 *     else {
 *       int mid = (lo + hi) / 2;
 *       dfs(2 * v, lo, mid), dfs(2 * v + 1, mid, hi);
 *     }
 *     d.rollback(t);
 *   }
 * Notes: Use it whenever a search or divide and conquer must undo
 *   unions: offline dynamic connectivity (segment tree over time),
 *   Mo's algorithm with rollback, or trying an edge set and then
 *   restoring. No path compression: it would make undo expensive,
 *   and union by size alone keeps depth at most $log_2 n$.
 * Source: kactl RollbackUF (CC0).
 * Status: stress-tested against brute force
 */
#pragma once

struct RollbackDSU {
  vi e;
  vector<pii> st; // (index, old value)
  RollbackDSU(int n) : e(n, -1) {}
  int find(int x) { return e[x] < 0 ? x : find(e[x]); }
  int size(int x) { return -e[find(x)]; }
  int time() { return sz(st); }
  void rollback(int t) {
    for (int i = time(); i-- > t;)
      e[st[i].first] = st[i].second;
    st.resize(t);
  }
  bool join(int a, int b) {
    a = find(a), b = find(b);
    if (a == b) return false;
    if (e[a] > e[b]) swap(a, b);
    st.push_back({a, e[a]}), st.push_back({b, e[b]});
    e[a] += e[b], e[b] = a;
    return true;
  }
};
