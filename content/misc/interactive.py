"""
Title: Interactive I/O
Description: `ask(x, y)` prints `? x y`, flushes and reads one
  integer; `reply()` reads the next; `answer(x)` prints `! x`. A
  reply of `-1` or EOF exits with status 0 (WA, not TLE or RE).
Precondition: Replies are integers separated by any whitespace.
  Read the judge only with `reply()` or `input()`, never with
  `sys.stdin.buffer` (the template's way): that waits forever.
Time: 25 to 40 µs of wall time per query: $10^5$ queries take 3
  to 4 s.
Interface:
  `reply()` returns the next whitespace-separated token of stdin as an
    `int`; tokens may share a line or come one per line. It prints
    nothing. At end of input, or if the token is `-1`, it calls
    `sys.exit(0)`. Any other token that is not an integer raises
    `ValueError`.
  `ask(*xs)` prints one line, `?` and then `str` of each argument after
    a space, flushes, and returns `reply()`. It takes any number of
    arguments: `ask(2, 5)` prints `? 2 5`, `ask("add", x)` prints
    `? add 7` for `x = 7`.
  `answer(*xs)` prints the line `! xs...` in the same way and flushes.
    It reads nothing: if the judge then sends a verdict or the next
    test, read it with `reply()`.
  `judge_tokens` holds the tokens of the current line that `reply()`
    has not returned yet, the next one last.
Usage:
  n = reply()  # the judge's input, too
  r = ask(u, k)  # prints "? u k", reads one reply
  a, b = ask(i), reply()  # a reply with two numbers
  answer(x)  # multi-test with a verdict: reply() after it
Tweak: Word replies (`<`, `YES`): return `r`, not `int(r)`; the
  `-1` check still works. If `-1` is a legal reply, drop the
  check. Lists: `ask(*v)`, or `ask(len(v), *v)`.
Example:
  >>> def solve(n):  # hidden x in [1, n]; "? y": is x <= y?
  ...   lo, hi = 1, n  # invariant: lo <= x <= hi
  ...   while lo < hi:
  ...     mid = (lo + hi) // 2  # never asks about hi
  ...     if ask(mid):
  ...       hi = mid
  ...     else:
  ...       lo = mid + 1
  ...   answer(lo)
  >>> import io, sys  # test offline with canned replies:
  >>> sys.stdin = io.StringIO("1 0")  # x = 2
  >>> solve(4)
  ? 2
  ? 1
  ! 2
Notes: Count first: $N$ hidden possibilities and $k$ possible
  replies need $ceil(log_k N)$ queries in the worst case, and
  $ceil(log_k (N\/M))$ if each final answer suits at most $M$ of
  them (one order sorts $binom(n + t - 1, t - 1)$ of the $t^n$
  arrays of length $n$ over $t$ values). A limit equal to that
  bound means every query must split the candidates evenly;
  about $1.7$ times it allows 1/3-2/3 splits (centroids, subtrees
  of a binary tree); a limit linear in $n$
  means $O(1)$ queries per element. Binary search needs an
  invariant, not a monotone array: keep `lo` and `hi` with
  opposite properties (`a[lo] = 0`, `a[hi] = 1`) and let `mid`
  replace the one it matches; this finds a sign change or a
  local minimum (compare `a[mid]` with `a[mid + 1]`). Never
  spend a query on a value you know, such as an endpoint.
  Adaptive judges may change the hidden object as long as the
  replies stay consistent: answer once every candidate still
  consistent accepts the same answer (often long before one is
  left), and do not rely on average-case (random) query counts.
  Non-adaptive judge (object fixed in advance) and queries that
  stay legal when relabelled (sets, pairs; not intervals):
  relabel the elements by a random permutation and undo it in the
  answer. A deterministic strategy then fails each test with its
  failure rate over the relabellings of that test's object, which
  local runs measure; a hidden order of all elements becomes a
  uniformly random permutation.
  Set-valued replies and adaptive judges (transcripts): see the
  constructive note.
  Sorting with a comparator that asks the judge:
  `sorted(a, key=cmp_to_key(cmp))` (from `functools`) uses about
  $n log_2 n$ comparisons. Local testing: an interactor reads
  queries on stdin, writes replies on stdout and the verdict on
  stderr; connect the two with a named pipe (command in Contest
  setup). A hang means a missing flush or a read the other side
  never answers. The best local judge is adversarial: it keeps
  all candidates and replies so that the larger part survives.
  Count your queries and assert the limit. `input()` and `reply()`
  share one buffer, but `sys.stdin.buffer.readline()` does not:
  after `input()` it waits for lines that `input()` already took.
  Group testing ("does X contain a marked item?"): test one
  half, keep it if positive and the other half if not, until one
  item is left; remove it and test the rest again: $k$ marked
  items cost at most $k (ceil(log_2 n) + 1) + 1$ tests. An
  independence oracle ("is X + v independent?") answers "does v
  have a neighbour in X": grow a maximal independent set, find
  each rejected vertex's neighbours in it by group testing (skip
  its first test, on the whole set: it is known positive),
  recurse on the rejected ones; at most
  $n + m (2 + ceil(log_2 n))$ queries. When every reply is a
  known function of the hidden object, keep all consistent
  candidates and ask the query that splits them best; telling
  $k$ behaviours apart needs at most $k - 1$ tests (add one only
  when it splits a group).
  Edge-count replies on a hidden graph: with $e(X)$ the edges
  inside $X$ and $"cut"(X)$ those leaving it, for $v in.not X$:
  $e(X + v) - e(X) = |N(v) inter X|$ and
  $"cut"(X + v) - "cut"(X) = deg v - 2 |N(v) inter X|$. Replies
  $e([l, r])$: take $r = 2, dots, n$ in order; the edges inside
  $[1, r - 1]$ are known, so $e([l, r]) - e([l, r - 1])$ costs one
  query, and the largest $l$ where it is $>= t$ (the $t$-th
  nearest neighbour of $r$ below it) is a binary search:
  $n - 1 + m ceil(log_2 n)$ queries in all. Sign-only replies,
  e.g. of $f(X) = "cut"(X + u) - "cut"(X)$, which falls from
  $deg u$ to $-deg u$ in steps of 0 or 2 as $X$ grows: binary
  search the prefixes of an order of the other vertices for the
  first with $f <= 0$. There $f in {0, -1}$, and if $f = -1$ the
  prefix before has $f = 1$. Adding a vertex to a set with
  $f in {0, 1}$, or removing one from a set with $f in {0, -1}$,
  shows by the sign whether $f$ moved: one query per vertex.
  Few distinct values, replies to "is `a[i] > a[j]`?": a deque
  pass inserts the elements in order, `x` at the front if
  `a[back] > a[x]`, else at the back. It asks $n - 1$ times, sorts
  any two-valued array and ends with every copy of the maximum.
  With $t$ distinct values, $t - 1$ passes sort, each over the
  previous deque without its last element (a maximum, kept at the
  end): $(t - 1) n - binom(t, 2)$ questions.
Source: UCup interactive training packet.
Status: run against a judge process through pipes
"""

import sys

judge_tokens = []


def reply():
  while not judge_tokens:
    line = sys.stdin.readline()  # the buffer input() uses
    if not line:
      sys.exit(0)  # the judge closed the pipe
    judge_tokens.extend(line.split()[::-1])
  r = judge_tokens.pop()
  if r == "-1":
    sys.exit(0)  # the judge rejected a query
  return int(r)


def ask(*xs):
  print("?", *xs, flush=True)
  return reply()


def answer(*xs):
  print("!", *xs, flush=True)
