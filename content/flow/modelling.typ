#import "/typst/notes.typ": *

=== Max flow and min cut
#full[#fact[Max-flow min-cut][The maximum flow equals the minimum
  capacity of a cut: a vertex set $S$ with $s in S$, $t in.not S$,
  costing the capacities of edges from $S$ to the rest. Integer
  capacities give an integer maximum flow.]]
#fact[Supply and demand][Supplies $b_v > 0$ and demands $b_v < 0$
  (summing to 0) can all be met iff every vertex set $X$ has net
  supply
  $sum_(v in X) b_v$ at most the capacity of the edges leaving
  $X$. When only a few $X$ can be tight (prefixes, subtrees, sides
  of a bridge, subsets of few types) check those directly.]
- Planar $s$-$t$ min cut with $s$ and $t$ on the outer face:
  split that face by an $s$-$t$ edge; the cut is a shortest path
  in the dual between the two halves (grid with $s$ left and $t$
  right: top border to bottom border). Otherwise it is a shortest
  dual cycle separating $s$ from $t$.
#full[#fact[Disjoint paths][With unit capacities the max flow
  counts edge-disjoint $s$-$t$ paths (Menger). For
  vertex-disjoint paths also split every vertex except $s$ and
  $t$ with capacity 1 (or run from $s_"out"$ to $t_"in"$).]
#fact[All minimum cuts][After any maximum flow, the minimum $s$-$t$
  cuts are exactly the sets holding $s$, not $t$, with no residual
  arc leaving them: the closed sets of the residual SCC DAG
  (Picard-Queyranne). To count or list the global minimum cuts of an
  undirected graph that stays connected without its weight-0 edges:
  for $i = 2, dots, n$ contract ${1, dots, i - 1}$ into the source
  (delete the merged vertices: an isolated one left behind would
  be an extra SCC) and flow to $i$; skip $i$ if the flow exceeds
  the global minimum $lambda$. Each cut shows up at one $i$, the
  first vertex outside the side holding 1. If the flow is
  $lambda$, the other SCCs $P$ all lie between those of $s$ and
  $t$ and no three are pairwise unreachable, so $i$ gives
  $1 + |P| +$ (unreachable pairs) cuts; find the pairs by bitset
  transitive closure. At most $binom(n, 2)$ such
  cuts exist, as on a cycle, and a cactus represents them
  (Dinitz-Karzanov-Lomonosov).]]

=== Building blocks
#full[
- Vertex capacity $c$: split $v$ into $v_"in" -> v_"out"$ with
  capacity $c$; edges enter $v_"in"$ and leave $v_"out"$.
- Undirected edge: one `add_edge(u, v, c, c)`.
- Several sources or sinks: a super source $S -> s_i$ (capacity
  the supply of $s_i$) and $t_j -> T$.
- Infinite edge $u -> v$: never cut, so "$u$ on the source side
  forces $v$ there too". Make it larger than every finite cut.
- "Each item usable $k$ times", "at most $k$ per group": a
  capacity-$k$ edge, through a group vertex if needed.
#import "/typst/fig.typ": *
#canvas(
  200pt,
  30pt,
  arrow((14pt, 4pt), (50pt, 13pt), gap: 7.5pt),
  arrow((14pt, 22pt), (50pt, 13pt), gap: 7.5pt),
  arrow((50pt, 13pt), (110pt, 13pt), gap: 8.5pt),
  arrow((110pt, 13pt), (146pt, 4pt)),
  arrow((110pt, 13pt), (146pt, 22pt)),
  node(50pt, 13pt, [$v_"in"$], r: 7.5pt),
  node(110pt, 13pt, [$v_"out"$], r: 8.5pt),
  tag(80pt, 7pt, [$c$]),
  tag(80pt, 26pt, [vertex $v$ with capacity $c$], fill: soft, width: 120pt),
  tag(176pt, 13pt, [edges keep their own capacities], fill: soft, width: 56pt),
)
]
- Huge counts of few kinds: one vertex per kind with summed
  capacities; binary search an answer $K$ outside the flow.
