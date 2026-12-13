/**
 * Title: Lyndon factorization
 * Description: A Lyndon word is strictly smaller than all its
 *   proper suffixes. `duval(s)` splits `s` into Lyndon words
 *   $w_1 >= w_2 >= dots >= w_k$ (the split is unique) and returns
 *   their start indices. `min_rotation(s)` returns the smallest
 *   `i` for which the rotation `s[i, n) + s[0, i)` is
 *   lexicographically smallest.
 * Time: $O(n)$.
 * Interface:
 *   `vi duval(s)` takes a `string` or a vector whose values compare
 *     with `<`, and returns the increasing start indices of the
 *     factors, beginning with 0: factor `j` is `s[st[j], st[j + 1])`
 *     and the last one ends at `n`. Equal factors are listed one by
 *     one. An empty `s` gives an empty vector.
 *   `int min_rotation(s)` takes the same types and returns `r` in
 *     $[0, n)$ such that `s[r, n) + s[0, r)` is the smallest rotation;
 *     when several starts give it, the smallest `r`. 0 for an empty
 *     `s`. `s` is not changed.
 * Usage:
 *   vi st = duval(s); // start of each factor
 *   int suf = st.back(); // smallest suffix: s[suf, n), n >= 1
 *   st.push_back(n); // now factor j is s[st[j], st[j + 1])
 *   int r = min_rotation(s);
 *   rotate(s.begin(), s.begin() + r, s.end());
 * Tweak: Largest rotation: the smallest one with the order flipped
 *   (`-x` for numbers, `'z' + 'a' - c` for letters).
 * Example:
 *   string s = "abbabbaba";
 *   vi st = duval(s); // {0, 3, 6, 8}: abb, abb, ab, a
 *   min_rotation(string("baba")); // 1: abab starts at 1 and 3
 *   min_rotation(string("cabcab")); // 1
 *   // Is it a Lyndon word?
 *   bool lyn = sz(duval(string("aabab"))) == 1; // true
 * Notes: Duval keeps `s[i, j)` as $w^m w'$ with $w$ Lyndon of
 *   length `j - k` and $w'$ a proper prefix of $w$: `s[j] > s[k]`
 *   merges everything into one Lyndon word, `s[j] == s[k]` extends
 *   the period, and `s[j] < s[k]` or the end emits the $m$ copies
 *   of $w$. Facts: a Lyndon word has no non-empty border, so it
 *   is primitive; if $u < v$ are Lyndon, $u v$ is Lyndon; `s`
 *   is Lyndon iff it is strictly smaller than all its other
 *   rotations. The minimal rotation is the canonical form of a
 *   cyclic string: two are equal up to rotation iff their minimal
 *   rotations are, and its start is unique iff `s` is primitive.
 *   Pitfall: the smallest suffix is not always the best start when
 *   more text follows: `a` is the smallest suffix of `aba`, yet
 *   `abac < ac`. Cues: "smallest rotation", "canonical form of a
 *   necklace", "lexicographically smallest result of a cut",
 *   "count substrings smaller than all their suffixes".
 * Source: Duval (1983); UCup Packet 19.
 * Status: stress-tested against brute force
 */
#pragma once

template<class S> vi duval(const S& s) {
  int n = sz(s), i = 0;
  vi res;
  while (i < n) {
    int j = i + 1, k = i;
    for (; j < n && s[k] <= s[j]; j++)
      k = s[k] < s[j] ? i : k + 1;
    for (; i <= k; i += j - k) res.push_back(i);
  }
  return res;
}
template<class S> int min_rotation(const S& s) {
  int n = sz(s), i = 0, ans = 0;
  while (i < n) {
    ans = i;
    int j = i + 1, k = i;
    for (; j < 2 * n && s[k % n] <= s[j % n]; j++)
      k = s[k % n] < s[j % n] ? i : k + 1;
    while (i <= k) i += j - k;
  }
  return ans;
}
