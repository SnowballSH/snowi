/**
 * Title: Implicit treap
 * Description: A sequence of `ll` with insert and erase at any
 *   position, range reverse, range sum and access by index.
 *   `split(x, k)` returns the first `k` elements and the rest;
 *   `merge(a, b)` concatenates. Node 0 is the empty tree.
 * Precondition: 0-indexed, half-open ranges `[l, r)`,
 *   `0 <= i <= size()` for `insert`, `i < size()` otherwise.
 * Time: $O(log n)$ expected per operation. Recursion depth is the
 *   tree height, $O(log n)$ expected (about 50 for $n = 10^6$).
 * Interface:
 *   `Treap tr` is an empty sequence. A tree is named by the `int` id
 *     of its root node, and id 0 is the empty sequence. `tr.root`
 *     names the whole sequence; the methods without a tree argument
 *     work on it. Below, `n = tr.size()` is its length.
 *   `tr.insert(i, v)` puts `v` at position `i`, `0 <= i <= n`. The
 *     elements that were at positions `>= i` move one to the right;
 *     `insert(n, v)` appends.
 *   `tr.erase(i)` removes the element at position `i`, `0 <= i < n`;
 *     the later elements move one to the left.
 *   `tr.get(i)` returns the element at position `i`, `0 <= i < n`.
 *   `tr.reverse(l, r)` reverses the order of the elements at positions
 *     `[l, r)`. All ranges need `0 <= l <= r <= n`.
 *   `tr.query(l, r)` returns the sum of the elements at positions
 *     `[l, r)`, and 0 when `l == r`.
 *   `tr.split(x, k)` cuts tree `x` and returns `{a, b}`: `a` holds its
 *     first `k` elements and `b` all the others, both in their old
 *     order. `a = 0` when `k <= 0`, and `b = 0` when `k` is at least
 *     the length. Tree `x` no longer exists afterwards. After
 *     splitting `tr.root`, set `tr.root` again before any other
 *     call.
 *   `tr.merge(a, b)` returns the tree of `a`'s elements followed by
 *     `b`'s. `a` and `b` no longer exist afterwards; they must be
 *     two different trees (or 0), not the same id twice.
 *   `tr.on(l, r, f)` calls `f(b)` once with `int& b`, a tree that
 *     holds exactly the positions `[l, r)` (0 if `l == r`), and then
 *     puts `b` back in the same place. `f` can read `tr.t[b].sum`
 *     and `tr.t[b].cnt`, toggle a lazy tag on `b`, or assign `b`
 *     another tree, which then replaces the range.
 *   `tr.collect(x, out)` appends the elements of tree `x` to
 *     `vector<ll> out`, first to last. Use `tr.root` for everything.
 *   `tr.t[x]` is node `x`. For the root of a tree, `.cnt` is the
 *     length and `.sum` the sum of the whole tree; `.val` is the
 *     element stored in that one node, not the first element.
 * Usage:
 *   Treap tr;
 *   tr.insert(i, v); ll x = tr.get(i); tr.erase(i);
 *   tr.reverse(l, r); ll s = tr.query(l, r); // sum of [l, r)
 *   vector<ll> out; tr.collect(tr.root, out); // in order
 *   auto [a, b] = tr.split(tr.root, k); // move the first k
 *   tr.root = tr.merge(b, a); // elements to the end
 * Tweak: Other lazy tags (range add, range assign) go next to
 *   `flip`: apply them to `val` and `sum` (add `x * cnt` to `sum`)
 *   when set on a node, pass them to the children in `push`. An
 *   ordered treap (a set) splits by key instead: compare `val`
 *   with the key where `split` compares `k` with the left size.
 * Example:
 *   Treap tr;
 *   for (ll v : {1, 2, 3, 4, 5}) tr.insert(tr.size(), v);
 *   // Cut [l, r) and paste it before index p of the rest.
 *   int l = 1, r = 3, p = 2;
 *   auto [a, bc] = tr.split(tr.root, l);     // {1}, {2,3,4,5}
 *   auto [b, c] = tr.split(bc, r - l);       // {2,3}, {4,5}
 *   auto [x, y] = tr.split(tr.merge(a, c), p); // {1,4}, {5}
 *   tr.root = tr.merge(tr.merge(x, b), y);
 *   vector<ll> out;
 *   tr.collect(tr.root, out); // {1, 4, 2, 3, 5}
 *   ll s = 0; // on: read the sum of [0, 2), then erase [1, 3)
 *   tr.on(0, 2, [&](int& sub) { s = tr.t[sub].sum; }); // 5
 *   tr.on(1, 3, [](int& sub) { sub = 0; }); // {1, 3, 5}
 * Notes: Think of it when a sequence is edited in the middle:
 *   block moves, reversals, "insert after the k-th", rope-like
 *   strings. `on(l, r, f)` splits out `[l, r)`, lets `f` read or
 *   replace that subtree, and merges back; new operations are a
 *   few lines on top of it. Node fields hold only aggregates of
 *   the subtree, so a lazy tag must already be applied to the
 *   node that carries it (here `flip` swaps children lazily, which
 *   does not change `sum`). Erased nodes are not reused; the pool
 *   grows by one node per insert. The priorities are seeded from
 *   the clock, so the expected height is $O(log n)$ for every
 *   input; a fixed seed lets a hacker who knows the code build a
 *   path. For only "k-th element" or "insert in sorted order", an
 *   ordered set is simpler.
 * Source: Standard implicit treap (cp-algorithms); kactl Treap.
 * Status: stress-tested against a vector
 */
