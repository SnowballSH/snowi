/**
 * Title: Z-function
 * Description: `z[i]` is the length of the longest common prefix of
 *   `s` and its suffix `s[i, n)`. By convention `z[0] = n`.
 * Time: $O(n)$.
 * Interface:
 *   `vi z_function(s)` takes a `string` or a vector and returns `z`
 *     with `sz(s)` entries. `z[i]` is the largest `k` with
 *     `s[0, k) == s[i, i + k)`, so `0 <= z[i] <= n - i`; the two
 *     pieces may overlap. `z[0] = n` (some libraries store 0 there).
 *     An empty `s` gives an empty vector.
 * Usage:
 *   vi z = z_function(s);
 *   // pat occurs at i in s iff zt[m + 1 + i] == m, m = sz(pat):
 *   vi zt = z_function(pat + '#' + s); // '#' in neither
 * Example:
 *   string s = "abaabaab", t = "abx";
 *   int n = sz(s);
 *   vi z = z_function(s); // {8, 0, 1, 5, 0, 1, 2, 0}
 *   // p is a period of s iff p == n or z[p] == n - p:
 *   vi per;
 *   rep(p, 1, n + 1) if (p == n || z[p] == n - p) per.push_back(p);
 *   // per = {3, 6, 8}
 *   // LCP of t with every suffix of s: z of t + '#' + s.
 *   vi zt = z_function(t + '#' + s);
 *   // lcp(t, s[i, n)) = zt[sz(t) + 1 + i]: 2 0 1 2 0 1 2 0
 * Notes: `z[i]` compares one suffix with the whole string; the
 *   prefix function `pi` compares prefixes with their borders. Both
 *   carry the same information: `p < n` is a period iff
 *   `z[p] = n - p`, iff `n - p` is on the border chain of `pi`;
 *   `p = n` is always a period and has no `z[p]`. To get `pi`
 *   from `z`: for each `i >= 1` set
 *   `pi[i + z[i] - 1] = max(.., z[i])`, then from right to left
 *   `pi[i] = max(pi[i], pi[i + 1] - 1)`. Reach for Z when you
 *   need the LCP of `s`, or of a pattern `t`, with every suffix at
 *   once: matching, the longest prefix of `t` starting at each
 *   position, comparing `s[i, n)` with `t` in $O(1)$ (LCP, then
 *   one character), and on reversed strings the longest common
 *   suffix. Distinct substrings in $O(n^2)$: after appending `c`
 *   to `s`, the new substrings are the prefixes of `u`, the
 *   reverse of `s + c`, longer than $max_(i >= 1) z_u [i]$.
 * Source: Gusfield, Algorithms on Strings, Trees and Sequences
 *   (1997); kactl Zfunc (CC0).
 * Status: stress-tested against brute force
 */
#pragma once

template<class S> vi z_function(const S& s) {
  int n = sz(s);
  vi z(n);
  if (n) z[0] = n;
  for (int i = 1, l = 0, r = 0; i < n; i++) {
    if (i < r) z[i] = min(r - i, z[i - l]);
    while (i + z[i] < n && s[z[i]] == s[i + z[i]]) z[i]++;
    if (i + z[i] > r) l = i, r = i + z[i];
  }
  return z;
}