- "$x$ can serve $y$" when $y$ is reachable from $x$ in a sparse
  DAG (submasks, $<=$ on a line, ancestors): route through that
  DAG with infinite capacities instead of all pairs. "Value
  $p supset.eq b$": edges $v -> v$ minus one bit, $O(n log n)$.
- Time line: vertices $0, dots, T$, edges $t -> t + 1$ with
  capacity $k$ (free machines), and per job $[a, b]$ an edge
  $a -> b + 1$ with capacity 1. A unit of flow is one machine's
  sequence of disjoint jobs; with cost $-w$ per job and $k$ units,
  the heaviest job set covering each point at most $k$ times.
#full[
  #import "/typst/fig.typ": *
  #let g = 5.5pt
  #canvas(
    220pt,
    50pt,
    arrow((20pt, 30pt), (60pt, 30pt), gap: g),
    arrow((60pt, 30pt), (100pt, 30pt), gap: g),
    arrow((100pt, 30pt), (140pt, 30pt), gap: g),
    arrow((140pt, 30pt), (180pt, 30pt), gap: g),
    edge((20pt, 30pt), (28pt, 12pt)),
    edge((28pt, 12pt), (92pt, 12pt)),
    arrow((92pt, 12pt), (100pt, 30pt), gap: g),
    edge((100pt, 30pt), (108pt, 12pt)),
    edge((108pt, 12pt), (132pt, 12pt)),
    arrow((132pt, 12pt), (140pt, 30pt), gap: g),
    edge((60pt, 30pt), (68pt, 46pt)),
    edge((68pt, 46pt), (172pt, 46pt)),
    arrow((172pt, 46pt), (180pt, 30pt), gap: g),
    node(20pt, 30pt, [0]),
    node(60pt, 30pt, [1]),
    node(100pt, 30pt, [2]),
    node(140pt, 30pt, [3]),
    node(180pt, 30pt, [4]),
    tag(40pt, 25pt, [$k$], fill: soft),
    tag(80pt, 25pt, [$k$], fill: soft),
    tag(120pt, 25pt, [$k$], fill: soft),
    tag(160pt, 35pt, [$k$], fill: soft),
    tag(60pt, 7pt, [job $[0, 1]$]),
    tag(120pt, 7pt, [job $[2, 2]$]),
    tag(120pt, 41pt, [job $[1, 3]$]),
    tag(194pt, 6pt, [job arcs: cap 1,], fill: soft, width: 52pt),
    tag(194pt, 14pt, [cost $-w$], fill: soft, width: 52pt),
  )
]

=== Lower bounds
Edge $u -> v$ must carry between $l$ and $c$: add it with capacity
$c - l$ and record `ex[v] += l`, `ex[u] -= l`. Add $S -> v$ with
capacity `ex[v]` when it is positive and $v -> T$ with `-ex[v]`
when negative; for an $s$-$t$ flow also keep the id
`ts = add_edge(t, s, INF)` (`rev_cap` INF too if the value may be
negative). A feasible flow exists iff `max_flow(S, T)` saturates
every edge out of $S$. Then `flow(ts)` is a feasible value: read
it, then zero both capacities of `ts`. For the largest value add
`max_flow(s, t)` to it; for the smallest subtract
`max_flow(t, s)`. If the solution requires nonnegative flow,
clamp the minimum to zero. An edge carries $l$ plus its flow.
#full[
  #import "/typst/fig.typ": *
  #let g = 5.5pt
  #canvas(
    226pt,
    62pt,
    arrow((14pt, 30pt), (64pt, 30pt), gap: g),
    node(14pt, 30pt, [$u$]),
    node(64pt, 30pt, [$v$]),
    tag(39pt, 24pt, [$[l, c]$]),
    tag(39pt, 44pt, [must carry $l..c$], fill: soft),
    tag(88pt, 30pt, [becomes], fill: soft),
    arrow((124pt, 30pt), (184pt, 30pt), gap: g),
    arrow((184pt, 8pt), (184pt, 30pt), gap: g),
    arrow((124pt, 30pt), (124pt, 52pt), gap: g),
    node(124pt, 30pt, [$u$]),
    node(184pt, 30pt, [$v$]),
    square-node(184pt, 8pt, [$S$]),
    square-node(124pt, 52pt, [$T$]),
    tag(154pt, 24pt, [$c - l$]),
    tag(190pt, 19pt, [$l$]),
    tag(118pt, 41pt, [$l$]),
    tag(180pt, 46pt, [$S$ hands $v$ the $l$ units that], fill: soft, width: 100pt),
    tag(180pt, 54pt, [$u$ gives away to $T$], fill: soft, width: 100pt),
  )
  The edge flows always belong to the last `max_flow` call: read
  them after `max_flow(s, t)` for a flow of the largest value.
]

