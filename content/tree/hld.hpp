/**
 * Title: Heavy-light decomposition
 * Description: `pos[v]` is the index of `v` in a DFS order, heavy
 *   child (largest subtree) first, so chains (top `head[v]`) and
 *   subtrees, `[pos[v], pos[v] + size[v])`, are ranges of
 *   positions. `path(u, v)` returns half-open ranges covering the
 *   path, listed from `u` to `v`; within each range from `u` up to
 *   the LCA the path runs right to left. `edges = true` leaves
 *   out the LCA (edge values). `climb(x, w, keep)` returns the
 *   upward ranges from `x` to its ancestor `w`, with `w` only if
 *   `keep`. Also `par` (-1 at the root), `depth`, `heavy` (-1 at
 *   leaves).
 * Precondition: `adj` holds both directions of the $n - 1$ edges of
 *   a tree on vertices `0..n-1`, $n >= 1$.
 * Time: $O(n)$ build (iterative); `path` and `lca` take
 *   $O(log n)$.
 * Interface:
 *   `HLD h(adj, root)` roots the tree at `root` (0 if left out).
 *     `adj[v]` lists the neighbours of `v`; vertices are `0..n-1`.
 *   `h.pos[v]` is the position of `v`, from 0 (the root) to `n - 1`.
 *     Keep the value of `v` at index `pos[v]` of your segment tree.
 *     A chain takes consecutive positions, its top first.
 *   `h.path(u, v, edges)` returns a `vector<pii>` of ranges `{l, r}`,
 *     each meaning the positions `[l, r)`. Together they hold every
 *     vertex of the path exactly once, `u` and `v` included; for
 *     `u == v` that is the one range `[pos[u], pos[u] + 1)`. First
 *     come the ranges that go up from `u` to the LCA: inside each,
 *     the path runs from position `r - 1` down to `l`. Then come
 *     the ranges that go down to `v`: inside each, the path runs
 *     from `l` up to `r - 1`. A sum, a maximum or a range update
 *     can ignore the order. With `edges = true` (default `false`)
 *     the LCA is left out, which leaves the lower endpoints of the
 *     path's edges, and nothing for `u == v`.
 *   `h.climb(x, w, keep)` returns the ranges of the path from `x` up
 *     to `w`, which must be `x` or an ancestor of `x`. They are
 *     listed from `x` upwards and each runs from `r - 1` down to
 *     `l`. `w` is included only if `keep`.
 *   `h.subtree(v)` returns `{l, r}`: the positions `[l, r)` with
 *     `l = pos[v]` and `r = pos[v] + size[v]` hold exactly `v` and
 *     its descendants.
 *   `h.lca(u, v)` returns the lowest common ancestor; `u` if
 *     `u == v`.
 *   `h.head[v]` is the top vertex (nearest the root) of `v`'s chain.
 *   `h.heavy[v]` is the child of `v` with the largest subtree, at
 *     position `pos[v] + 1`, and -1 if `v` is a leaf.
 *   `h.par[v]` is the parent of `v` (-1 for the root), `h.depth[v]`
 *     the number of edges from the root, and `h.size[v]` the number
 *     of vertices in the subtree of `v`, itself included.
 * Usage:
 *   HLD h(adj); // rooted at 0; HLD h(adj, root)
 *   vector<ll> b(n); // ds/segtree (sum) over positions
 *   rep(v, 0, n) b[h.pos[v]] = a[v];
 *   SegTree st(b); // point update: st.set(h.pos[v], x)
 *   ll s = 0; // path sum
 *   for (auto [l, r] : h.path(u, v)) s += st.query(l, r);
 *   auto [l, r] = h.subtree(v); // st.query(l, r)
 *   // ds/lazy-segtree lz: add x to every vertex on a path
 *   for (auto [l, r] : h.path(u, v)) lz.apply(l, r, x);
 * Tweak: Edge values: put the value of edge `(par[v], v)` at
 *   `pos[v]` and pass `edges = true`; the subtree's edges are then
 *   `[pos[v] + 1, pos[v] + size[v])`. Non-commutative `op`: with
 *   `w = lca(u, v)`, fold `path(u, w)` with `op` reversed, then
 *   `path(w, v, true)` as is.
 * Example:
 *   // Non-commutative: compose maps y -> b y + c along u -> v.
 *   struct M { ll b, c; };
 *   M then(M f, M g) { // f, then g
 *     return {g.b * f.b % MOD, (g.b * f.c + g.c) % MOD};
 *   }
 *   // In ds/segtree, nodes fold both ways (r: right to left):
 *   struct T { M f, r; };
 *   static constexpr T e{{1, 0}, {1, 0}};
 *   T op(T a, T b) { return {then(a.f, b.f), then(b.r, a.r)}; }
 *   // The leaf at pos[x] is {m, m} for the map m of vertex x.
 *   int w = h.lca(u, v);
 *   M f{1, 0};
 *   for (auto [l, r] : h.path(u, w))
 *     f = then(f, st.query(l, r).r);
 *   for (auto [l, r] : h.path(w, v, true))
 *     f = then(f, st.query(l, r).f);
 *   // (f.b * y + f.c) % MOD applies f_u first, f_v last
 * Notes: Order matters only for non-commutative operations.
 *   Positions grow downward along a chain, so `path(u, v)` is
 *   `climb(u, w)` (each range walked right to left) followed by
 *   `climb(v, w)` reversed (walked left to right), `w = lca(u, v)`.
 *   Hence the Example's split: `path(u, w)` is all upward,
 *   `path(w, v, true)` all downward without `w`. A second tree
 *   with `op`'s arguments swapped (a renamed copy of the struct)
 *   also works, but needs every update twice. Cues: "change the
 *   values on the path from `u` to `v`", "sum or max on a path
 *   with updates", "add to a subtree, query a path". Only subtree
 *   queries: plain DFS order suffices. Static values with path
 *   sums: prefix sums from the root and an LCA are simpler. A root
 *   path crosses at most $log_2 n$ light edges, so any path crosses
 *   at most $2 log_2 n$, and with a segment tree a path query costs
 *   $O(log^2 n)$. Subtree of `v` when the root moves to `r`: if `r`
 *   is a proper descendant of `v`, it is everything outside the
 *   subtree of `v`'s child `c` towards `r` (climb from `r`: `c` is
 *   the last head below `v`, or `heavy[v]` once on `v`'s chain).
 * Source: kactl HLD (CC0); maspy's library (CC0).
 * Status: stress-tested against explicit path enumeration
 */
