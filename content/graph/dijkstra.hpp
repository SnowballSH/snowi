/**
 * Title: Dijkstra
 * Description: Shortest paths from a set of sources in a graph with
 *   non-negative weights. `dist[v]` is `LLONG_MAX` if `v` cannot be
 *   reached; `par[v]` is the vertex before `v` on a shortest path
 *   (-1 for sources and unreachable vertices). `path(t)` lists a
 *   shortest path from a source to `t`, empty if unreachable.
 * Precondition: Vertices are 0-indexed. `adj[u]` holds pairs
 *   `(v, w)` for outgoing edges with nonnegative `ll` weights.
 *   Finite shortest distances must be below `LLONG_MAX`.
 * Time: $O(n + (m + s) log(m + s + 1))$ for $s$ source entries.
 * Interface:
 *   `Dijkstra dj(adj, srcs)` runs it. `adj[u]` is any container of `{v, w}`
 *     pairs, one per edge `u -> v` of weight `w >= 0`; add both directions
 *     for an undirected edge. `srcs` is a `vi` of start vertices, all at
 *     distance 0 (repeats are fine).
 *   `dj.dist[v]` is the smallest total weight of a path from any source to
 *     `v`: 0 for a source, `LLONG_MAX` if no source reaches `v`.
 *   `dj.par[v]` is the vertex just before `v` on one such path, and -1 if `v`
 *     is a source or unreachable.
 *   `dj.path(t)` returns the vertices of that path in order, from its source
 *     to `t` inclusive: `{t}` if `t` is a source, an empty `vi` if `t` is
 *     unreachable.
 * Usage:
 *   vector<vector<pair<int, ll>>> adj(n);
 *   adj[u].push_back({v, w});
 *   Dijkstra dj(adj, {s}); // or several sources
 *   ll d = dj.dist[t]; vi p = dj.path(t);
 * Example:
 *   // Dijkstra on states (vertex, coupons used): a coupon halves
 *   // one edge's cost (rounding down), at most k coupons total.
 *   auto id = [&](int v, int c) { return v * (k + 1) + c; };
 *   vector<vector<pair<int, ll>>> g(n * (k + 1));
 *   for (auto [u, v, w] : edges) rep(c, 0, k + 1) {
 *     g[id(u, c)].push_back({id(v, c), w});
 *     if (c < k) g[id(u, c)].push_back({id(v, c + 1), w / 2});
 *   }
 *   Dijkstra dj(g, {id(s, 0)});
 *   ll best = LLONG_MAX;
 *   rep(c, 0, k + 1) best = min(best, dj.dist[id(t, c)]);
 * Notes: Think of it for "minimum total cost/time" with
 *   non-negative costs. Several starting points: pass them all as
 *   sources (multi-source), which also gives "distance to the
 *   nearest special vertex" for all vertices at once. For distances
 *   to one target, run from it on the reversed graph. Pair each
 *   vertex with its extra state (fuel, parity, coupons used, time
 *   modulo $k$) as in the example. With weights 0 and 1, use 0-1
 *   BFS in $O(n + m)$: push to the deque's front on weight 0
 *   and to its back on weight 1. Edge `(u, v, w)`
 *   lies on some shortest `s`-`t` walk iff
 *   $d_s (u) + w + d_t (v) = d_s (t)$ (run from `s` and, reversed,
 *   from `t`). Count shortest paths by DP over the tight edges
 *   ($d(u) + w = d(v)$) in topological order: increasing `dist` is
 *   one if all weights are positive, but 0-weight edges also need
 *   ties ordered along them (a 0-weight cycle gives infinitely many
 *   shortest walks). A negative edge breaks it silently: use
 *   Bellman-Ford or potentials (Johnson). Keep `dist` in `ll`.
 * Source: Classic; folklore contest implementation.
 * Status: stress-tested against Bellman-Ford style brute force
 */
#pragma once

struct Dijkstra {
  vector<ll> dist;
  vi par;
  template<class Adj> Dijkstra(const Adj& adj, const vi& srcs)
      : dist(sz(adj), LLONG_MAX), par(sz(adj), -1) {
    using P = pair<ll, int>;
    priority_queue<P, vector<P>, greater<P>> pq;
    for (int s : srcs) pq.push({dist[s] = 0, s});
    while (sz(pq)) {
      auto [d, u] = pq.top();
      pq.pop();
      if (d > dist[u]) continue;
      for (auto [v, w] : adj[u])
        if (d < dist[v] && w < dist[v] - d) // avoid overflow
          pq.push({dist[v] = d + w, v}), par[v] = u;
    }
  }
  vi path(int t) {
    vi p;
    if (dist[t] < LLONG_MAX)
      for (; t >= 0; t = par[t]) p.push_back(t);
    reverse(all(p));
    return p;
  }
};