=== Choices as cuts
#fact[Project selection][Item $i$ has weight $w_i$ (profit if
  $w_i > 0$, cost if $w_i < 0$); taking $i$ requires taking $j$.
  Edges $s -> i$ with $w_i$ for profits, $i -> t$ with $-w_i$ for
  costs, $i -> j$ with $infinity$. Best total
  $= sum_(w_i > 0) w_i - "min cut"$; take the source side.]
#fact[Densest subgraph][Max $|E(S)| \/ |S|$: binary search $g$.
  Some $S$ beats $g$ iff the closure with every edge a profit-1
  item requiring both ends and every vertex a cost-$g$ item has a
  positive optimum. Distinct densities differ by $>= 1\/n^2$.]
#fact[Two labels][Each $x_v in {0, 1}$ (0 = source side). Cost $a$
  if $x_v = 1$: edge $s -> v$ with $a$. Cost $b$ if $x_v = 0$:
  $v -> t$ with $b$. Penalty $p >= 0$ if $x_u = 0$ and $x_v = 1$:
  $u -> v$ with $p$ (both directions for a penalty whenever the
  labels differ). To penalize equal labels on a bipartite grid,
  flip the labels of one color class first.]
#full[
  #import "/typst/fig.typ": *
  #let g = 5.5pt
  #canvas(
    226pt,
    58pt,
    region(2pt, 4pt, 100pt, 40pt),
    arrow((14pt, 24pt), (136pt, 34pt), gap: g, thickness: 1.1pt),
    arrow((80pt, 12pt), (136pt, 34pt), gap: g, thickness: 1.1pt),
    arrow((136pt, 34pt), (210pt, 24pt), gap: g),
    arrow((80pt, 12pt), (210pt, 24pt), gap: g, thickness: 1.1pt),
    node(14pt, 24pt, [$s$]),
    node(80pt, 12pt, [$u$]),
    node(136pt, 34pt, [$v$]),
    node(210pt, 24pt, [$t$]),
    tag(60pt, 33pt, [$a_v$]),
    tag(112pt, 19pt, [$p$]),
    tag(176pt, 34pt, [$b_v$]),
    tag(150pt, 12pt, [$b_u$]),
    tag(113pt, 53pt, [grey: source side, $x_u = 0$, $x_v = 1$; the cut pays $a_v + p + b_u$], fill: soft, width: 220pt),
  )
]

#full[
=== Bipartite matching (`flow/hopcroft-karp`)
- Kőnig, Hall, Dilworth and path covers: _Graph theory facts_.
- Costs on pairs: `flow/hungarian` (dense, $n <= 500$) or
  `flow/min-cost-flow`.
]

=== Min-cost flow (`flow/min-cost-flow`)
#full[
- Convex cost per unit: parallel unit edges with increasing cost.
]
- Transport on a path or tree: each edge carries the imbalance
  $b_e$ of the side it cuts off, so the cost is
  $sum_e c_e |b_e|$.
