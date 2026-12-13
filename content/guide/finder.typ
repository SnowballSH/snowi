#import "/typst/notes.typ": *

Start with the constraints. Estimate how many states, transitions,
or queries you can afford, then look for a way to reduce the most
expensive part.

=== Step 1: Estimate the budget
#table(
  columns: (auto, auto, 1fr),
  [*$n$ up to*], [*time*], [*typical tools*],
  [9–11], [$n!$], [permutations, backtracking],
  [20–25], [$n 2^n$, $2^n$], [bitmask DP, subset enumeration],
  [500], [$n^3$], [interval DP, Floyd-Warshall, Hungarian],
  [5000], [$n^2$], [all pairs, 2D DP],
  [$10^5$], [$n sqrt(n)$], [Mo, square-root decomposition],
  [$10^5$–$10^6$], [$n log n$], [sort, trees, sweeps],
  [$10^(12)$], [$sqrt(n)$], [divisors, floor blocks],
  [$10^18$], [$log n$, $O(1)$], [formula, matrix power, binary search],
)
#box[C++] runs about $10^8$ simple operations per second, and PyPy
3 to 10 times fewer. At $n approx 40$, try meet in the middle. For
multiple test cases, sum the work over all cases. Small values or a
small $k$ are budgets too (index by value, $2^k$ states). Check
memory too. At $n = 25$, even one 64-bit value per subset takes
256 MiB.

=== Step 2: Identify the task
#fact[A. Count][Can you count each object exactly once by fixing
  a construction order? For a sum or expectation, try counting
  each element's contribution. Can you count the complement?
  For all $k$ at once, look for a convolution. For a huge
  parameter, check whether the answer is a polynomial in it.
  _Counting formulas_, _Probability and expectation_,
  `combo/binom`, `poly/ntt`, `poly/lagrange`, `linalg/matrix`.]
#fact[B. Optimize][Can you test whether a target is feasible?
  If feasibility is monotone, binary search the target. Can you
  prove a greedy order by swapping adjacent choices? For exactly
  $k$ choices, check convexity before trying WQS. Is it a graph
  problem in disguise: shortest path, MST, flow, or cut?
  _DP techniques_, `dp/dc-opt`, `dp/wqs`, `ds/li-chao`,
  `graph/dijkstra`, `ds/dsu`, `flow/min-cost-flow`,
  `misc/ternary-search`.]
#fact[C. Decide or construct][What invariant rules out impossible
  cases? Can you construct an answer for every remaining case?
  For two choices per item with pairwise conflicts, try 2-SAT.
  For distinct representatives, try matching and Hall's theorem.
  For "use every edge once," check degrees (Euler).
  `graph/two-sat`, `flow/hopcroft-karp`, _Flow and cut modeling_,
  `graph/euler-path`, _Graph theory facts_.]
#fact[D. Answer queries][Can you reorder the queries or reverse
  time? For a segment tree, what does each node store and how do
  you merge two adjacent ranges? For paths or subtrees, try HLD
  or an Euler tour. `ds/fenwick`, `ds/segtree`, `ds/lazy-segtree`,
  _Designing a segment tree node_, `ds/sparse-table`, `tree/lca`,
  `tree/hld`, `offline/mo`.]
#fact[E. Play a game][Can you pair moves by symmetry? For a sum of
  independent impartial games under normal play, XOR their Grundy
  values. Compute small positions to look for patterns. _Game theory_.]

=== Step 3: Check the fit
Estimate how many iterations the inner loop will run. Check that
your approach gives the sample answers. If the idea works but is
too slow, keep it and use step 4 to reduce the work.

=== Step 4: Reformulate the problem
- Count the complement. For example, subtract the number of
  all-one intervals from the total to count intervals with a zero
  in a binary array.
- Count how often each element or pair contributes. A DP can
  track both the number of solutions and their total score.
- Compress runs of equal values. If feasible states form an
  interval, keep its endpoints. A prefix needs only one endpoint.
- If coordinates or bits are independent, solve each separately.
  Multiply counts or add costs.
- To sort a permutation with arbitrary swaps, the minimum number
  is $n$ minus the number of cycles, including fixed points.
