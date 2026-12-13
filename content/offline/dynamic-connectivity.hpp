/**
 * Title: Offline dynamic connectivity
 * Description: Edges are added and removed in time order, and
 *   `query()` marks a moment to ask about the graph. `solve` then
 *   calls `answer(i)` for the queries `i = 0, 1, ...` in order,
 *   each time with the rollback DSU `d` holding exactly the edges
 *   present at query `i`.
 * Precondition: Vertices `0..n-1`. `remove(u, v)` only while that
 *   edge is present; parallel edges and loops are fine. Call
 *   `solve` once, after all operations.
 * Time: $O(m log q log n)$ for $m$ added edges and $q$ queries,
 *   plus $O(m log m)$ for the map.
 * Interface:
 *   `DynConn dc(n)` starts with the vertices `0..n-1` and no edges.
 *   `void dc.add(int u, int v)` adds the undirected edge `u`-`v` now.
 *     `(u, v)` and `(v, u)` are the same edge; adding it again adds a
 *     parallel copy.
 *   `void dc.remove(int u, int v)` removes one copy of that edge now.
 *     A copy must be present, or the behaviour is undefined.
 *   `int dc.query()` records a query about the graph as it is now,
 *     with the edges added and not yet removed, and returns its index:
 *     0 for the first call, then 1, 2, ... Keep what you want to ask
 *     (a pair of vertices) in your own arrays under that index.
 *   `dc.solve(answer)` runs everything; call it once, after the last
 *     operation. It calls `answer(i)` once for every query, for
 *     `i = 0, 1, ...` in increasing order, and not at all if there
 *     was no query.
 *   `void answer(int i)` is yours. While it runs, `dc.d` is a
 *     `RollbackDSU` that has joined exactly the edges present at query
 *     `i`: read `dc.d.find(x)`, `dc.d.size(x)`, and
 *     `n - dc.d.time() / 2` for the number of components.
 *   Time is counted in queries: an edge added after `l` queries and
 *     removed after `r` queries (never: `r` is the total) is present
 *     for the queries `l, ..., r - 1` and is stored as `{l, r, u, v}`
 *     in `dc.ev`.
 * Usage:
 *   DynConn dc(n);
 *   dc.add(u, v); dc.remove(u, v); // in time order
 *   int i = dc.query(); // ask about the graph at this moment
 *   dc.solve([&](int i) {
 *     same[i] = dc.d.find(a[i]) == dc.d.find(b[i]);
 *     comps[i] = n - dc.d.time() / 2;
 *   });
 * Tweak: Bipartiteness, sums or counts per component: give the
 *   DSU that state, record it in
 *   `join` and restore it in `rollback`. Any structure with
 *   "insert" and "undo the last inserts" works instead of the DSU
 *   (XOR basis, knapsack array: save a copy per node of the segment
 *   tree over query times). Prune: once a node's edges decide all
 *   queries below it (an odd cycle), answer them there and do not
 *   descend.
 * Example:
 *   DynConn dc(4); // the figure
 *   vector<pii> out;
 *   dc.add(0, 1); dc.add(1, 2); dc.query();    // query 0
 *   dc.remove(0, 1); dc.add(2, 3); dc.query(); // query 1
 *   dc.query();                  // query 2: the same graph
 *   dc.remove(1, 2); dc.query(); // query 3
 *   dc.solve([&](int) { // {components, is 0 connected to 2?}
 *     auto& d = dc.d;
 *     out.push_back({4 - d.time() / 2, d.find(0) == d.find(2)});
 *   });
 *   // out = {{2, 1}, {2, 0}, {2, 0}, {3, 0}}
 *   // Ops "+ u v", "- u v" (1-indexed) and "?": print the number
 *   // of components at each "?".
 *   DynConn io(n);
 *   rep(t, 0, k) {
 *     char op;
 *     int u = 0, v = 0;
 *     cin >> op;
 *     if (op != '?') cin >> u >> v, u--, v--;
 *     if (op == '+') io.add(u, v);
 *     if (op == '-') io.remove(u, v);
 *     if (op == '?') io.query();
 *   }
 *   io.solve([&](int) { cout << n - io.d.time() / 2 << '\n'; });
 * Notes: Think of it when edges (or items) appear and disappear,
 *   everything is known in advance, and the structure can insert
 *   and undo but not delete: connectivity, bipartiteness (DSU with
 *   parity), sums or counts per component, XOR basis, knapsack.
 *   An edge is alive on the half-open range from its addition to
 *   its removal: a query between them sees it, one after the
 *   removal does not. Only deletions: reverse time, so that they
 *   become insertions into a plain DSU. Forced online (queries
 *   decoded with the last answer): this does not apply. Memory is
 *   $O(m log q)$ stored edges.
 * Source: Segment tree over time; kactl RollbackUF (CC0); UCup
 *   S4-S5 Training Packet 14.
 * Status: stress-tested against brute force
 */
#pragma once
#include "../ds/dsu-rollback.hpp"

struct DynConn {
  int q = 0; // queries so far
  RollbackDSU d;
  map<pii, vi> open; // edge -> start times of present copies
  vector<array<int, 4>> ev; // l, r, u, v: alive for [l, r)
  DynConn(int n) : d(n) {}
  void add(int u, int v) { open[minmax(u, v)].push_back(q); }
  void remove(int u, int v) {
    vi& s = open[minmax(u, v)];
    ev.push_back({s.back(), q, u, v}), s.pop_back();
  }
  int query() { return q++; }
  template<class Answer> void solve(Answer answer) {
    for (auto& [e, s] : open)
      for (int l : s) ev.push_back({l, q, e.first, e.second});
    int S = 1;
    while (S < q) S *= 2;
    vector<vector<pii>> at(2 * S);
    for (auto [l, r, u, v] : ev)
      for (l += S, r += S; l < r; l /= 2, r /= 2) {
        if (l & 1) at[l++].push_back({u, v});
        if (r & 1) at[--r].push_back({u, v});
      }
    auto dfs = [&](auto&& self, int x) -> void {
      int t = d.time();
      for (auto [u, v] : at[x]) d.join(u, v);
      if (x < S) self(self, 2 * x), self(self, 2 * x + 1);
      else if (x - S < q) answer(x - S);
      d.rollback(t);
    };
    dfs(dfs, 1);
  }
};
