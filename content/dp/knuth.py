"""
Title: Knuth optimisation
Description: The interval DP
  $"dp"[l][r] = w(l, r) + min_(l < k < r) "dp"[l][k] + "dp"[k][r]$
  for all $0 <= l < r <= n$, with $"dp"[i][i + 1] = 0$, in
  $O(n^2)$ instead of $O(n^3)$: the smallest optimal split
  satisfies $"opt"[l][r - 1] <= "opt"[l][r] <= "opt"[l + 1][r]$.
Precondition: `w` satisfies the quadrangle inequality (DP
  techniques) and is monotone, $w(b, c) <= w(a, d)$ for
  $a <= b <= c <= d$. Sums of values over the
  interval, with values $>= 0$, satisfy both.
Time: $O(n^2)$ time and memory; $n = 2000$ takes about 0.4 s
  in PyPy.
Interface:
  `knuth(n, w)` returns the table `dp`, a list of `n + 1` lists of
    `n + 1` ints, for `n >= 0` items numbered `0..n-1`.
  `dp[l][r]`, for `0 <= l < r <= n`, is the least cost of the items
    `l..r-1`: the half-open range `[l, r)` between boundaries `l` and
    `r`. A split `k` cuts it into `[l, k)` and `[k, r)`, both
    non-empty. `dp[i][i + 1] = 0` for a single item, and `dp[0][n]` is
    the answer. Entries with `l >= r` are 0 and mean nothing.
  `w(l, r)` returns an int: the cost paid once when the items `l..r-1`
    become one piece (a merge) or stop being one (a cut). It is called
    once for every `0 <= l`, `r <= n` with `r - l >= 2`, never for a
    single item. It must satisfy
    `w(a, c) + w(b, d) <= w(a, d) + w(b, c)` and `w(b, c) <= w(a, d)`
    for all `a <= b <= c <= d`.
  `opt[l][r]` is the smallest best `k` for `[l, r)`. It is local to the
    function: return it too when the merge order is needed.
Usage:
  # merge adjacent piles; a merge costs the sum of both
  dp = knuth(n, lambda l, r: pre[r] - pre[l])
  ans = dp[0][n]
Tweak: Leaf values: set `dp[i][i + 1]` before the loops; they
  do not change `opt`.
Example:
  >>> from itertools import accumulate
  >>> pre = [0, *accumulate([3, 1, 4, 1, 5])]  # adjacent piles
  >>> dp = knuth(5, lambda l, r: pre[r] - pre[l])
  >>> dp[0][5], dp[1][5], dp[1][3], dp[3][5], dp[2][3]
  (32, 22, 5, 6, 0)
  >>> # Optimal BST on keys searched f[i] times, cost = sum of
  >>> # f[i] * depth (root depth 1). Root k splits [l, k) and
  >>> # [k + 1, r): dp[l][r] covers keys l..r-2 (dp[l][l + 1]
  >>> # is the empty tree), so call knuth(n + 1, ...).
  >>> pre = [0, *accumulate([4, 2, 6, 3])]  # f
  >>> knuth(5, lambda l, r: pre[r - 1] - pre[l])[0][5]
  26
Notes: Signals: merging neighbours where a merge costs the
  total size (slimes, file merging, optimal alphabetic code),
  cutting a stick or string where a cut costs the current
  length (cut positions as boundaries), optimal BSTs. When
  unsure, test both conditions on all quadruples of small
  random inputs. If any two piles may merge (not only
  neighbours), it is Huffman instead: a greedy with a heap.
  Merging `K > 2` piles at once breaks the form; use an
  $O(n^3 / K)$ DP over `(l, r)` alone: `[l, r)` ends as
  $(r - l - 1) mod (K - 1) + 1$ piles, and a split's left part
  as one. The same `opt` bounds speed up layer DPs
  (`dp/dc-opt`).
Source: D. Knuth (1971), F. Yao (1980).
Status: stress-tested against the $O(n^3)$ DP
"""


def knuth(n, w):
  dp = [[0] * (n + 1) for _ in range(n + 1)]
  opt = [[0] * (n + 1) for _ in range(n + 1)]
  for i in range(n):
    opt[i][i + 1] = i
  for l in range(n - 2, -1, -1):
    dl, ol, hi = dp[l], opt[l], opt[l + 1]
    for r in range(l + 2, n + 1):
      lo = max(l + 1, ol[r - 1])
      best, bk = dl[lo] + dp[lo][r], lo
      for k in range(lo + 1, hi[r] + 1):
        v = dl[k] + dp[k][r]
        if v < best:
          best, bk = v, k
      ol[r] = bk
      dl[r] = best + w(l, r)
  return dp
