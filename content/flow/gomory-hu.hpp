/**
 * Title: Gomory-Hu tree
 * Description: Builds a tree on the same vertices such that the
 *   minimum cut between any `u` and `v` equals the lightest edge
 *   on their tree path; removing that edge splits the vertices
 *   into the two sides of such a cut. Returns `n - 1` edges
 *   `{u, v, w}`.
 * Precondition: Undirected edges `{u, v, c}`, 0-indexed,
 *   `c >= 0`; parallel edges and self-loops are fine. The same
 *   overflow bounds as `flow/dinic`.
 * Time: $n - 1$ max flows; a random graph with $n = 1000$,
 *   $m = 10^4$ takes about 0.2 s.
 * Interface:
 *   `vector<array<ll, 3>> gomory_hu(n, edges)` takes the vertex count
 *     and `edges` as `vector<array<ll, 3>>`, one `{u, v, c}` per
 *     undirected edge of capacity `c`. Returns `tree` with `n - 1`
 *     entries (none for `n <= 1`): `tree[v - 1] = {v, p, w}` for
 *     `v = 1..n-1` is the tree edge from `v` to its parent `p` in the
 *     tree rooted at 0, and `w` is the minimum cut between `v` and `p`
 *     in the graph. For any `u != v` the minimum cut between them is
 *     the smallest `w` on the tree path from `u` to `v`, 0 if the graph
 *     does not connect them. Deleting the tree edge `{v, p, w}` leaves
 *     two components; the graph edges between them weigh `w` in total.
 * Usage:
 *   vector<array<ll, 3>> edges; // {u, v, capacity}
 *   auto tree = gomory_hu(n, edges); // {u, v, min cut}
 * Tweak: The tree is rooted at 0: `tree[v - 1]` holds `v`, its
 *   parent and the cut, ready for binary lifting of path minima.
 * Uses: flow/dinic
 * Example:
 *   // The figure: a square 0-1-2-3 with the diagonal 1-3.
 *   vector<array<ll, 3>> edges{{0, 1, 3}, {1, 2, 2}, {2, 3, 4},
 *       {3, 0, 1}, {1, 3, 1}};
 *   auto tree = gomory_hu(4, edges);
 *   // {1, 0, 4}, {2, 1, 4}, {3, 2, 6}: the path 0 - 1 - 2 - 3.
 *   // Min cut between 1 and 3: min(4, 6) = 4. Deleting {2, 1, 4}
 *   // gives the sides {0, 1} and {2, 3}: 2 + 1 + 1 = 4.
 *   // Sum of the minimum cut over all pairs: join tree edges
 *   // heaviest first; joining sets of sizes a and b gives a * b
 *   // pairs whose minimum cut is that edge (ds/dsu).
 *   sort(all(tree), [](auto& x, auto& y) { return x[2] > y[2]; });
 *   DSU dsu(n);
 *   ll total = 0;
 *   for (auto [u, v, c] : tree)
 *     total += c * dsu.size(u) * dsu.size(v), dsu.join(u, v);
 *   // total = 26 for the square
 * Notes: Gusfield's method: no graph contraction, each step one
 *   max flow on the original graph between `s` and its current
 *   tree parent. Answers all $binom(n, 2)$ pairwise min cuts,
 *   that is max flows (with unit capacities: numbers of
 *   edge-disjoint paths), with $n - 1$ flows; the lightest tree
 *   edge is the global minimum cut. Cues: "for every pair", "$q$
 *   queries of the min cut between $u$ and $v$", "sum or count
 *   of pairs by connectivity", $n <= 3000$ (about 1 s for
 *   $m = 4500$). Undirected only: directed graphs have no such
 *   tree. Queries: min on a tree path (binary lifting) or the
 *   DSU order above, offline.
 * Source: Gomory and Hu (1961); Gusfield (1990), "Very simple
 *   methods for all pairs network flow analysis".
 * Status: stress-tested against cut enumeration and pairwise flows
 */
#pragma once
#include "dinic.hpp"

auto gomory_hu(int n, const vector<array<ll, 3>>& edges) {
  Dinic d(n);
  for (auto [u, v, c] : edges) d.add_edge(u, v, c, c);
  vi par(n);
  vector<ll> cut(n);
  rep(s, 1, n) {
    for (auto& adj : d.g)
      for (auto& x : adj) x.cap = x.orig;
    int t = par[s];
    cut[s] = d.max_flow(s, t);
    rep(i, 0, n)
      if (i != s && par[i] == t && d.source_side(i)) par[i] = s;
    if (d.source_side(par[t]))
      par[s] = par[t], par[t] = s, swap(cut[s], cut[t]);
  }
  vector<array<ll, 3>> tree;
  rep(v, 1, n) tree.push_back({v, par[v], cut[v]});
  return tree;
}
