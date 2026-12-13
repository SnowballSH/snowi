/**
 * Title: String hashing
 * Description: Polynomial hash of `s[l, r)` in $O(1)$:
 *   $sum_(i = l)^(r - 1) s_i B^(r - 1 - i) mod M$ with the prime
 *   $M = 2^61 - 1$ and a random base $B$ shared by all instances,
 *   so substrings of different strings compare too. Different
 *   strings of length $n$ collide with probability at most
 *   $n / M approx n dot 4.3 dot 10^(-19)$.
 * Precondition: Values in $[0, M)$; cast chars above 127 to
 *   `unsigned char`. Compare hashes of equal lengths only.
 * Time: $O(n)$ to build, $O(1)$ per `get`.
 * Interface:
 *   `StrHash hs(s)` takes a `string` or a vector of integers, `n =
 *     sz(s)`. Each value is converted to `uint64_t` and must then be
 *     below $M$; a negative `char` or `int` is not.
 *   `hs.get(l, r)` returns the hash of `s[l, r)` for
 *     `0 <= l <= r <= n`, 0-indexed: a `uint64_t` in $[0, M)$, and 0
 *     when `l == r`. Equal strings always have equal hashes, also
 *     across different `StrHash` objects.
 *   `hs.h[i]` is the hash of the prefix `s[0, i)` and `hs.pw[i]` is
 *     $B^i mod M$; both have `n + 1` entries.
 *   `StrHash::mul(a, b)` returns $a b mod M$ for `a, b < M`, and
 *     `StrHash::norm(x)` reduces `x < 2M` into $[0, M)$.
 *   `StrHash::B` is the base: drawn once when the program starts, so
 *     hashes differ from run to run.
 * Usage:
 *   StrHash hs(s); // string or vector<int>
 *   bool eq = hs.get(a, a + len) == hs.get(b, b + len);
 * Tweak: Hash of `x` followed by `y`, where `y` has length
 *   `k <= n`: `hs.norm(hs.mul(x, hs.pw[k]) + y)`. Keys of mixed
 *   lengths: `pair(hash, len)`.
 * Example:
 *   string s = "abracadabra";
 *   int n = sz(s);
 *   StrHash hs(s);
 *   hs.get(0, 4) == hs.get(7, 11); // true: both are "abra"
 *   // Longest common prefix of s[a, n) and s[b, n):
 *   auto lcp = [&](int a, int b) {
 *     int lo = 0, hi = n - max(a, b);
 *     while (lo < hi) {
 *       int mid = (lo + hi + 1) / 2;
 *       if (hs.get(a, a + mid) == hs.get(b, b + mid)) lo = mid;
 *       else hi = mid - 1;
 *     }
 *     return lo;
 *   };
 *   lcp(0, 7); // 4
 *   // With k = lcp(a, b): s[a, n) < s[b, n) iff k < n - b &&
 *   //   (k == n - a || s[a + k] < s[b + k]).
 *   StrHash rev(string(s.rbegin(), s.rend()));
 *   // s[l, r) is a palindrome iff it equals its mirror image:
 *   hs.get(3, 6) == rev.get(n - 6, n - 3); // true: "aca"
 * Notes: Why the bound holds: for two different strings the
 *   difference of the polynomials has at most $n - 1$ roots among
 *   the $M$ bases, so $q$ comparisons fail with probability at most
 *   $q n / M$. Never hash modulo $2^64$ by overflow: a Thue-Morse
 *   string of length 2048 and its complement collide for every odd
 *   base, and even bases only see the last 64 characters. Fixed
 *   bases are hackable, and a single modulus near $10^9$ fails by
 *   the birthday bound once about $10^5$ hashes are compared all
 *   against all. Palindrome test of `s[l, r)`: compare with
 *   `rev.get(n - r, n - l)` on the reversed string. Under point
 *   updates keep the hashes in a Fenwick or segment tree. LCP in
 *   $O(log n)$ (Example) sorts suffixes or rotations in
 *   $O(n log^2 n)$, a cheap substitute for a suffix array. 2D
 *   patterns: hash each row, then hash the column of row hashes
 *   with a second base. Cues: "count distinct substrings of length
 *   `k`" (sort the hashes), many "is `s[l, r)` equal to `t[x, y)`"
 *   queries, huge implicitly defined strings (a block repeated $q$
 *   times hashes to a geometric sum).
 * Source: Karp, Rabin (1987); $2^61 - 1$ multiply-reduce as in
 *   common competitive programming libraries.
 * Status: stress-tested against exact strings and an independent
 *   evaluation
 */
#pragma once

struct StrHash {
  typedef uint64_t ull;
  static constexpr ull M = (1ULL << 61) - 1;
  static ull norm(ull x) { return x >= M ? x - M : x; }
  static ull mul(ull a, ull b) {
    __uint128_t c = (__uint128_t)a * b;
    return norm((ull)(c >> 61) + (ull)(c & M));
  }
  static inline const ull B = [] {
    auto seed = chrono::steady_clock::now().time_since_epoch();
    return mt19937_64(seed.count())() % M;
  }();
  vector<ull> h, pw;
  template<class S> StrHash(const S& s)
      : h(sz(s) + 1), pw(sz(s) + 1, 1) {
    rep(i, 0, sz(s)) {
      h[i + 1] = norm(mul(h[i], B) + s[i]);
      pw[i + 1] = mul(pw[i], B);
    }
  }
  ull get(int l, int r) { // s[l, r)
    return norm(h[r] + M - mul(h[l], pw[r - l]));
  }
};
