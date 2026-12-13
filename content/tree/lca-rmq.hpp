/**
 * Title: LCA by Euler tour and RMQ
 * Description: Lowest common ancestor and distance in $O(1)$ per
 *   query after an $O(n log n)$ build: a sparse table of minima over
 *   a DFS preorder. It has the same `depth`, `tin` and `order`
 *   (`order[tin[v]] = v`) as tree/lca, and `par`, which is -1 at the
 *   root (tree/lca has `up[0]` instead, which maps the root to
 *   itself).
 * Precondition: `adj` holds both directions of the $n - 1$ edges of
 *   a tree on vertices `0..n-1`, $n >= 1$.
 * Time: $O(n log n)$ time and memory to build (iterative), $O(1)$
 *   per query.
 * Interface:
 *   `RmqLCA lc(adj, root)` roots the tree at `root` (0 if left out).
 *     `adj[v]` lists the neighbours of `v`; vertices are `0..n-1`.
 *   `lc.lca(u, v)` returns the deepest vertex that is an ancestor
 *     of both, where a vertex is its own ancestor: `u` if `u == v`
 *     or `u` is an ancestor of `v`.
 *   `lc.dist(u, v)` returns the number of edges on the path from
 *     `u` to `v`, 0 if `u == v`.
 *   `lc.depth[v]` is the number of edges from the root to `v`.
 *   `lc.par[v]` is the parent of `v`, and -1 for the root.
 *   `lc.tin[v]` is the index of `v` in a DFS preorder (the root
 *     has 0), and `lc.order[i]` is the vertex with index `i`. The
 *     subtree of `v` is `order[tin[v] .. tin[v] + size)` for its
 *     `size` vertices; its proper ancestors have smaller `tin`.
 *   `lc.rmq` is the ds/sparse-table behind `lca`, with $n - 1$
 *     entries: `t[i] = tin[par[order[i + 1]]]`. For `u != v`,
 *     `lca(u, v) = order[m]` with `m` the minimum of `t[a .. b)`,
 *     `a` and `b` the smaller and larger of `tin[u]`, `tin[v]`.
 * Usage:
 *   RmqLCA lc(adj); // rooted at 0; RmqLCA lc(adj, root)
 *   lc.lca(u, v); lc.dist(u, v); lc.depth[v];
 * Tweak: Weighted distance: keep the weighted depth `wd` beside
 *   `depth` and return `wd[u] + wd[v] - 2 * wd[lca(u, v)]`.
 * Example:
 *   // Steiner tree: edges needed to connect a set of vertices
 *   // = half the closed tour through them in preorder.
 *   sort(all(s), [&](int a, int b) {
 *     return lc.tin[a] < lc.tin[b];
 *   });
 *   ll edges = 0;
 *   rep(i, 0, sz(s)) edges += lc.dist(s[i], s[(i + 1) % sz(s)]);
 *   edges /= 2;
 * Notes: Prefer it over binary lifting when queries dominate
 *   ($10^6$ LCA or distance queries) or inside another loop (virtual
 *   trees, sorting by distance). It answers only LCA and distance;
 *   for k-th ancestors and `jump` use tree/lca. The table has
 *   $n - 1$ entries, half the classic $2n - 1$ tour of depths: the
 *   vertices at preorder positions `a + 1` to `b` all lie strictly
 *   below the LCA and one of them is its child, so the smallest
 *   `tin` of a parent among them is the LCA's. Memory is
 *   $n log_2 n$ ints: 80 MB at $n = 10^6$.
 * Source: kactl LCA (CC0), made iterative.
 * Status: stress-tested against naive parent walking
 */
#pragma once
#include "../ds/sparse-table.hpp"

struct RmqLCA {
  vi par, depth, tin, order;
  SparseTable<int> rmq;
  RmqLCA(const vector<vi>& adj, int root = 0)
      : par(sz(adj), -1), depth(sz(adj)), tin(sz(adj)),
        rmq(tour(adj, root)) {}
  vi tour(const vector<vi>& adj, int root) {
    vi st{root}, top;
    while (sz(st)) {
      int u = st.back();
      st.pop_back();
      if (u != root) top.push_back(tin[par[u]]);
      tin[u] = sz(order), order.push_back(u);
      for (int v : adj[u])
        if (v != par[u])
          par[v] = u, depth[v] = depth[u] + 1, st.push_back(v);
    }
    return top;
  }
  int lca(int u, int v) {
    if (u == v) return u;
    auto [a, b] = minmax(tin[u], tin[v]);
    return order[rmq.query(a, b)];
  }
  int dist(int u, int v) {
    return depth[u] + depth[v] - 2 * depth[lca(u, v)];
  }
};
