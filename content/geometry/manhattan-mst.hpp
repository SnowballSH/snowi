/**
 * Title: Manhattan MST
 * Description: Returns at most $4n$ edges `{w, i, j}`, with `w` the
 *   distance $|x_i - x_j| + |y_i - y_j|$, that contain a minimum
 *   spanning tree of the complete graph on the points: run Kruskal
 *   on them.
 * Precondition: `P<ll>`; equal points are allowed (distance 0).
 * Time: $O(n log n)$.
 * Interface:
 *   `manhattan_mst(ps)` returns a `vector<array<ll, 3>>` of candidate
 *     edges `{w, i, j}`: `i != j` are 0-based indices into `ps` and $w
 *     = |x_i - x_j| + |y_i - y_j|$. The list is unsorted, may hold the
 *     same pair more than once, and is empty for fewer than two points.
 *     Some minimum spanning tree of the complete graph uses only these
 *     edges. `ps` is not changed.
 * Usage:
 *   auto e = manhattan_mst(pts);
 *   sort(all(e)); // then Kruskal with a DSU
 * Tweak: Chebyshev distance $max(|Delta x|, |Delta y|)$: use the
 *   points $(x + y, x - y)$ and halve the weights.
 * Example:
 *   // Weight of the MST, with an inline DSU.
 *   auto e = manhattan_mst(pts); // pts: vector<P<ll>>
 *   sort(all(e));
 *   vi par(sz(pts));
 *   iota(all(par), 0);
 *   auto find = [&](int v) {
 *     while (par[v] != v) v = par[v] = par[par[v]];
 *     return v;
 *   };
 *   ll total = 0;
 *   for (auto [w, i, j] : e) {
 *     int a = find(i), b = find(j);
 *     if (a != b) par[a] = b, total += w; // tree edge i - j
 *   }
 * Notes: Each point is joined to its nearest point in four of the
 *   eight octants, one of each opposite pair: if an MST edge leaves
 *   $p$ into octant $O$, it enters $q$ from the opposite octant, and
 *   among the points of one octant of $q$ the nearest one is at
 *   least as close to every other point of that octant, so only
 *   nearest neighbours are needed. Each sweep keeps the points that
 *   have not found their partner yet, keyed by $-y$.
 * Source: kactl ManhattanMST (CC0).
 * Status: stress-tested against brute force
 */
#pragma once
#include "point.hpp"

vector<array<ll, 3>> manhattan_mst(vector<P<ll>> ps) {
  vi id(sz(ps));
  iota(all(id), 0);
  vector<array<ll, 3>> edges;
  rep(k, 0, 4) {
    sort(all(id), [&](int i, int j) {
      return ps[i].x + ps[i].y < ps[j].x + ps[j].y;
    });
    map<ll, int> sweep; // -y -> point without a partner yet
    for (int i : id) {
      for (auto it = sweep.lower_bound(-ps[i].y);
           it != sweep.end(); sweep.erase(it++)) {
        int j = it->second;
        P<ll> d = ps[i] - ps[j];
        if (d.y > d.x) break;
        edges.push_back({d.y + d.x, i, j});
      }
      sweep[-ps[i].y] = i;
    }
    for (P<ll>& p : ps)
      if (k & 1) p.x = -p.x;
      else swap(p.x, p.y);
  }
  return edges;
}
