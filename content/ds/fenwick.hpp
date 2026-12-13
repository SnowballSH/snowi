/**
 * Title: Fenwick tree
 * Description: Add to one element or sum a prefix. For positive
 *   `s`, `lower_bound(s)` finds the first index where the running
 *   sum reaches or exceeds `s`. It returns `n` if the total is too
 *   small and `-1` if `s <= 0`.
 * Precondition: 0-indexed. `add(n, delta)` does nothing.
 *   `lower_bound` needs all values `>= 0`.
 * Time: $O(log n)$ per operation.
 * Interface:
 *   `Fenwick fw(n)` holds `a[0..n)`, all zero. `lower_bound` needs
 *     $n < 2^26$.
 *   `fw.add(i, delta)` does `a[i] += delta` for `0 <= i < n`; `i = n`
 *     is allowed and does nothing.
 *   `fw.query(r)` returns $a_0 + dots + a_(r-1)$, the sum over
 *     `[0, r)`, for `0 <= r <= n`; `query(0)` is 0.
 *   `fw.lower_bound(s)` returns the smallest `i` with
 *     `query(i + 1) >= s`: `[0, i]` is the shortest prefix whose sum
 *     reaches `s`. It returns `n` if the total is below `s`, and -1
 *     if `s <= 0`. Every `a[i]` must be `>= 0`. If `a[v]` counts the
 *     copies of `v` in a multiset, `lower_bound(k)` is its `k`-th
 *     smallest value, `k >= 1`.
 *   `fw.t[i]` is the sum of `a[j]` for `i & (i + 1) <= j <= i`, not
 *     `a[i]` itself.
 * Usage:
 *   Fenwick fw(n);
 *   fw.add(i, 5);
 *   ll s = fw.query(r) - fw.query(l); // sum of [l, r)
 * Example:
 *   // k-th smallest of a multiset of values in [0, 5):
 *   Fenwick cnt(5);
 *   for (int v : {3, 1, 3, 4}) cnt.add(v, 1);
 *   int second = cnt.lower_bound(2); // 3
 *   int fifth = cnt.lower_bound(5);  // 5 = n: only 4 values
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
 * Notes: Build in $O(n)$: set `t[i] = a[i]`, then for `i` from 0 up
 *   add `t[i]` to `t[i | (i + 1)]` when that index is `< n`.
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
