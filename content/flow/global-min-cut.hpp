/**
 * Title: Global minimum cut
 * Description: Stoer-Wagner: the cheapest way to split an
 *   undirected weighted graph into two non-empty parts. Returns
 *   the cut weight and the vertices of one part.
 * Precondition: Adjacency matrix with `w[u][v] = w[v][u] >= 0`
 *   (sum parallel edges; the diagonal is ignored), $n >= 2$.
 *   The edge weights sum to less than $2^63$.
 * Time: $O(n^3)$; about 0.5 s for $n = 1000$.
 * Interface:
 *   `pair<ll, vi> global_min_cut(w)` takes the `n x n` matrix `w` as
 *     `vector<vector<ll>>` by value, so the caller's matrix is not
 *     changed; `w[u][v]` is the total weight of the edges between `u`
 *     and `v`, 0 for none. Returns `{cut, side}`: `side` lists the
 *     vertices of a set $S$, in no particular order, with
 *     `1 <= sz(side) <= n - 1`, and `cut` is the sum of `w[u][v]` over
 *     `u` in $S$ and `v` outside it, the smallest over all such sets.
 *     `cut` is 0 when the graph is not connected. `n <= 1` gives
 *     `{LLONG_MAX, {}}`.
 * Usage:
 *   vector<vector<ll>> w(n, vector<ll>(n));
 *   w[u][v] += c, w[v][u] += c;
 *   auto [cut, side] = global_min_cut(w);
 * Tweak: Real weights: `double` for `ll`, `INFINITY` for
 *   `LLONG_MAX`. Sparse graphs: adjacency lists and a max-heap of
 *   `key` (lazy deletion) give $O(n m log n)$.
 * Example:
 *   // The figure: two triangles joined by an edge of weight 1.
 *   vector<array<int, 3>> es{{0, 1, 3}, {1, 2, 3}, {2, 0, 3},
 *       {2, 3, 1}, {3, 4, 2}, {4, 5, 2}, {5, 3, 2}};
 *   vector<vector<ll>> w(6, vector<ll>(6));
 *   for (auto [u, v, c] : es) w[u][v] += c, w[v][u] += c;
 *   auto [cut, side] = global_min_cut(w);
 *   // cut = 1, side = {3, 5, 4} (it could also be {0, 1, 2})
 *   // Fewest roads to close so that the towns fall apart, and
 *   // the towns on one side (edge connectivity).
 *   vector<vector<ll>> r(n, vector<ll>(n));
 *   for (auto [a, b] : roads) r[a][b]++, r[b][a]++;
 *   auto [k, part] = global_min_cut(r); // k = 0: disconnected
 * Notes: Each phase adds vertices one by one, always the one
 *   most tightly connected to those already added; the last
 *   one, $t$, is separated from the one before, $s$, by exactly
 *   its `key`, which is a minimum $s$-$t$ cut. Then $s$ and $t$
 *   merge. Cues: "disconnect the graph" with no $s$ and $t$
 *   given, "fewest edges whose removal splits the network",
 *   "split into two non-empty groups, minimizing the weight
 *   between them". The same value is the minimum over $t$ of
 *   the $s$-$t$ max flow for any fixed $s$ ($n - 1$ flows), and
 *   the lightest edge of a Gomory-Hu tree. Directed graphs have
 *   no Stoer-Wagner: take the minimum of the flows from a fixed
 *   $s$ to every $t$ and back, $2(n - 1)$ flows. To count or
 *   list every global minimum cut: see All minimum cuts in the
 *   modelling note.
 * Source: Stoer and Wagner (1997); kactl GlobalMinCut (CC0).
 * Status: stress-tested against enumeration of all cuts
 */
#pragma once

pair<ll, vi> global_min_cut(vector<vector<ll>> w) {
  int n = sz(w);
  pair<ll, vi> best{LLONG_MAX, {}};
  vector<vi> group(n); // original vertices merged into v
  rep(v, 0, n) group[v] = {v}, w[v][v] = 0;
  vi alive(n);
  iota(all(alive), 0);
  while (sz(alive) > 1) {
    vector<ll> key(n);
    vi rest = alive;
    int s = -1, t = -1;
    ll cut = 0;
    while (sz(rest)) {
      int i = 0;
      rep(j, 1, sz(rest))
        if (key[rest[j]] > key[rest[i]]) i = j;
      s = t, t = rest[i], cut = key[t];
      rest[i] = rest.back(), rest.pop_back();
      for (int v : rest) key[v] += w[t][v];
    }
    if (cut < best.first) best = {cut, group[t]};
    group[s].insert(group[s].end(), all(group[t]));
    for (int v : alive) w[s][v] += w[t][v], w[v][s] = w[s][v];
    alive.erase(find(all(alive), t));
  }
  return best;
}
