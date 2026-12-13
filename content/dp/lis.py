"""
Title: Longest increasing subsequence
Description: Returns the indices of one longest strictly
  increasing subsequence of `a`, in increasing order.
Precondition: Values only need `<`. `a` may be empty.
Time: $O(n log n)$.
Interface:
  `lis(a)` returns a list of 0-indexed positions
    `idx[0] < idx[1] < ...` with `a[idx[0]] < a[idx[1]] < ...`, as many
    as possible, so `len(idx)` is the LIS length. It is `[]` for an
    empty `a`. Equal values never chain. Of all longest subsequences
    it returns one whose last value is smallest. `a` is not changed.
Usage:
  idx = lis(a)  # a[idx[0]] < a[idx[1]] < ...
  length = len(idx)
Tweak: Longest non-decreasing: `bisect_right` instead of
  `bisect_left`. Decreasing: negate the values. Length of the
  longest one ending at each `i`: it is `k + 1` inside the loop.
Example:
  >>> a = [3, 1, 4, 1, 5, 9, 2, 6]
  >>> idx = lis(a)
  >>> idx, [a[i] for i in idx]
  ([1, 2, 4, 7], [1, 4, 5, 6])
  >>> lis([2, 2, 2]), lis([])  # strict, so length 1
  ([2], [])
  >>> # Envelopes nested strictly in both width and height:
  >>> # equal widths sorted by height down never chain.
  >>> env = [(5, 4), (6, 4), (6, 7), (2, 3)]
  >>> env.sort(key=lambda e: (e[0], -e[1]))
  >>> len(lis([h for w, h in env]))
  3
Notes: `tail[k]` is the smallest last value of an increasing
  subsequence of length `k + 1` seen so far; it stays sorted.
  Cues: the fewest deletions that make an array strictly
  increasing is `n - LIS` (non-decreasing: the Tweak). The fewest
  changes that make it strictly increasing, with any integers
  allowed, is `n` minus the longest non-decreasing subsequence of
  `a[i] - i` (if values must stay `>= 1`, first drop every `i`
  with `a[i] <= i`). Dilworth: the fewest non-increasing
  subsequences that cover `a` equals the LIS length. Pairs
  ordered in two coordinates: sort by one, LIS on the other, with
  the tie order chosen as in the Example. With `end[i]` the
  length of the longest one ending at `i` and `start[i]` the
  longest one starting at `i` (run on the reversed, negated
  list), `i` lies in some LIS iff
  $"end"[i] + "start"[i] - 1 = L$, and in every LIS iff also no
  other such `j` has the same `end[j]`. Counting LIS: a Fenwick
  tree over values storing (length, count). Tuples work as
  values, but ints are about 1.7 times faster in PyPy.
Source: kactl LIS (CC0).
Status: stress-tested against an $O(n^2)$ DP
"""

from bisect import bisect_left


def lis(a):
  tail, at = [], []  # at[k]: index of tail[k]
  prev = [-1] * len(a)
  for i, x in enumerate(a):
    k = bisect_left(tail, x)
    if k == len(tail):
      tail.append(x)
      at.append(i)
    else:
      tail[k] = x
      at[k] = i
    if k:
      prev[i] = at[k - 1]
  res, i = [], at[-1] if at else -1
  while i >= 0:
    res.append(i)
    i = prev[i]
  return res[::-1]
