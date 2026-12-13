/**
 * Title: Union-find (DSU)
 * Description: Disjoint sets with union by size and path
 *   compression. `e[x]` is the parent of `x`, or minus the size of
 *   its set when `x` is a root.
 * Precondition: Elements are `0..n-1`.
 * Time: $O(alpha(n))$ amortized per operation.
 * Interface:
 *   `DSU d(n)` starts with the `n` one-element sets `{0}`, ...,
 *     `{n-1}`.
 *   `d.find(x)` returns the representative of `x`'s set: one fixed
 *     member, the same for every element of the set until the set
 *     is joined to another.
 *   `d.join(a, b)` merges the sets of `a` and `b`. It returns
 *     true if they were different sets, and false, changing nothing,
 *     if `a` and `b` were already together. The representative of
 *     the larger set stays; on equal sizes, the one of `a`'s set.
 *   `d.same(a, b)` is true iff `a` and `b` are in one set. `d.size(x)`
 *     is the number of elements in `x`'s set.
 *   `d.e[x]` is the parent of `x`, or minus the size of the set when
 *     `x` is a representative.
 * Usage:
 *   DSU d(n);
 *   d.join(a, b); // false if already in the same set
 *   d.same(a, b); d.find(a); d.size(a);
 * Example:
 *   DSU s(5);
 *   s.join(0, 1); s.join(3, 4); // true, true
 *   s.join(1, 0); // false
 *   s.join(1, 4); // true: {0, 1, 3, 4}
 *   // now s.e is {-4, 0, -1, 0, 3}
 *   s.find(4); // 0, and e[4] becomes 0 (compression)
 *   s.size(4); // 4
 *   // Kruskal: edges sorted by weight
 *   ll mst = 0;
 *   for (auto [w, u, v] : edges)
 *     if (d.join(u, v)) mst += w;
 * Notes: Think DSU when edges only get added and the questions
 *   are about connectivity, component sizes or counts: Kruskal,
 *   offline "delete edges" read backwards as additions, merging
 *   equal cells of a grid. For deletions in arbitrary order use
 *   the rollback version with offline divide and conquer over
 *   time. For parity or offset constraints ("x and y differ"),
 *   store the distance to the parent and add it up in `find`
 *   (weighted DSU), or use $2n$ nodes for "same/different".
 *   `find` recurses $O(log n)$ deep at most, since sets are joined
 *   by size.
 * Source: kactl UnionFind (CC0).
 * Status: stress-tested against brute force
 */
#pragma once

struct DSU {
  vi e;
  DSU(int n) : e(n, -1) {}
  int find(int x) { return e[x] < 0 ? x : e[x] = find(e[x]); }
  bool same(int a, int b) { return find(a) == find(b); }
  int size(int x) { return -e[find(x)]; }
  bool join(int a, int b) {
    a = find(a), b = find(b);
    if (a == b) return false;
    if (e[a] > e[b]) swap(a, b);
    e[a] += e[b], e[b] = a;
    return true;
  }
};