#pragma once

struct HLD {
  vi par, heavy, head, pos, depth, size;
  HLD(const vector<vi>& adj, int root = 0) {
    int n = sz(adj), t = 0;
    par = heavy = vi(n, -1), head = pos = depth = vi(n);
    size = vi(n, 1);
    vi q{root}; // BFS order
    rep(i, 0, sz(q)) {
      int u = q[i];
      for (int v : adj[u])
        if (v != par[u])
          par[v] = u, depth[v] = depth[u] + 1, q.push_back(v);
    }
    for (int i = n; --i;) {
      int v = q[i], p = par[v];
      size[p] += size[v];
      if (heavy[p] < 0 || size[v] > size[heavy[p]])
        heavy[p] = v;
    }
    vi st{root};
    head[root] = root;
    while (sz(st)) {
      int v = st.back();
      st.pop_back();
      pos[v] = t++;
      for (int c : adj[v])
        if (c != par[v] && c != heavy[v])
          head[c] = c, st.push_back(c);
      if (heavy[v] >= 0)
        head[heavy[v]] = head[v], st.push_back(heavy[v]);
    }
  }
  vector<pii> path(int u, int v, bool edges = false) {
    int w = lca(u, v);
    vector<pii> a = climb(u, w, !edges), b = climb(v, w, false);
    a.insert(a.end(), b.rbegin(), b.rend());
    return a;
  }
  vector<pii> climb(int x, int w, bool keep) { // to ancestor w
    vector<pii> out;
    for (; head[x] != head[w]; x = par[head[x]])
      out.push_back({pos[head[x]], pos[x] + 1});
    if (x != w || keep)
      out.push_back({pos[w] + !keep, pos[x] + 1});
    return out;
  }
  pii subtree(int v) { return {pos[v], pos[v] + size[v]}; }
  int lca(int u, int v) {
    for (; head[u] != head[v]; v = par[head[v]])
      if (depth[head[u]] > depth[head[v]]) swap(u, v);
    return depth[u] < depth[v] ? u : v;
  }
};
