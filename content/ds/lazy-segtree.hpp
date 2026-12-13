/**
 * Title: Lazy segment tree
 * Description: Update or query an entire range. Combine node
 *   summaries with `op` (identity `e`). Apply tag `f` to summary
 *   `s` with `mapping(f, s)`. The tag `composition(f, g)` applies
 *   `g` first, then `f`. The identity tag is `id`. The default
 *   supports range addition and range minimum queries.
 * Precondition: 0-indexed, half-open ranges. `mapping(f, op(a, b))
 *   = op(mapping(f, a), mapping(f, b))` and `mapping(id, s) = s`.
 *   `pred(e)` is true and `pred` is monotone.
 * Time: $O(n)$ build, $O(log n)$ per operation.
 * Interface:
 *   `LazySegTree st(a)` builds from `vector<S> a` with leaf `i` =
 *     `a[i]`, $n >= 0$. `S`, `F`, `e`, `id`, `op`, `mapping` and
 *     `composition` are members you edit; as printed, `S = F = ll`.
 *   `S op(S a, S b)` takes the summary `a` of a range and `b` of the
 *     range just right of it, and returns the summary of both.
 *     Associative, with `op(a, e) = op(e, a) = a`.
 *   `S mapping(F f, S s)` takes the summary `s` of a range and
 *     returns the summary after `f` is applied to every element of
 *     that range. It sees only `f` and `s`: whatever else it needs
 *     (the length for a sum, the first index for "add `c + d i`")
 *     must be a field of `S`. It is also called with `f = id`.
 *   `F composition(F f, F g)` takes the tag `g` already waiting on a
 *     node and a newer update `f`, and returns one tag that does `g`
 *     first, then `f`: `mapping(composition(f, g), s) =
 *     mapping(f, mapping(g, s))`.
 *   `id` is the tag that changes nothing: `mapping(id, s) = s` and
 *     `composition(f, id) = composition(id, f) = f`.
 *   `st.apply(l, r, f)` applies `f` to `a[i]` for every `l <= i < r`,
 *     `0 <= l <= r <= n`; nothing happens when `l == r`.
 *     `st.apply(i, f)` is `apply(i, i + 1, f)`.
 *   `st.query(l, r)` returns `op(a[l], ..., a[r-1])`, combined from
 *     left to right, for `0 <= l <= r <= n`; `e` when `l == r`.
 *     `st.query_all()` is `query(0, n)`.
 *   `st.set(i, v)` assigns `a[i] = v`, where `v` is a node value.
 *     `st.get(i)` returns the current `a[i]`.
 *   `st.max_right(l, pred)` returns the largest `r` in `[l, n]` with
 *     `pred(query(l, r))` true; `st.min_left(r, pred)` the smallest
 *     `l` in `[0, r]`. `pred` takes a node value, must be true for
 *     `e`, and once false must stay false as the range grows.
 *   `st.d[v]` includes updates at `v` but excludes pending updates
 *     at its ancestors. For an internal node, `st.lz[v]` is the
 *     tag still owed to both children. The root is 1, the children
 *     of `v` are `2*v` and `2*v + 1`, and leaf `i` is at `st.size + i`.
 * Usage:
 *   LazySegTree st(a); // vector<ll> a(n)
 *   st.apply(l, r, 5); st.apply(i, -1); st.query(l, r);
 *   st.set(i, 7); st.get(i); st.query_all();
 *   int r = st.max_right(l, [&](ll v) { return v > x; });
 * Tweak: Range sum needs the length: `S = {sum, len}` with leaves
 *   `{a_i, 1}` and `mapping` returning `{s.sum + f * s.len, s.len}`.
 *   Range assign: `F` with a sentinel `id` for "none",
 *   `composition` returns `f == id ? g : f` and `mapping` returns
 *   `f == id ? s : f` (`push` also passes `id`).
 * Example:
 *   // As printed (range add, range min):
 *   LazySegTree st(vector<ll>{5, 3, 8, 6, 2, 7});
 *   st.apply(1, 4, 5); // a = {5, 8, 13, 11, 2, 7}
 *   st.query(0, 3);    // 5; st.query(2, 2) is e
 *   // first i >= 1 with a[i] <= 6:
 *   st.max_right(1, [](ll v) { return v > 6; }); // 4
 *   // Range add, range sum: replace the seven member lines.
 *   struct S { ll sum, len; };
 *   typedef ll F;
 *   static constexpr S e{0, 0};
 *   static constexpr F id = 0;
 *   S op(S a, S b) { return {a.sum + b.sum, a.len + b.len}; }
 *   S mapping(F f, S s) { return {s.sum + f * s.len, s.len}; }
 *   F composition(F f, F g) { return f + g; }
 *   // Leaves {3, 1}, {1, 1}, {4, 1}: after apply(0, 2, 10),
 *   // query(0, 3).sum is 28.
 *   // Range assign, range max; id means "no assignment":
 *   typedef ll S;
 *   typedef ll F;
 *   static constexpr S e = LLONG_MIN;
 *   static constexpr F id = LLONG_MAX;
 *   S op(S a, S b) { return max(a, b); }
 *   S mapping(F f, S s) { return f == id ? s : f; }
 *   F composition(F f, F g) { return f == id ? g : f; }
 *   // a = {3, 1, 4, 1, 5}: after apply(1, 4, 2), query(0, 4)
 *   // is 3 and query(1, 4) is 2.
 *   // Range affine a_i = b a_i + c, range sum, mod MOD:
 *   struct S { ll sum, len; };
 *   struct F { ll b, c; };
 *   static constexpr S e{0, 0};
 *   static constexpr F id{1, 0};
 *   S op(S x, S y) {
 *     return {(x.sum + y.sum) % MOD, x.len + y.len};
 *   }
 *   S mapping(F f, S s) {
 *     return {(f.b * s.sum + f.c * s.len) % MOD, s.len};
 *   }
 *   F composition(F f, F g) { // g, then f
 *     return {f.b * g.b % MOD, (f.b * g.c + f.c) % MOD};
 *   }
 *   // Build from {a_i, 1}; st.apply(l, r, {b, c});
 *   // st.query(l, r).sum. From a = {1, 2, 3, 4},
 *   // apply(1, 4, {2, 1}) then apply(0, 2, {1, 10}) gives
 *   // {11, 15, 7, 9}.
 * Notes: Check the three laws on paper before coding: tags compose,
 *   act on a whole node in $O(1)$, and distribute over `op`. Sums
 *   need `len`; composed tags must stay in one small family. The
 *   new tag goes on the outside: `composition(new, old)`. If a tag
 *   cannot update a node's summary without looking inside (chmin
 *   with sum, `%=` with sum), use segment tree beats. `max_right`
 *   finds e.g. the first index `>= l` with value `<= x` under
 *   range adds: `pred = v > x` on the min. Leaves past `n` hold `e`
 *   and never receive a tag other than `id`, so `e = LLONG_MAX`
 *   cannot overflow.
 * Source: AtCoder Library lazy_segtree (CC0).
 * Status: stress-tested against brute force
 */
