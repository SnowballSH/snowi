/**
 * Title: Ordered set
 * Description: A `set` with order statistics, from the GNU
 *   policy-based data structures: `find_by_order(k)` is an
 *   iterator to the `k`-th smallest key (0-indexed, `end()` if
 *   `k >= size()`) and `order_of_key(x)` counts the keys `< x`.
 * Precondition: Keys are distinct under `less<T>`: inserting an
 *   existing key does nothing. Do not define `_GLIBCXX_DEBUG`:
 *   pb_ds then checks the whole tree on every operation (400
 *   inserts: 30 s).
 * Time: $O(log n)$ per operation.
 * Interface:
 *   `Tree<T> t` is an empty set of distinct keys of type `T`, ordered
 *     by `<`. Everything of `std::set` works: `insert`, `erase`,
 *     `find`, `lower_bound`, `upper_bound`, `size`, and iteration
 *     in increasing order.
 *   `t.insert(x)` adds `x`. If `x` is already stored, nothing changes
 *     and `.second` of the result is false.
 *   `t.erase(x)` removes the key `x` and returns 1, or returns 0 if
 *     `x` is not stored. `t.erase(it)` removes the key at iterator
 *     `it`.
 *   `t.order_of_key(x)` returns the number of stored keys strictly
 *     less than `x`. `x` need not be stored; if it is, this is its
 *     0-indexed rank.
 *   `t.find_by_order(k)` returns an iterator to the key that has
 *     exactly `k` smaller keys (`k = 0`: the minimum), and `t.end()`
 *     when `k >= t.size()`. Check that before dereferencing.
 *   `Tree<pii> ms` works as a multiset of ints: store `{x, id}` with a
 *     different `id` for every insert. `{x, INT_MIN}` sorts before
 *     all copies of `x` and `{x, INT_MAX}` after them, so
 *     `order_of_key` of these counts the values `< x` and `<= x`,
 *     and `find_by_order(k)->first` is the `k`-th smallest value.
 *   `t.join(t2)` moves every key of `t2` into `t` and leaves `t2`
 *     empty. All keys of one set must be less than all keys of the
 *     other; if not, it throws and changes neither set.
 *   `t.split(x, t2)` keeps the keys `<= x` in `t` and moves the keys
 *     `> x` into `t2`. Whatever `t2` held before is discarded.
 * Usage:
 *   Tree<int> t; t.insert(x); t.erase(x);
 *   int k = t.order_of_key(x); // keys < x
 *   int y = *t.find_by_order(k); // k-th smallest
 *   Tree<pii> ms; int id = 0; // multiset of ints
 *   ms.insert({x, id++});
 *   ms.erase(ms.lower_bound({x, INT_MIN})); // needs x in ms
 *   ms.order_of_key({x, INT_MIN}); // values < x
 * Tweak: Map with order statistics: `null_type` becomes the mapped
 *   type, then `t[key] = v` works. Never `less_equal` for a
 *   multiset: `find`, `erase` and `lower_bound` then misbehave.
 * Example:
 *   Tree<int> t;
 *   for (int x : {10, 20, 30}) t.insert(x);
 *   t.order_of_key(20);            // 1
 *   t.order_of_key(25);            // 2: 10 and 20 are smaller
 *   *t.find_by_order(2);           // 30
 *   t.find_by_order(3) == t.end(); // true
 *   // Inversions online: elements before a[i] that exceed it.
 *   vi a{3, 1, 2, 3, 1};
 *   Tree<pii> seen;
 *   ll inv = 0;
 *   rep(i, 0, sz(a)) {
 *     inv += i - seen.order_of_key({a[i], INT_MAX});
 *     seen.insert({a[i], i});
 *   } // inv = 5
 *   Tree<int> t2;
 *   t.split(15, t2); // t = {10}, t2 = {20, 30}; O(|t2|)
 *   t.join(t2);      // t = {10, 20, 30}, t2 = {}; O(log n)
 * Notes: Think of it for "the k-th smallest of a changing set",
 *   "how many stored values are below x", the median of a sliding
 *   window, or Josephus-style "remove the k-th remaining". Speed
 *   is close to `set`. If all values are known offline, a Fenwick
 *   tree over compressed values (`lower_bound` gives the k-th)
 *   does the same with less memory. `join` throws if the key
 *   ranges overlap; `split` counts the part it moves, so it is
 *   linear in that part, not logarithmic.
 * Source: kactl OrderStatisticTree (CC0); GNU libstdc++ pb_ds.
 * Status: stress-tested against a sorted vector
 */
#pragma once
#include <ext/pb_ds/assoc_container.hpp>
#include <ext/pb_ds/tree_policy.hpp>
using namespace __gnu_pbds;

template<class T> using Tree =
    tree<T, null_type, less<T>, rb_tree_tag,
         tree_order_statistics_node_update>;
