"""
Title: Fenwick tree
Description: Add to one element or sum a prefix. For positive
  `s`, `lower_bound(s)` finds the first index where the running
  sum reaches or exceeds `s`. It returns `n` if the total is too
  small and `-1` if `s <= 0`.
Precondition: 0-indexed. `add(n, delta)` does nothing.
  `lower_bound` needs all values `>= 0`.
Time: $O(log n)$ per operation.
Interface:
  `fw = Fenwick(n)` holds `a[0..n)`, all zero.
  `fw.add(i, delta)` does `a[i] += delta` for `0 <= i < n`; `i = n`
    is allowed and does nothing.
  `fw.query(r)` returns $a_0 + dots + a_(r-1)$, the sum over
    `[0, r)`, for `0 <= r <= n`; `query(0)` is 0.
  `fw.lower_bound(s)` returns the smallest `i` with
    `query(i + 1) >= s`: `[0, i]` is the shortest prefix whose sum
    reaches `s`. It returns `n` if the total is below `s`, and -1
    if `s <= 0`. Every `a[i]` must be `>= 0`. If `a[v]` counts the
    copies of `v` in a multiset, `lower_bound(k)` is its `k`-th
    smallest value, `k >= 1`.
  `fw.t[i]` is the sum of `a[j]` for `i & (i + 1) <= j <= i`, not
    `a[i]` itself.
Usage:
  fw = Fenwick(n)
  fw.add(i, 5)
  s = fw.query(r) - fw.query(l)  # sum of [l, r)
Example:
  >>> fw = Fenwick(4)
  >>> for i, x in enumerate([3, 0, 2, 5]): fw.add(i, x)
  >>> fw.query(3), fw.query(4) - fw.query(2)  # [0, 3), [2, 4)
  (5, 7)
  >>> fw.lower_bound(4), fw.lower_bound(11), fw.lower_bound(0)
  (2, 4, -1)
  >>> cnt = Fenwick(5)  # k-th smallest of a multiset in [0, 5)
  >>> for v in [3, 1, 3, 4]: cnt.add(v, 1)
  >>> cnt.lower_bound(2), cnt.lower_bound(5)  # 5 = n: only 4
  (3, 5)
Notes: Build in $O(n)$: set `t[i] = a[i]`, then for `i` from 0 up
  add `t[i]` to `t[i | (i + 1)]` when that index is `< n`.
Source: kactl FenwickTree (CC0).
Status: stress-tested against a list
"""


class Fenwick:
  def __init__(self, n):
    self.n = n
    self.t = [0] * n

  def add(self, i, delta):
    t, n = self.t, self.n
    while i < n:
      t[i] += delta
      i |= i + 1

  def query(self, r):  # sum of [0, r)
    t, s = self.t, 0
    while r > 0:
      s += t[r - 1]
      r &= r - 1
    return s

  def lower_bound(self, s):
    if s <= 0:
      return -1
    t, pos, pw = self.t, 0, 1 << self.n.bit_length()
    while pw:
      if pos + pw <= self.n and t[pos + pw - 1] < s:
        pos += pw
        s -= t[pos - 1]
      pw >>= 1
    return pos
