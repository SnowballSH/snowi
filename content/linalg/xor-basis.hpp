/**
 * Title: XOR basis
 * Description: Span: every XOR of a subset of the inserted
 *   numbers, 0 included. `max_xor(x)` / `min_xor(x)`: the largest /
 *   smallest `x ^ v` over the span; `kth(k)`: its `k`-th smallest
 *   element. `PrefixXorBasis`: max subset XOR of `a[l..r]`.
 * Precondition: $0 <= x < 2^60$, $0 <= k < 2^"rank"$ (`kth(0)` is 0).
 *   `PrefixXorBasis`: insert `a[r]` with `i = r` for
 *   `r = 0, 1, ...`; `max_xor(l)` then covers `a[l..r]`, inclusive.
 * Time: $O(B)$ per operation, $B = 60$.
 * Interface:
 *   `XorBasis xb` is empty: the span is `{0}` and `xb.rank` is 0.
 *   `bool xb.insert(ll x)` returns true if `x` was outside the span:
 *     the span doubles and `rank` grows by 1. It returns false, and
 *     changes nothing, if `x` was already in the span (always for
 *     `x = 0`).
 *   `ll xb.max_xor(ll x = 0)` returns the largest `x ^ v` over all
 *     `v` in the span, so `max_xor()` is the largest subset XOR.
 *     `ll xb.min_xor(ll x)` returns the smallest. On an empty basis
 *     both return `x`.
 *   `bool xb.contains(ll x)` is true iff `x` is the XOR of some
 *     subset of the inserted numbers; `contains(0)` is always true.
 *   `ll xb.kth(ll k)` returns element `k` of the sorted list of the
 *     $2^"rank"$ distinct span elements, 0-indexed: `kth(0)` is 0,
 *     `kth(1)` the smallest nonzero one, `kth((1LL << rank) - 1)`
 *     equals `max_xor()`.
 *   `xb.rank` is the size of the basis. `xb.p[b]` is the basis
 *     vector whose highest set bit is `b`, or 0 if there is none.
 *     The basis is not fully reduced: `p[b]` may contain lower bits
 *     that lead other slots.
 *   `void pb.insert(ll x, int i)` appends `x` as element `i` of the
 *     array. Each `i` must be larger than the one before; start at 0.
 *   `ll pb.max_xor(int l)` returns the largest XOR of a subset of
 *     the elements with index `>= l` inserted so far (0 for the empty
 *     subset, and when `l` is past the last index).
 *   `pb.p[b]` is as in `XorBasis`, and `pb.pos[b]` is the largest `l`
 *     such that `p[b]` is a XOR of elements with index `>= l`.
 * Usage:
 *   XorBasis xb;
 *   bool indep = xb.insert(x); // false: x was in the span
 *   ll best = xb.max_xor(), low = xb.min_xor(y);
 *   bool in = xb.contains(y);
 *   ll v = xb.kth(k); // xb.rank: basis size
 *   PrefixXorBasis pb;
 *   rep(r, 0, n) pb.insert(a[r], r); // then pb.max_xor(l)
 * Tweak: Set `B` to the bit width: at most 63 with `ll`, 30 for
 *   values below $2^30$.
 * Example:
 *   XorBasis xb;
 *   for (ll x : {6, 5, 3, 9}) xb.insert(x); // 1 1 0 1: 3 = 6 ^ 5
 *   // rank 3; kth(0..7) = 0 3 5 6 9 10 12 15, the whole span
 *   ll hi = xb.max_xor(), h8 = xb.max_xor(8); // 15, 14 = 8 ^ 6
 *   ll lo = xb.min_xor(4);                    // 1 = 4 ^ 5
 *   bool c4 = xb.contains(4), c12 = xb.contains(12); // 0, 1
 *   vector<ll> a = {5, 6, 3, 4};
 *   PrefixXorBasis pb;
 *   rep(r, 0, 4) pb.insert(a[r], r);
 *   // pb.max_xor(l) for l = 0..3: 7 7 7 4 (a[l..3])
 *   // Range max-XOR queries [l, r], offline by r.
 *   sort(all(qs), [](auto& p, auto& q) { return p.r < q.r; });
 *   PrefixXorBasis pq;
 *   int done = 0;
 *   for (auto& q : qs) {
 *     while (done <= q.r) pq.insert(a[done], done), done++;
 *     ans[q.id] = pq.max_xor(q.l);
 *   }
 *   // Online: keep a copy of pq after each insertion.
 * Notes: `n` numbers of rank $r$: $2^r$ distinct subset XORs, and
 *   each one (0 included, via the empty set) is the XOR of exactly
 *   $2^(n - r)$ subsets. Non-empty subsets with XOR 0 exist iff
 *   $n > r$; the smallest non-zero span element is `kth(1)`. The
 *   nonzero slots `p[b]` with `pos[b] >= l` of a `PrefixXorBasis`
 *   form a basis of `a[l..r]` (empty slots have `pos[b] = 0` too),
 *   so their count is its rank. For any other query `insert` them
 *   into an `XorBasis` (copying `p` would leave `rank` at 0). As `l`
 *   decreases the span grows only at the `pos[b]`.
 *   Cues: "maximum XOR of a subset", "can x be formed", "number of
 *   distinct XORs", "XOR of a path where edges may repeat" (insert
 *   `d[u] ^ d[v] ^ w` for non-tree edges, answer
 *   `min_xor(d[s] ^ d[t])`), "XOR of chosen segments" (basis of
 *   prefix XORs). See the linear algebra facts.
 * Source: Folklore linear basis; prefix (timestamp) basis from
 *   Codeforces 1100F.
 * Status: stress-tested against span enumeration
 */
#pragma once

struct XorBasis {
  static const int B = 60;
  ll p[B] = {}; // p[b]: vector with top bit b, or 0
  int rank = 0;
  bool insert(ll x) {
    for (int b; x; x ^= p[b])
      if (!p[b = __lg(x)]) return p[b] = x, ++rank;
    return false;
  }
  ll max_xor(ll x = 0) {
    for (int b = B; b--;) x = max(x, x ^ p[b]);
    return x;
  }
  ll min_xor(ll x) {
    for (int b = B; b--;) x = min(x, x ^ p[b]);
    return x;
  }
  bool contains(ll x) { return !min_xor(x); }
  ll kth(ll k) { // pivot bits of the answer spell out k
    ll x = 0;
    for (int b = B, i = rank; b--;)
      if (p[b] && (x >> b & 1) != (k >> --i & 1)) x ^= p[b];
    return x;
  }
};

struct PrefixXorBasis {
  static const int B = 60;
  ll p[B] = {};
  int pos[B] = {}; // each slot keeps the newest vector
  void insert(ll x, int i) {
    for (int b; x; x ^= p[b]) {
      if (!p[b = __lg(x)] || pos[b] < i)
        swap(p[b], x), swap(pos[b], i);
      if (!x) return; // took an empty slot
    }
  }
  ll max_xor(int l) {
    ll x = 0;
    for (int b = B; b--;)
      if (pos[b] >= l) x = max(x, x ^ p[b]);
    return x;
  }
};