#fact[Transport duality][Tokens moved along edges without
  capacities, a step along $u v$ costing $c(u v)$: the least cost
  equals the largest
  $sum_v x_v b_v$ over potentials with $|x_u - x_v| <= c(u v)$ on
  every edge, $b_v$ = demand minus supply ($x_v - x_u <= c(u -> v)$
  for one-way edges). Integer costs allow integer $x$; with unit
  costs on a bipartite graph some optimal $x$ has
  $|x_u - x_v| = 1$ on every edge.]

#full[
=== Worked examples
*Project selection.* P1 (+5) needs T1 (-3) and T2 (-4); P2 (+6)
needs T2; P3 (+2) needs T3 (-3). Profits total 13. The minimum
cut is 9: $s -> "P3"$ (2), $"T1" -> t$ (3), $"T2" -> t$ (4). Best
total $13 - 9 = 4$, from the source side {P1, P2, T1, T2}.
#{
  import "/typst/fig.typ": *
  let g = 7pt
  let big = 7pt
  let inf = $infinity$
  canvas(
    226pt,
    92pt,
    region(2pt, 3pt, 166pt, 56pt),
    arrow((12pt, 44pt), (70pt, 14pt), gap: g),
    arrow((12pt, 44pt), (70pt, 44pt), gap: g),
    arrow((12pt, 44pt), (70pt, 76pt), gap: g, thickness: 1.1pt),
    arrow((70pt, 14pt), (150pt, 14pt), gap: g),
    arrow((70pt, 14pt), (150pt, 44pt), gap: g),
    arrow((70pt, 44pt), (150pt, 44pt), gap: g),
    arrow((70pt, 76pt), (150pt, 76pt), gap: g),
    arrow((150pt, 14pt), (212pt, 44pt), gap: 5.5pt, thickness: 1.1pt),
    arrow((150pt, 44pt), (212pt, 44pt), gap: 5.5pt, thickness: 1.1pt),
    arrow((150pt, 76pt), (212pt, 44pt), gap: 5.5pt),
    node(12pt, 44pt, [$s$]),
    node(70pt, 14pt, [P1], r: big),
    node(70pt, 44pt, [P2], r: big),
    node(70pt, 76pt, [P3], r: big),
    node(150pt, 14pt, [T1], r: big),
    node(150pt, 44pt, [T2], r: big),
    node(150pt, 76pt, [T3], r: big),
    node(212pt, 44pt, [$t$]),
    tag(36pt, 24pt, [5]),
    tag(40pt, 39pt, [6]),
    tag(36pt, 66pt, [2]),
    tag(110pt, 9pt, [#inf]),
    tag(95pt, 31pt, [#inf]),
    tag(110pt, 49pt, [#inf]),
    tag(110pt, 71pt, [#inf]),
    tag(186pt, 24pt, [3]),
    tag(184pt, 39pt, [4]),
    tag(186pt, 66pt, [3]),
    tag(110pt, 88pt, [grey: source side = what to take; thick: the cut, $2 + 3 + 4 = 9$], fill: soft, width: 220pt),
  )
}

*Lower bounds.* This example finds the extremes among nonnegative
flow values when the sum of the capacities is below $2^60$.
Use `S = n` and `T = n + 1` for feasibility, then
augment in each direction on the residual graph. The second
augmentation starts from the maximum, so subtract it from `hi`.
#lang-code(
  cpp: "Dinic d(n + 2);
vector<ll> ex(n);
for (auto [u, v, l, c] : edges)
  d.add_edge(u, v, c - l), ex[v] += l, ex[u] -= l;
int ts = d.add_edge(t, s, 1LL << 60);
ll need = 0;
rep(v, 0, n) {
  if (ex[v] > 0) d.add_edge(n, v, ex[v]), need += ex[v];
  if (ex[v] < 0) d.add_edge(v, n + 1, -ex[v]);
}
bool ok = d.max_flow(n, n + 1) == need;
if (ok) {
  ll f = d.flow(ts);
  auto [a, i] = d.pos[ts];
  Dinic::E& x = d.g[a][i];
  x.cap = d.g[x.to][x.rev].cap = 0; // remove t -> s
  ll hi = f + d.max_flow(s, t);
  ll lo = hi - d.max_flow(t, s);
  cout << max(0LL, lo) << ' ' << hi << '\\n';
}",
  py: "d, ex = Dinic(n + 2), [0] * n
for u, v, l, c in edges:
  d.add_edge(u, v, c - l)
  ex[v] += l
  ex[u] -= l
ts = d.add_edge(t, s, 1 << 60)
for v in range(n):
  if ex[v] > 0:
    d.add_edge(n, v, ex[v])
  elif ex[v] < 0:
    d.add_edge(v, n + 1, -ex[v])
need = sum(x for x in ex if x > 0)
ok = d.max_flow(n, n + 1) == need
if ok:
  f = d.flow(ts)
  d.cap[ts] = d.cap[ts ^ 1] = 0  # remove t -> s
  hi = f + d.max_flow(s, t)
  lo = hi - d.max_flow(t, s)
  print(max(0, lo), hi)",
)

*Kőnig.* Left 1, 2, 3; right x, y; edges 1x, 1y, 2x, 3x. Hall
fails for $X = {2, 3}$ with $N(X) = {x}$, so $nu = 3 - 1 = 2$. A
minimum cover is {1, x}: every edge touches 1 or x.

*Vertex cut.* The fewest vertices (not $s$, $t$) whose removal
disconnects $t$ from $s$: split each vertex with capacity 1 (and
$infinity$ for $s$ and $t$), original edges with $infinity$; the
answer is the max flow, the cut vertices are those with $v_"in"$
on the source side and $v_"out"$ not.

=== Two objectives
The lower convex hull of all achievable points $(x(S), y(S))$,
such as $(|S|, |N(S)|)$, needs only an oracle minimizing
$B y - A x$ for $A, B >= 0$ (a closure min cut). For neighbouring
hull points $P$, $Q$ ask with $A = Q_y - P_y$, $B = Q_x - P_x$: a
point strictly below $P Q$ splits it, else $P Q$ is a hull edge.
One call per hull vertex and edge; lattice points in an
$n times n$ box give $O(n^(2\/3))$ hull vertices (_Primitive
vectors_ in _Geometry facts_).

=== Recognition
- Plain implications between booleans with no costs, "not both",
  "at least one of two": `graph/two-sat`.
- $n$ up to $10^6$: use the cut condition to prove a criterion,
  then check it greedily.
- Moving tokens on a grid with unit steps: the transport dual
  turns it into a DP over potential profiles.
- "Assign each A to a B, B has capacity", "schedule jobs into
  slots": bipartite flow, or Hungarian with costs.
- "Fewest cells to block", "fewest roads to destroy": min cut,
  splitting vertices when cells (not borders) are blocked.
- "Choose a set, choosing $x$ forces $y$, maximize profit":
  closure. "Edges minus vertices": densest subgraph.
- "Maximum set with no two conflicting" where conflicts are
  bipartite (cells of a chessboard, odd and even sums):
  $|V| - nu$.
- "Is it possible?" with a flow-like process and huge limits:
  write the cut capacity as a formula and find which sets can be
  tight.

=== Greedy instead of flow
- Points to intervals: sweep the points left to right; give each
  the free interval containing it that ends first (a heap).
- Neighborhoods that are prefixes $[0, r_j)$: sort the $r_j$; the
  $k$-th smallest must be $>= k$.
- Matching on a tree: match a leaf with its parent, bottom-up.

=== Pitfalls
- An "infinite" capacity must beat every finite cut, yet a few
  of them added together must #cpp[not overflow `ll`]#py[stay
  below $2^63$, or PyPy falls back to slow big ints].
- Read a cut from the residual reachability after the final
  flow, never from "saturated edges".
- Every maximum matching covers $u$ exactly when deleting $u$
  lowers $nu$.
- Capacities on vertices and edges at once: split the vertices
  and keep the edge capacities on the $v_"out" -> w_"in"$ edges.
]