- Parities and invariants: what never changes under the moves?
- Sort and sweep by value, time or coordinate, with events.
- To minimize the maximum, test whether a given cap works.
- Fix one dimension (the maximum, the first element), solve the rest.
- Offline: reorder queries; reverse time (deletions become inserts).
- Work backward if the last move is forced.
  To remove one block so a scan still succeeds, compare the state
  after each prefix with the largest state that succeeds from each
  suffix (_DP techniques_).
- Small-to-large: merge the smaller set into the larger.
- Pattern: print brute force answers for small inputs, guess, prove.
- Put the update on the edge: store differences (between neighbors,
  child minus parent), so a range update touches two places and a
  suffix or subtree update one. Adding a linear function on a
  range: second differences, prefix-summed twice.
- Reduce to a graph: states as vertices, moves as edges.
- For a polynomial of degree at most $d$, sample at $0, dots, d$
  and evaluate with `poly/lagrange`.

#full[
=== More on the budget
- At $n = 10^7$, look for a linear scan, a sieve, or two pointers.
  An array of $10^7$ 32-bit integers takes 40 MB.
- $n approx 10^(11)$ with one query: sublinear prefix sums, such as
  $O(n^(3\/4) \/ log n)$ prime counting (`numtheory/prime-count`)
  or $O(n^(2\/3))$ with Du's sieve.
- At $n = 2 dot 10^5$, $n log_2^2 n approx 6 dot 10^7$ is often
  practical in 2 s with a cheap inner loop. Mo's algorithm at
  $n sqrt(n) approx 9 dot 10^7$ can fit in #box[C++] with cheap
  updates and is risky in PyPy. Time the inner loop to check.
- Two sizes $n m <= 10^7$ suggest an $O(n m)$ DP; one dimension
  $<= 20$ suggests going exponential in it.
- Memory: 256 MB holds about $6 dot 10^7$ `int`s in #box[C++] and
  about $3 dot 10^7$ small ints in PyPy lists (8 bytes each).
- The output is a hint: mod 998244353 suggests convolutions; a
  real number with error $10^(-6)$ suggests probability, geometry
  or a binary search on reals; "any valid answer" means a
  construction.
- Online queries (decoded with the last answer) rule out the
  offline tools of D. Interactive: compare the query limit
  with $log_2$ of the number of candidates (`misc/interactive`).

=== More questions per kind
- A: a sum over a structure (subsets, paths, trees) of a product:
  DP over that structure. Symmetric objects: Burnside. Labeled
  components: exp and log of generating functions (_Generating
  functions_). Gcd and divisors: Möbius (_Number theory facts_).
- B: the best bottleneck (largest minimum edge): sort the edges
  and use DSU, or binary search. Convex in one variable: ternary
  search or `dp/slope-trick`. A ratio: binary search $lambda$.
  Feasibility rule with exchange: _Matroids_. Few distinct values:
  enumerate the value.
- C: "fewest operations": BFS over the states for small sizes,
  then find the formula. "Print any": _Constructive problems and
  invariants_.
- D: no updates: prefix sums, `ds/sparse-table`, offline sweeps.
  Point updates: `ds/fenwick`, `ds/segtree`. Range updates:
  `ds/lazy-segtree`. Order statistics in a range:
  `ds2/wavelet-matrix`. Edges that come and go:
  `offline/dynamic-connectivity`. See _Offline techniques_.
- E: different moves for the two players: plain win/lose DP, no
  Grundy values. Cycles: retrograde analysis with draws.
  Randomness: expectations over the chance moves.

=== When stuck
- Re-read for an unused constraint: distinct values, connected,
  $n$ even, the sum of $n$ bounded. An odd constraint is a hint.
- Solve the line, tree or small-$k$ version first.
- Look from the other side: the dual (cut instead of flow,
  potentials instead of paths), the reverse process, the
  complement graph, coordinates rotated by 45 degrees.
- Iterate over the answer value instead of the input, over
  divisors instead of multiples, or over the smaller side (split
  by size at $sqrt(n)$).
- Try a random order or random weights. If many candidates
  work, sample a few (_Randomization and hashing_).
]
