/**
 * Title: Binary trie
 * Description: A multiset of integers in $[0, 2^B)$, stored as a
 *   trie of their bits from the highest bit down, with a count in
 *   every node. `kth(k, x)` is the `k`-th smallest (0-indexed) of
 *   the values $y xor x$ over the stored `y`. So `kth(k)` is the
 *   `k`-th smallest stored value, and `kth(0, x)` and
 *   `kth(size() - 1, x)` are the minimum and maximum xor with `x`.
 *   `count_less(x, k)` counts the stored `y` with $(x xor y) < k$.
 * Precondition: $0 <= x, y < 2^B$. `add(y, -1)` needs `y` stored.
 *   `kth` needs `0 <= k < size()`, so `min_xor` and `max_xor` need
 *   a non-empty trie. `count_less` takes any $k >= 0$.
 * Time: $O(B)$ per operation. Memory: at most
 *   $n (B + 2 - log_2 n)$ nodes of 12 bytes (35 MB for $2 dot 10^5$
 *   values with $B = 30$).
 * Interface:
 *   `BinaryTrie tr` is an empty multiset. `B` is a constant of the
 *     struct, 30 as printed; every stored value and every `x` must
 *     be in $[0, 2^B)$.
 *   `tr.add(y, c)` inserts `c` copies of `y` when `c > 0`, and erases
 *     `-c` copies when `c < 0`. Erasing more copies than are stored
 *     is not detected and makes later answers wrong.
 *   `tr.size()` returns the number of stored values, copies counted.
 *   `tr.kth(k, x)` sorts the numbers `y ^ x` over all stored `y`
 *     (copies counted) and returns the one at index `k`, for
 *     `0 <= k < size()`. It returns the xor, not `y`; the stored
 *     value behind it is the result `^ x`. `x` defaults to 0:
 *     `tr.kth(k)` is the `k`-th smallest stored value.
 *   `tr.min_xor(x)` returns the smallest `y ^ x` over stored `y` and
 *     `tr.max_xor(x)` the largest. On an empty trie they return
 *     $2^B - 1$ and 0, which mean nothing: test `size()` first.
 *   `tr.count_less(x, k)` returns the number of stored `y` (copies
 *     counted) with `(y ^ x) < k`, for any `k >= 0`; it is `size()`
 *     for $k >= 2^B$. So `count_less(0, k)` counts the values `< k`
 *     and `count_less(y, 1)` the copies of `y`.
 * Usage:
 *   BinaryTrie tr;
 *   tr.add(y, 1); tr.add(y, -1); // insert, erase one copy
 *   ll lo = tr.min_xor(x), hi = tr.max_xor(x);
 *   ll v = tr.kth(k); int c = tr.count_less(x, k);
 *   int copies = tr.count_less(y, 1); // count of y
 * Tweak: Values up to $2^60$: `B = 60`. Near the memory limit,
 *   `reserve` `n * B + 2` nodes in `ch` and `cnt` first: vector
 *   growth briefly needs twice the memory. For many tries (one
 *   per prefix or subtree), share the pool with one root each,
 *   copying the path on `add` for a persistent version.
 * Example:
 *   BinaryTrie tr;
 *   for (ll y : {1, 4, 5, 5}) tr.add(y, 1);
 *   tr.max_xor(2);       // 7 = 5 ^ 2
 *   tr.min_xor(4);       // 0 = 4 ^ 4
 *   tr.kth(2);           // 5: index 2 of sorted 1 4 5 5
 *   tr.count_less(1, 2); // 1: only 1 ^ 1 = 0 is below 2
 *   tr.count_less(5, 1); // 2 copies of 5
 *   tr.add(5, -2);       // stored: 1 4
 *   tr.kth(0, 3);        // 2 = 1 ^ 3; kth(1, 3) is 7 = 4 ^ 3
 *   // Max xor of a subarray: best p[i] ^ p[j] over prefix xors.
 *   vector<ll> arr{8, 1, 2, 12};
 *   BinaryTrie pre;
 *   ll p = 0, best = 0;
 *   pre.add(0, 1);
 *   for (ll a : arr) {
 *     p ^= a;
 *     best = max(best, pre.max_xor(p));
 *     pre.add(p, 1);
 *   } // best = 15 = 1 ^ 2 ^ 12
 *   // Pairs i < j with arr[i] ^ arr[j] < 4.
 *   BinaryTrie seen;
 *   ll pairs = 0;
 *   for (ll a : arr) pairs += seen.count_less(a, 4), seen.add(a, 1);
 *   // pairs = 1: only 1 ^ 2 = 3
 * Notes: Think of it for "maximum xor of a pair", "maximum xor of
 *   a subarray" (prefix xors), "k-th smallest pairwise xor" (binary
 *   search on the answer with `count_less`), and online "minimum
 *   xor with any stored value". To make bit `i` of `y ^ x` a 0, a
 *   walk goes to the child labelled with bit `i` of `x`; the other
 *   child makes it a 1. `kth` takes the other child when the first
 *   one holds at most `k` values. Erasing only decrements counts,
 *   so empty nodes stay; a count of 0 means missing. When a query
 *   may only use the `y` from an index range `[l, r)`, use a
 *   persistent trie (one root per prefix, subtract the counts of
 *   two versions) or sort the queries offline. "Max xor of any
 *   subset" is a different problem: use a linear basis over
 *   $FF_2$.
 * Source: Folklore.
 * Status: stress-tested against brute force
 */
#pragma once

struct BinaryTrie {
  static constexpr int B = 30;
  vector<array<int, 2>> ch; // node 0 is null, node 1 the root
  vi cnt;
  BinaryTrie() : ch(2), cnt(2) {}
  void add(ll y, int c) { // c copies; c < 0 erases
    int v = 1;
    cnt[v] += c;
    for (int i = B; i--;) {
      int b = y >> i & 1;
      if (!ch[v][b])
        ch[v][b] = sz(cnt), ch.push_back({}), cnt.push_back(0);
      cnt[v = ch[v][b]] += c;
    }
  }
  int size() { return cnt[1]; }
  ll kth(int k, ll x = 0) { // k-th smallest y ^ x
    ll res = 0;
    for (int i = B, v = 1; i--;) {
      int b = x >> i & 1, c = cnt[ch[v][b]];
      if (c <= k) k -= c, b ^= 1, res |= 1LL << i;
      v = ch[v][b];
    }
    return res;
  }
  ll min_xor(ll x) { return kth(0, x); }
  ll max_xor(ll x) { return kth(size() - 1, x); }
  int count_less(ll x, ll k) { // #y with (x ^ y) < k
    if (k >> B) return size();
    int res = 0;
    for (int i = B, v = 1; i-- && v;) {
      int b = x >> i & 1;
      if (k >> i & 1) res += cnt[ch[v][b]], b ^= 1;
      v = ch[v][b];
    }
    return res;
  }
};