#pragma once

struct Treap {
  struct Node {
    int l = 0, r = 0, cnt = 0;
    unsigned pri = 0;
    ll val = 0, sum = 0;
    bool flip = 0;
  };
  vector<Node> t{Node()};
  mt19937 rng{(unsigned)chrono::steady_clock::now()
                  .time_since_epoch()
                  .count()};
  int root = 0;
  int make(ll v) {
    t.push_back({0, 0, 1, (unsigned)rng(), v, v, 0});
    return sz(t) - 1;
  }
  void pull(int x) {
    Node &a = t[x], &L = t[a.l], &R = t[a.r];
    a.cnt = L.cnt + 1 + R.cnt, a.sum = L.sum + a.val + R.sum;
  }
  void push(int x) {
    if (!t[x].flip) return;
    swap(t[x].l, t[x].r);
    t[t[x].l].flip ^= 1, t[t[x].r].flip ^= 1, t[x].flip = 0;
  }
  pair<int, int> split(int x, int k) { // first k, rest
    if (!x) return {0, 0};
    push(x);
    int left = t[t[x].l].cnt;
    if (k <= left) {
      auto [a, b] = split(t[x].l, k);
      t[x].l = b, pull(x);
      return {a, x};
    }
    auto [a, b] = split(t[x].r, k - left - 1);
    t[x].r = a, pull(x);
    return {x, b};
  }
  int merge(int a, int b) {
    if (!a || !b) return a ^ b;
    if (t[a].pri > t[b].pri) {
      push(a), t[a].r = merge(t[a].r, b), pull(a);
      return a;
    }
    push(b), t[b].l = merge(a, t[b].l), pull(b);
    return b;
  }
  template<class F> void on(int l, int r, F f) {
    auto [a, bc] = split(root, l);
    auto [b, c] = split(bc, r - l);
    f(b), root = merge(merge(a, b), c);
  }
  void insert(int i, ll v) {
    on(i, i, [&](int& b) { b = make(v); });
  }
  void erase(int i) {
    on(i, i + 1, [](int& b) { b = 0; });
  }
  void reverse(int l, int r) {
    on(l, r, [&](int& b) { t[b].flip ^= 1; });
  }
  ll query(int l, int r) {
    ll s = 0;
    on(l, r, [&](int& b) { s = t[b].sum; });
    return s;
  }
  ll get(int i) {
    for (int x = root;;) {
      push(x);
      int left = t[t[x].l].cnt;
      if (i == left) return t[x].val;
      if (i < left) x = t[x].l;
      else i -= left + 1, x = t[x].r;
    }
  }
  void collect(int x, vector<ll>& out) {
    if (!x) return;
    push(x), collect(t[x].l, out);
    out.push_back(t[x].val), collect(t[x].r, out);
  }
  int size() { return t[root].cnt; }
};
