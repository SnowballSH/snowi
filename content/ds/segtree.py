"""
Title: Segment tree
Description: Update one element or combine a range from left
  to right. `max_right(l, pred)` extends a range to the right
  from `l` while `pred` holds. `min_left(r, pred)` extends it
  to the left from `r`.
Precondition: Use zero-based indices and half-open ranges.
  `op` is associative with identity `e`. Order matters for
  noncommutative operations. `pred(e)` must be true. Once
  `pred` fails, extending in the search direction must keep
  it false.
Time: $O(n)$ build, $O(log n)$ per operation.
Interface:
  `st = SegTree(values, op, e)` builds from the list `values` with
    leaf `i` = `values[i]`, $n >= 0$. Below, `a` is the current
    array.
  `op(a, b)` takes the summary `a` of a range and `b` of the range
    just right of it, and returns the summary of both together.
    It must be associative, with `op(a, e) == op(e, a) == a`.
  `st.set(i, v)` assigns `a[i] = v` for `0 <= i < n`. `st.get(i)`
    returns `a[i]`.
  `st.query(l, r)` returns `op(a[l], ..., a[r-1])`, combined from
    left to right, for `0 <= l <= r <= n`; `e` when `l == r`.
    `st.query_all()` is `query(0, n)`.
  `st.max_right(l, pred)` returns the largest `r` in `[l, n]` with
    `pred(query(l, r))` true, for `0 <= l <= n`. So `a[r]` is the
    first element that makes `pred` fail, and `r = n` if none does.
  `st.min_left(r, pred)` returns the smallest `l` in `[0, r]` with
    `pred(query(l, r))` true, for `0 <= r <= n`. So `a[l-1]` is the
    first element, going left, that makes `pred` fail, and `l = 0`
    if none does.
  `pred(s)` is called $O(log n)$ times with `query` of a
    candidate range; return true while the range may grow. It must
    be true for `e`, and once false it must stay false as the range
    grows.
  `st.t` is the tree: root `t[1]`, children of `v` are `2v` and
    `2v + 1`, leaf `i` is `t[st.size + i]`. `st.size` is the smallest
    power of two `>= max(n, 1)`; leaves `n..size-1` hold `e`.
Usage:
  st = SegTree(a, add, 0)  # from operator import add
  st.set(i, 5); st.get(i); st.query(l, r); st.query_all()
  # position of the k-th one (k >= 1) in a 0/1 list, or n:
  i = st.max_right(0, lambda s: s < k)
Tweak: Max: `SegTree(a, max, -INF)`; then
  `max_right(l, lambda v: v < x)` is the first index `>= l` with
  `a[i] >= x`. Min: `SegTree(a, min, INF)`. Speed: inline `op` into
  `set`/`query` (30%); pack pairs as `(x << 20) + y` below $2^63$
  (tuple nodes are 3 times slower).
Example:
  >>> from operator import add
  >>> st = SegTree([3, 1, 4, 1, 5, 9], add, 0)
  >>> st.query(1, 6), st.query(2, 2)  # 1 + 4 + 1 + 5 + 9; e
  (20, 0)
  >>> st.max_right(1, lambda s: s <= 6)  # [1, 4) has sum 6
  4
  >>> st.min_left(5, lambda s: s <= 6)  # [3, 5) has sum 6
  3
  >>> st = SegTree([3, 1, 4, 1, 5], max, -1)
  >>> st.query(1, 4), st.query_all()
  (4, 5)
  >>> st.max_right(1, lambda v: v < 4)  # first a[i] >= 4, i >= 1
  2
  >>> st.set(2, 0); st.min_left(4, lambda v: v < 3)
  1
  >>> MOD = 998244353
  >>> def op(f, g):  # maps x -> b x + c: "f, then g"
  ...   return g[0] * f[0] % MOD, (g[0] * f[1] + g[1]) % MOD
  >>> fs = SegTree([(2, 1), (3, 0), (1, 5)], op, (1, 0))
  >>> b, c = fs.query(0, 3); b * 10 + c  # (2*10 + 1) * 3 + 5
  68
Notes: Think of it when a problem has point updates and range
  questions about any associative summary, or asks for "the first
  position after `l` where ...": `max_right` walks down the tree
  in $O(log n)$ instead of binary searching with queries. On sums,
  `s <= x` is monotone only when all values are `>= 0`. The query
  keeps a left and a right accumulator, so order is preserved:
  swapping them is invisible for max or sum but wrong for maps.
  Leaves past `n` hold `e`, so `e` must be a true identity. Use an
  int `INF` such as `1 << 62`, not `math.inf`: a float among the
  ints made a max tree 1.6 times slower.
Source: AtCoder Library segtree (CC0); kactl (CC0).
Status: stress-tested against brute force
"""


class SegTree:
  def __init__(self, values, op, e):
    n, size = len(values), 1
    while size < n:
      size *= 2
    t = [e] * (2 * size)
    t[size : size + n] = values
    for i in range(size - 1, 0, -1):
      t[i] = op(t[2 * i], t[2 * i + 1])
    self.n, self.size, self.t = n, size, t
    self.op, self.e = op, e

  def set(self, i, v):
    t, op = self.t, self.op
    i += self.size
    t[i] = v
    i >>= 1
    while i:
      t[i] = op(t[2 * i], t[2 * i + 1])
      i >>= 1

  def get(self, i):
    return self.t[i + self.size]

  def query_all(self):
    return self.t[1]

  def query(self, l, r):
    t, op = self.t, self.op
    a = b = self.e
    l += self.size
    r += self.size
    while l < r:
      if l & 1:
        a = op(a, t[l])
        l += 1
      if r & 1:
        r -= 1
        b = op(t[r], b)
      l >>= 1
      r >>= 1
    return op(a, b)

  def max_right(self, l, pred):
    if l == self.n:
      return l
    t, op, size, acc = self.t, self.op, self.size, self.e
    l += size
    while True:
      while l % 2 == 0:
        l >>= 1
      if not pred(op(acc, t[l])):
        while l < size:
          l *= 2
          if pred(op(acc, t[l])):
            acc = op(acc, t[l])
            l += 1
        return l - size
      acc = op(acc, t[l])
      l += 1
      if (l & -l) == l:
        return self.n

  def min_left(self, r, pred):
    if r == 0:
      return 0
    t, op, size, acc = self.t, self.op, self.size, self.e
    r += size
    while True:
      r -= 1
      while r > 1 and r % 2:
        r >>= 1
      if not pred(op(t[r], acc)):
        while r < size:
          r = 2 * r + 1
          if pred(op(t[r], acc)):
            acc = op(t[r], acc)
            r -= 1
        return r + 1 - size
      acc = op(t[r], acc)
      if (r & -r) == r:
        return 0
