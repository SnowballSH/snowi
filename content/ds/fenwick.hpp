/**
 * Title: Fenwick tree
 * Description: Point add and prefix sums. `lower_bound(s)` returns
 *   the smallest `i` whose prefix sum over `[0, i]` is at least `s`:
 *   `n` if none is, `-1` if `s <= 0`.
 * Precondition: 0-indexed. `add(n, delta)` does nothing.
 *   `lower_bound` needs all values `>= 0`.
 * Time: $O(log n)$ per operation.
 * Usage:
 *   Fenwick fw(n);
 *   fw.add(i, 5);
 *   ll s = fw.query(r) - fw.query(l); // sum of [l, r)
 * Example:
 *   // Range add and range sum with two Fenwick trees.
 *   int n = 4, l = 1, r = 4;
 *   ll x = 5;
 *   Fenwick b1(n), b2(n);
 *   b1.add(l, x);     b1.add(r, -x);      // add x to [l, r)
 *   b2.add(l, x * l); b2.add(r, -x * r);
 *   auto prefix = [&](int p) {
 *     return b1.query(p) * p - b2.query(p);
 *   };
 *   ll s = prefix(3) - prefix(1); // sum of [1, 3) is 10
 * Notes: Build in $O(n)$: set `t[i] = a[i]`, then for each `i` add
 *   `t[i]` to `t[i | (i + 1)]` when that index is `< n`.
 * Source: kactl FenwickTree (CC0).
 * Status: stress-tested against an array
 */
#pragma once

struct Fenwick {
  vector<ll> t;
  Fenwick(int n) : t(n) {}
  void add(int i, ll delta) {
    for (; i < sz(t); i |= i + 1) t[i] += delta;
  }
  ll query(int r) { // sum of [0, r)
    ll s = 0;
    for (; r > 0; r &= r - 1) s += t[r - 1];
    return s;
  }
  int lower_bound(ll s) {
    if (s <= 0) return -1;
    int pos = 0;
    for (int pw = 1 << 25; pw; pw >>= 1)
      if (pos + pw <= sz(t) && t[pos + pw - 1] < s)
        pos += pw, s -= t[pos - 1];
    return pos;
  }
};
