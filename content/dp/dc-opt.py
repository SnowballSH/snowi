"""
Title: Divide-and-conquer optimization
Description: Compute one DP layer by splitting the range of `i`.
  For `1 <= i < n`, minimize `old[j] + cost(j, i)` over `0 <= j < i`.
Precondition: `n >= 1`. Break ties by choosing the smallest `j`.
  This index must never decrease as `i` grows. The quadrangle
  inequality guarantees this.
  Use `INF = 1 << 62` for unreachable states. Keep all
  finite optima below `INF` and group costs nonnegative since
  the code adds them even to `INF`.
Time: $O(n log n)$ calls to `cost` per layer; about
  $10^7$ calls per second in PyPy.
Interface:
  `dc_layer(old, cost)` returns a
    new list of the same length as `old`. Entry 0 is `INF`.
    Each other entry is the minimum above, capped at `INF`.
    The function leaves `old` unchanged and omits the argmins.
  `cost(j, i)` returns the cost of one nonempty group
    `[j, i)`. Calls can come in any order, even for unreachable `j`.
    The quadrangle inequality requires
    `cost(a, c) + cost(b, d) <= cost(a, d) + cost(b, c)`
    for `0 <= a <= b < c <= d < n`.
  `dp = dc_layer(dp, cost)` computes one more group. Start with
    `dp[0] = 0` and `INF` elsewhere. After `K` layers, `dp[i]` is
    the minimum cost to split the first `i` elements into exactly
    `K` nonempty groups, or `INF` if `i < K`. For negative costs,
    add a constant `C` to every group cost to make it nonnegative.
    Subtract `K * C` from each finite answer.
Usage:
  # dp[i]: best split of the first i elements; cost(j, i)
  # is the cost of one group [j, i).
  dp = [1 << 62] * (n + 1)
  dp[0] = 0
  for _ in range(K):
    dp = dc_layer(dp, cost)  # dp[n]: K groups
Tweak: Only some `i` needed, or `j <= i` allowed: change the first
  stack entry and the scan bound `m`.
Example:
  >>> a = [4, 1, 3, 2, 5]  # K groups, sum of squared group sums
  >>> pre = [0]
  >>> for x in a: pre.append(pre[-1] + x)
  >>> cost = lambda j, i: (pre[i] - pre[j]) ** 2
  >>> dp = [1 << 62] * 6
  >>> dp[0] = 0
  >>> for K in range(1, 4):
  ...   dp = dc_layer(dp, cost)
  ...   print(K, dp[5])
  1 225
  2 113
  3 75
  >>> dp[2] == 1 << 62, dp[3]  # i < K is unreachable
  (True, 26)
Notes: The quadrangle inequality says that two crossing
  intervals cost at most as much as the nested pair on the same
  four endpoints. It holds for $f(S_i - S_j)$ with $f$
  convex and $S$ non-decreasing (squared sums), for "pairs
  inside the group" counts such as inversions or equal pairs,
  and for sums of such costs. When unsure, brute-force the
  smallest optimal `j` on small cases and check that it never
  decreases. Costs that are
  not $O(1)$ (equal pairs in `[j, i)` for a minimum, distinct
  values for a maximum): keep a window with add/remove like Mo's
  algorithm and move it to `[j, i)` inside `cost`; the scans move
  it $O(n log n)$ per layer. To rebuild the groups, store `best`
  for every `m` of every layer. If the cost has the quadrangle
  inequality, the answer for exactly `K` groups is convex in
  `K`, so the Aliens trick (`dp/wqs`) with a fast inner DP avoids
  the factor `K`. This snippet does not apply to
  $"dp"[i] = min_(j < i) "dp"[j] + "cost"(j, i)$ on a single
  array, where `dp[j]` is still unknown: use CDQ divide and
  conquer on `i`, or a deque of candidates with binary search.
  All `K` layers in $O(n^2)$: Knuth's bound
  $"opt"_(k - 1)[i] <= "opt"_k [i] <= "opt"_k [i + 1]$, `i`
  filled downward.
Source: Classic; cp-algorithms "Divide and Conquer DP".
Status: stress-tested against an $O(n^2)$ DP
"""


def dc_layer(old, cost):
  n = len(old)
  res = [1 << 62] * n
  # Solve i in [l, r) knowing the optimal j lies in [lo, hi].
  stack = [1, n, 0, n - 1]
  while stack:
    hi = stack.pop()
    lo = stack.pop()
    r = stack.pop()
    l = stack.pop()
    if l >= r:
      continue
    m = (l + r) >> 1
    best, val = lo, old[lo] + cost(lo, m)
    for j in range(lo + 1, min(m, hi + 1)):
      v = old[j] + cost(j, m)
      if v < val:
        best, val = j, v
    if val < res[m]:
      res[m] = val
    stack += (l, m, lo, best, m + 1, r, best, hi)
  return res