#pragma once

struct LazySegTree {
  typedef ll S; // node: min of the range
  typedef ll F; // tag: add to every element
  static constexpr S e = LLONG_MAX;
  static constexpr F id = 0;
  S op(S a, S b) { return min(a, b); }
  S mapping(F f, S s) { return s + f; }
  F composition(F f, F g) { return f + g; }
  int n, lg = 0, size;
  vector<S> d;
  vector<F> lz;
  LazySegTree(const vector<S>& a) : n(sz(a)) {
    while (1 << lg < n) lg++;
    size = 1 << lg;
    d.assign(2 * size, e), lz.assign(size, id);
    rep(i, 0, n) d[size + i] = a[i];
    for (int i = size; --i;) pull(i);
  }
  void pull(int k) { d[k] = op(d[2 * k], d[2 * k + 1]); }
  void put(int k, F f) {
    d[k] = mapping(f, d[k]);
    if (k < size) lz[k] = composition(f, lz[k]);
  }
  void push(int k) {
    put(2 * k, lz[k]), put(2 * k + 1, lz[k]), lz[k] = id;
  }
  // ancestors of leaves l, r - 1 not fully inside [l, r)
  void push_ends(int l, int r) {
    for (int i = lg; i; i--) {
      if (l % (1 << i)) push(l >> i);
      if (r % (1 << i)) push((r - 1) >> i);
    }
  }
  void pull_ends(int l, int r) {
    rep(i, 1, lg + 1) {
      if (l % (1 << i)) pull(l >> i);
      if (r % (1 << i)) pull((r - 1) >> i);
    }
  }
  void set(int i, S v) {
    i += size, push_ends(i, i + 1);
    d[i] = v, pull_ends(i, i + 1);
  }
  S get(int i) {
    i += size, push_ends(i, i + 1);
    return d[i];
  }
  S query_all() { return d[1]; }
  S query(int l, int r) {
    S a = e, b = e;
    l += size, r += size, push_ends(l, r);
    for (; l < r; l /= 2, r /= 2) {
      if (l & 1) a = op(a, d[l++]);
      if (r & 1) b = op(d[--r], b);
    }
    return op(a, b);
  }
  void apply(int l, int r, F f) {
    l += size, r += size, push_ends(l, r);
    for (int a = l, b = r; a < b; a /= 2, b /= 2) {
      if (a & 1) put(a++, f);
      if (b & 1) put(--b, f);
    }
    pull_ends(l, r);
  }
  void apply(int i, F f) { apply(i, i + 1, f); }
  template<class Pred> int max_right(int l, Pred pred) {
    if (l == n) return n;
    S acc = e;
    l += size, push_ends(l, l + 1);
    do {
      while (l % 2 == 0) l /= 2;
      if (!pred(op(acc, d[l]))) {
        while (l < size) {
          push(l), l *= 2;
          if (pred(op(acc, d[l]))) acc = op(acc, d[l++]);
        }
        return l - size;
      }
      acc = op(acc, d[l++]);
    } while ((l & -l) != l);
    return n;
  }
  template<class Pred> int min_left(int r, Pred pred) {
    if (r == 0) return 0;
    S acc = e;
    r += size, push_ends(r - 1, r);
    do {
      r--;
      while (r > 1 && r % 2) r /= 2;
      if (!pred(op(d[r], acc))) {
        while (r < size) {
          push(r), r = 2 * r + 1;
          if (pred(op(d[r], acc))) acc = op(d[r--], acc);
        }
        return r + 1 - size;
      }
      acc = op(d[r], acc);
    } while ((r & -r) != r);
    return 0;
  }
};
