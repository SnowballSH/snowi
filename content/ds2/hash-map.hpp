/**
 * Title: Hash map
 * Description: `SafeHash`: seeded splitmix64 for `unordered_map`
 *   and `gp_hash_table`. An integer's default hash is itself and
 *   `gp_hash_table` keeps only its low bits, so multiples of $2^k$
 *   collide.
 * Precondition: Integer keys (up to 64 bits) or pairs of them.
 *   With `gp_hash_table`, do not define `_GLIBCXX_DEBUG`: it then
 *   checks the whole table on every operation (400 keys: a minute).
 * Time: $O(1)$ expected per operation. $10^6$ random keys:
 *   `reserve` halves the time of `unordered_map`, `gp_hash_table`
 *   takes about a third of it (presizing saves a third more), and
 *   `map` takes 4 times as long.
 * Interface:
 *   `SafeHash` is the hash argument of a container: the third template
 *     argument of `unordered_map<K, V, SafeHash>` and
 *     `gp_hash_table<K, V, SafeHash>`, the second of
 *     `unordered_set<K, SafeHash>`. You never call it yourself.
 *   `K` is an integer type of at most 64 bits (`int`, `ll`, `char`,
 *     `uint64_t`; negative keys are fine), or `pair<A, B>` where
 *     `B` is such an integer type and `A` is one too or again such
 *     a pair: `pii`, `pair<ll, ll>`, `pair<pii, ll>`. A pair in the
 *     second place (`pair<ll, pii>`) does not compile.
 *   `gp_hash_table<K, V, SafeHash> g` has `g[k]` (a reference to the
 *     value of `k`; an absent `k` is inserted first with `V()`, 0
 *     for numbers), `g.find(k)` (`g.end()` when absent; else
 *     `->second` is the value), `g.erase(k)`, `g.size()`,
 *     `g.clear()` and iteration over `{key, value}` pairs in no
 *     useful order. It has no `count` and no `reserve`.
 *   `gp_hash_table<K, null_type, SafeHash> s` is a set: `s.insert(k)`,
 *     `s.find(k) != s.end()`, `s.erase(k)`.
 *   `SafeHash::mix(x)` is plain splitmix64 on a `uint64_t`, the same
 *     in every run. The seeded hash of an integer `x` is
 *     `SafeHash()(x) = mix(x + seed)`, with `seed` read from the
 *     clock once per run.
 * Usage:
 *   unordered_map<ll, int, SafeHash> cnt;
 *   cnt.reserve(1 << 20); // before inserting ~1e6 keys
 *   gp_hash_table<ll, int, SafeHash> g; // faster
 *   unordered_map<pii, int, SafeHash> grid; // pair keys
 * Tweak: Tuples: nest pairs on the left (`pair<pii, ll>`) or chain
 *   through `(*this)` like the pair overload. $10^6$ keys:
 *   presize a `gp_hash_table` with `({}, {}, {}, {}, {1 << 21})`;
 *   it grows when half full.
 * Example:
 *   gp_hash_table<ll, int, SafeHash> cnt;
 *   for (ll x : {7LL, 1LL << 40, 7LL}) cnt[x]++;
 *   cnt[7];                   // 2
 *   cnt.find(5) == cnt.end(); // true: 5 is not a key
 *   cnt[5];                   // 0, and now 5 is a key
 *   sz(cnt);                  // 3
 *   cnt.erase(5);             // back to 2 keys
 *   unordered_map<pii, int, SafeHash> grid;
 *   grid[{-3, 4}]++;
 *   grid.count({-3, 4}); // 1
 *   grid.count({4, -3}); // 0: the order in the pair matters
 * Notes: Use it on judges with hacks (Codeforces) or when keys are
 *   structured (multiples of a power of two, grid coordinates):
 *   `gp_hash_table` hashes with a mask, so even ordinary keys like
 *   `x << 20` collide without a mixing hash. Iteration order is
 *   random and changes between runs with this seed. The pair
 *   overload is a template, so `pair<ll, ll>` is never truncated
 *   to `pii`. Never combine parts with the unseeded `mix`: with
 *   `mix(a) ^ b`, keys `(a, mix(a) ^ C)` all collide. A sorted
 *   vector with `lower_bound`, or coordinate compression into an
 *   array, is often faster than any hash map.
 * Source: splitmix64 (Vigna); the seeded hash from neal's
 *   Codeforces blog on hacking `unordered_map`; kactl (CC0).
 * Status: stress-tested against map; spread checked on bad keys
 */
#pragma once
#include <ext/pb_ds/assoc_container.hpp>
using namespace __gnu_pbds;

struct SafeHash {
  static uint64_t mix(uint64_t x) { // splitmix64
    x += 0x9e3779b97f4a7c15;
    x = (x ^ (x >> 30)) * 0xbf58476d1ce4e5b9;
    x = (x ^ (x >> 27)) * 0x94d049bb133111eb;
    return x ^ (x >> 31);
  }
  size_t operator()(uint64_t x) const {
    static const uint64_t seed =
        chrono::steady_clock::now().time_since_epoch().count();
    return mix(x + seed);
  }
  template<class A, class B>
  size_t operator()(const pair<A, B>& p) const {
    return (*this)((*this)(p.first) ^ p.second);
  }
};
