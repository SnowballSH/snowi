/**
 * Title: Segment tree
 * Description: Update one element or combine a range from left
 *   to right. `max_right(l, pred)` extends a range to the right
 *   from `l` while `pred` holds. `min_left(r, pred)` extends it
 *   to the left from `r`.
 * Precondition: Use zero-based indices and half-open ranges.
 *   `op` is associative with identity `e`. Order matters for
 *   noncommutative operations. `pred(e)` must be true. Once
 *   `pred` fails, extending in the search direction must keep
 *   it false.
 * Time: $O(n)$ build, $O(log n)$ per operation.
 * Interface:
 *   `SegTree st(a)` builds from `vector<T> a` with leaf `i` = `a[i]`,
 *     $n >= 0$. `SegTree st(n)` makes `n` leaves equal to `e`.
 *   `T op(T a, T b)` is a member you edit, like `T` and `e`. `a` is
 *     the summary of a range and `b` of the range just right of it;
 *     return the summary of both together. It must be associative,
 *     with `op(a, e) = op(e, a) = a`. As printed: `ll`, sum, `e = 0`.
 *   `st.set(i, v)` assigns `a[i] = v` for `0 <= i < n`. `st.get(i)`
 *     returns `a[i]`.
 *   `st.query(l, r)` returns `op(a[l], ..., a[r-1])`, combined from
 *     left to right, for `0 <= l <= r <= n`; `e` when `l == r`.
 *     `st.query_all()` is `query(0, n)`.
 *   `st.max_right(l, pred)` returns the largest `r` in `[l, n]` with
 *     `pred(query(l, r))` true, for `0 <= l <= n`. So `a[r]` is the
 *     first element that makes `pred` fail, and `r = n` if none does.
 *   `st.min_left(r, pred)` returns the smallest `l` in `[0, r]` with
 *     `pred(query(l, r))` true, for `0 <= r <= n`. So `a[l-1]` is the
 *     first element, going left, that makes `pred` fail, and `l = 0`
 *     if none does.
 *   `bool pred(T s)` is called $O(log n)$ times with `query` of a
 *     candidate range; return true while the range may grow. It must
 *     be true for `e`, and once false it must stay false as the range
 *     grows.
 *   `st.t` is the tree: root `t[1]`, children of `v` are `2v` and
 *     `2v + 1`, leaf `i` is `t[st.size + i]`. `st.size` is the smallest
 *     power of two `>= max(n, 1)`; leaves `n..size-1` hold `e`.
 * Usage:
 *   SegTree st(a); // or SegTree st(n): all leaves e
 *   st.set(i, 5); st.get(i); st.query(l, r); st.query_all();
 *   // position of the k-th one (k >= 1) in a 0/1 array, or n:
 *   int i = st.max_right(0, [&](ll s) { return s < k; });
 * Tweak: Max: `e = LLONG_MIN`; then `max_right(l, v < x)` is the
 *   first index `>= l` with `a[i] >= x`. A struct node needs `e` as
 *   a `constexpr` aggregate.
 * Example:
 *   SegTree st(vector<ll>{3, 1, 4, 1, 5, 9}); // sums
 *   st.query(1, 6); // 20 = 1 + 4 + 1 + 5 + 9
 *   // The longest range from l = 1 with sum <= 6 is [1, 4):
 *   st.max_right(1, [](ll s) { return s <= 6; }); // 4
 *   // The longest range ending at r = 5 with sum <= 6 is [3, 5):
 *   st.min_left(5, [](ll s) { return s <= 6; }); // 3
 *   // Point set range composite: f(x) = (b x + c) % MOD,
 *   // op(f, g) = "f, then g" (non-commutative).
 *   struct T { ll b, c; };
 *   static constexpr T e{1, 0};
 *   T op(T f, T g) {
 *     return {g.b * f.b % MOD, (g.b * f.c + g.c) % MOD};
 *   }
 *   // f = st.query(l, r) applies maps l..r-1 in order:
 *   // T f = st.query(l, r); ll y = (f.b * x + f.c) % MOD;
 *   // Leaves {2, 1}, {3, 0}, {1, 5}: query(0, 3) maps x = 10
 *   // to (2 * 10 + 1) * 3 + 5 = 68.
 * Notes: Think of it when a problem has point updates and range
 *   questions about any associative summary, or asks for "the first
 *   position after `l` where ...": `max_right` walks down the tree
 *   in $O(log n)$ instead of binary searching with queries. On
 *   sums, `s <= x` is monotone only when all values are `>= 0`. The
 *   query keeps a left and a right accumulator, so order is
 *   preserved: swapping them is invisible for max or sum but wrong
 *   for matrices or maps.
 *   Leaves past `n` hold `e`, so `e` must be a true identity (for
 *   (max,+) matrices: 0 on the diagonal, $-infinity$ elsewhere).
 *   With many test cases, build per test with that test's `n`.
 * Source: AtCoder Library segtree (CC0); kactl (CC0).
 * Status: stress-tested against brute force
 */
#pragma once

struct SegTree {
  typedef ll T;
  static constexpr T e = 0;
  T op(T a, T b) { return a + b; }
  int n, size = 1;
  vector<T> t;
  SegTree(int len) : SegTree(vector<T>(len, e)) {}
  SegTree(const vector<T>& a) : n(sz(a)) {
    while (size < n) size *= 2;
    t.assign(2 * size, e);
    rep(i, 0, n) t[size + i] = a[i];
    for (int i = size; --i;) pull(i);
  }
  void pull(int i) { t[i] = op(t[2 * i], t[2 * i + 1]); }
  void set(int i, T v) {
    for (t[i += size] = v; i /= 2;) pull(i);
  }
  T get(int i) { return t[i + size]; }
  T query_all() { return t[1]; }
  T query(int l, int r) {
    T a = e, b = e;
    for (l += size, r += size; l < r; l /= 2, r /= 2) {
      if (l & 1) a = op(a, t[l++]);
      if (r & 1) b = op(t[--r], b);
    }
    return op(a, b);
  }
  template<class Pred> int max_right(int l, Pred pred) {
    if (l == n) return n;
    T acc = e;
    l += size;
    do {
      while (l % 2 == 0) l /= 2;
      if (!pred(op(acc, t[l]))) {
        while (l < size) {
          l *= 2;
          if (pred(op(acc, t[l]))) acc = op(acc, t[l++]);
        }
        return l - size;
      }
      acc = op(acc, t[l++]);
    } while ((l & -l) != l);
    return n;
  }
  template<class Pred> int min_left(int r, Pred pred) {
    if (r == 0) return 0;
    T acc = e;
    r += size;
    do {
      r--;
      while (r > 1 && r % 2) r /= 2;
      if (!pred(op(t[r], acc))) {
        while (r < size) {
          r = 2 * r + 1;
          if (pred(op(t[r], acc))) acc = op(t[r--], acc);
        }
        return r + 1 - size;
      }
      acc = op(t[r], acc);
    } while ((r & -r) != r);
    return 0;
  }
};
