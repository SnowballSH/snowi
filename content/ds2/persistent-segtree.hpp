/**
 * Title: Persistent segment tree
 * Description: Point updates and range sums with access to every
 *   version. Root 0 is the all-zero array. `add` creates a new
 *   version from any previous one.
 *   For subarray order statistics, build a histogram for each
 *   prefix. `kth` subtracts two histograms to find the value
 *   with zero-based rank `k` in the subarray.
 * Precondition: 0-indexed, half-open ranges, `n >= 1`. For `kth`,
 *   every count of `b` minus `a` is $>= 0$ and `0 <= k <` their
 *   total.
 * Time: $O(log n)$ per operation. Memory: each `add` creates at
 *   most $ceil(log_2 n) + 1$ nodes of 16 bytes.
 * Interface:
 *   `PersistentSegTree st(n)` starts with one version, number 0: an
 *     array of `n` zeros. A version is an `int` (the id of its root
 *     node). Store the ones you need, usually in a `vi`; no call
 *     ever changes an existing version.
 *   `st.add(x, i, delta)` returns a new root. Its array matches
 *     version `x` except that entry `i` increases by `delta`, which
 *     may be negative. Requires `0 <= i < n`.
 *   `st.query(x, l, r)` sums the values in `[l, r)` in version `x`.
 *     It returns 0 for `l >= r`.
 *   `st.kth(a, b, k)` returns the smallest index `i` where the
 *     prefix sum through `i` in version `b` exceeds the same sum
 *     in version `a` by more than `k`. If `k` is too large, it
 *     returns `n - 1`. For prefix histograms,
 *     pass the roots for lengths `l` and `r` to search `[l, r)`.
 *     The result is a compressed index. Map it back to the
 *     original value if you compressed the coordinates.
 *   `st.t[x]` is node `x`, with child ids `.l` and `.r` (0 for an
 *     all-zero subtree) and `.sum`. Descend two or more versions
 *     together, as `kth` does, for other walks.
 * Usage:
 *   PersistentSegTree st(n);
 *   int v1 = st.add(0, i, 5), v2 = st.add(v1, j, 3);
 *   ll s = st.query(v1, l, r); // sum of [l, r) in version v1
 *   int idx = st.kth(v1, v2, k); // k-th index, counts v2 - v1
 * Tweak: Point set: `add(v, i, x - query(v, i, i + 1))`. Max or
 *   min: set the new leaf and recompute the copied path from its
 *   children (`add`'s delta trick is only for sums). Near the
 *   memory limit call `t.reserve(nodes)` first.
 * Example:
 *   // k-th smallest (0-indexed) of a[l, r), values compressed.
 *   vector<ll> a{5, 1, 4, 1, 3, 9};
 *   vector<ll> vals = a; // becomes 1 3 4 5 9
 *   sort(all(vals)), vals.erase(unique(all(vals)), vals.end());
 *   PersistentSegTree st(sz(vals));
 *   vi root{0}; // root[j]: counts of the values in a[0, j)
 *   for (ll x : a) {
 *     int c = int(lower_bound(all(vals), x) - vals.begin());
 *     root.push_back(st.add(root.back(), c, 1));
 *   }
 *   int l = 1, r = 5, k = 2; // a[1, 5) = 1 4 1 3
 *   ll kth = vals[st.kth(root[l], root[r], k)]; // 3
 *   // number of x in a[l, r) with x < y:
 *   ll y = 4;
 *   int c = int(lower_bound(all(vals), y) - vals.begin());
 *   ll less = st.query(root[r], 0, c) - st.query(root[l], 0, c);
 *   // less = 3
 * Notes: Think of it for "k-th smallest in a range", "count values
 *   in `[x, y)` in a subarray" online, "answer for the array as it
 *   was after update `t`", or when a sweep must be queried at any
 *   earlier moment (versions over time or over a sorted key). The
 *   trick is prefix versions over the value axis: version `r`
 *   minus version `l` is the histogram of `a[l, r)`, and one walk
 *   down both trees finds the k-th unit. On a tree, a version per
 *   vertex built from its parent gives path histograms as
 *   $v + u - "lca" - "parent"("lca")$; walk four roots at once.
 *   Memory is the usual limit: $2 dot 10^5$ updates on
 *   $n = 2 dot 10^5$ make about $3.8 dot 10^6$ nodes (61 MB). On a
 *   static array a wavelet matrix answers the same k-th smallest
 *   and count queries online with far less memory; offline,
 *   parallel binary search also works.
 * Source: Folklore ("chairman tree"); path copying.
 * Status: stress-tested against brute force over all versions
 */
#pragma once

struct PersistentSegTree {
  struct Node {
    int l = 0, r = 0;
    ll sum = 0;
  };
  int n;
  vector<Node> t{Node()}; // node 0: empty tree, children 0
  PersistentSegTree(int len) : n(len) {}
  int add(int x, int i, ll delta) { // returns the new root
    int root = sz(t);
    for (int lo = 0, hi = n;;) {
      Node c = t[x];
      c.sum += delta, t.push_back(c);
      if (hi - lo == 1) return root;
      int mid = (lo + hi) / 2, y = sz(t) - 1;
      if (i < mid) t[y].l = y + 1, x = c.l, hi = mid;
      else t[y].r = y + 1, x = c.r, lo = mid;
    }
  }
  ll query(int x, int l, int r) { return query(x, l, r, 0, n); }
  ll query(int x, int l, int r, int lo, int hi) {
    if (!x || r <= lo || hi <= l) return 0;
    if (l <= lo && hi <= r) return t[x].sum;
    int mid = (lo + hi) / 2;
    return query(t[x].l, l, r, lo, mid) +
           query(t[x].r, l, r, mid, hi);
  }
  int kth(int a, int b, ll k) { // k-th unit of b minus a
    int lo = 0, hi = n;
    while (hi - lo > 1) {
      int mid = (lo + hi) / 2;
      ll c = t[t[b].l].sum - t[t[a].l].sum;
      if (k < c) a = t[a].l, b = t[b].l, hi = mid;
      else k -= c, a = t[a].r, b = t[b].r, lo = mid;
    }
    return lo;
  }
};
