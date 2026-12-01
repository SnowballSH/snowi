#import "/typst/notes.typ": *
#let xor = sym.plus.o
#let cues(..cells) = table(
  columns: (1.1fr, 1fr),
  stroke: none,
  inset: (x: 1.5pt, y: 1.3pt),
  fill: (_, y) => if calc.odd(y) { luma(236) },
  ..cells,
)

Left: what the statement says. Right: what to think of first, with
the snowi item. The notes named under each heading hold the details.

=== Counting
_Counting formulas_, _Generating functions_, _Polynomial
techniques_, _DP techniques_.
#cues(
  ["count ...", $n <= 5000$], [DP in a canonical build order],
  ["number of distinct results"], [one canonical build per result],
  [count: the front goes back at any gap], [park; pop any parked or the next],
  [count inputs that a greedy accepts], [DP over the greedy's counters],
  [$product_v c_v$ inside the sum], [mark one item in every box],
  ["for every $k = 1, dots, n$"], [convolution: `poly/ntt`],
  [$sum_u binom(X_u, k)$ for every $k$], [power sums: Falling moments],
  [binomials mixing $i$ and $k$], [split into $i$ and $k - i$ parts],
  [sums of products of binomials], [Vandermonde, hockey stick],
  ["every value used", "no bad position"], [inclusion-exclusion],
  ["exactly $k$" fixed points or pairs], ["at least", binomial inversion],
  [easy if items could collide], [Stirling inversion],
  [labelled, "connected", "components"], [EGF: all $= exp$(connected)],
  [a root with children of the same kind], [Lagrange inversion],
  [$m$-fold $Q(Q(dots))$, $Q = x + O(x^2)$], [Iterates: polynomial in $m$],
  [prefix never below 0, brackets, trees], [reflection, cycle lemma, Catalan],
  [$plus.minus 1$ walk inside a strip, Kadane], [reflection sum; sticky walk],
  [product of many small polynomials], [divide and conquer + NTT],
  [paths under a monotone staircase], [D&C over columns, NTT],
  [paths touching each staircase run], [chain of rectangles: first hits],
  [$f_n$ from a convolution of earlier $f$], [online (CDQ) convolution],
  [huge $m$ ($10^9$), only comparisons], [polynomial: `poly/lagrange`],
  [a DP dimension that only adds up], [evaluate at $n + 1$ points],
  [fixed linear step, $n <= 10^18$], [`linalg/matrix`, `poly/linear-rec`],
  ["up to rotation", distinct colourings], [Burnside],
  [blocks around a cycle of $N$], [$N [x^N] ln 1\/(1 - B)$],
  [non-crossing lattice paths], [LGV determinant],
  [sum $equiv r$ mod a small $k$], [residue DP; roots of unity],
  [ups and downs of a permutation], [insertion (component) DP],
  [adjacent pairs with $a_i + a_(i + 1) <= S$], [threshold graph: Sum thresholds],
  [bounds $p_i <= b_i$, "$max_i i a_i <= k$"], [sort the bounds: position bounds],
  [prefix maxima, records], [insert values from the largest],
  [$c$ distinct values $<= ell$, sum $w$], [partitions in a $c times (ell - c)$ box],
  [LIS or nesting over all permutations], [RSK, hook length formula],
  [digit conditions on $[L, R]$], [digit DP, $f(R) - f(L - 1)$],
  [convolution mod $10^9 + 7$], [`poly/fft-mod`],
)

=== Probability
_Probability and expectation_, _Counting formulas_ (monotone paths).
#cues(
  ["expected number of ..."], [sum of probabilities per item],
  [expected maximum or time], [$E[X] = sum_(k >= 1) P(X >= k)$],
  [random process until it stops], [DP backwards from the end],
  [random walk with cycles], [equations; tridiagonal on a line],
  ["output $p q^(-1)$ modulo ..."], [count outcomes, divide once],
  [a coin picks one of two neighbours], [odd or even: a monotone path],
  [random removals, shuffled deck], [a uniform random permutation],
  ["may stop at any time"], [optimal stopping, a threshold],
  [DP over $n$ random steps too wide], [keep a band of a few $sqrt(n)$],
  [several chains, one advances per step], [index policy (Gittins)],
  [expected time of the last event], [min-max inclusion-exclusion],
  [random shift, expected overlap], [Fubini: $integral "overlap" = |P| |Q|$],
)

=== Number theory
_Number theory facts_, _Numbers, estimates and numerics_, the
notes of `numtheory/primitive-root`.
#cues(
  [gcd, coprime, "lowest terms" in a sum], [Möbius over divisors],
  [$floor(n\/i)$, multiples up to $n$], [floor blocks; multiples: $n ln n$],
  [$n approx 10^(11)$, one answer], [`numtheory/prime-count`],
  [coprime $x + y = s$], [$phi(s)$ choices of $x$],
  [$a x + b y = c$, $a x equiv c$ mod $m$], [Bézout: `numtheory/euclid`],
  [equations in $phi$, $d$, $sigma$], [prime by prime (Totients)],
  [binomials mod a small prime], [Lucas: digits in base $p$],
  [composite modulus], [CRT: `numtheory/euclid`],
  [recover $P$ from relations mod $P$], [each gives $c P$; strip small primes],
  [$a^x equiv b$ modulo $m$], [`numtheory/discrete-log`],
  [powers modulo $2^k$], [units $plus.minus 5^j$, orders powers of 2],
  [modulo $2^(28)$ or $2^(32)$, huge time limit], [$O(n^2)$, wrap at $2^(32)$: Modulo $2^k$],
  [$x^2 equiv a$ modulo a prime], [`numtheory/mod-sqrt`],
  [$sum_i x_i^a equiv r$ modulo a prime], [$gcd(a, p - 1) + 1$ classes of $r$],
  [$sum_i floor((a i + b) \/ m)$], [`numtheory/floor-sum`],
  [merge $i\/p$ with $j\/q$, huge counts], [Universal Euclid ($r = 0$)],
  [$f_(i + 1) = a_i f_i + f_(i - 1)$, resistors], [continued fractions, Euclid],
  [domino tilings of a chain of squares], [Snake graphs: a continuant],
  [subtract the smaller, many rounds], [subtractive Euclid: one division],
  ["is a square modulo $p$"], [Legendre symbol: one bit],
  [power towers, huge exponents], [exponent mod $phi(m)$, $+ phi(m)$],
  [repeated $x mod a_i$, values that halve], [only $O(log x)$ steps change $x$],
  [which sums $sum c_i a_i$ are reachable], [Dijkstra on residues mod $min a_i$],
  [the answer divides $n$ or a gcd], [all divisors: $<= 1344$ up to $10^9$],
  [evenly spread, $floor(i q \/ n)$ ones], [balanced words],
  [adversary picks windows, budget $alpha L$], [spread marks: Balanced words],
  [digit sums, multiples of $b^s - 1$], [Digit sums: at least $s (b - 1)$],
)

=== Bits and subsets
_Bit tricks_, _Polynomial techniques_, _Sqrt decomposition and
small tricks_.
#cues(
  [sum over submasks, for every mask], [SOS: `poly/subset-transforms`],
  [pairs whose OR, AND or XOR is $x$], [transform, multiply, invert],
  [split a set into disjoint parts], [subset convolution],
  [same XOR move repeated $k$ times], [transform, power pointwise],
  [only how many bits flip matters], [collapse to Hamming weights],
  [wildcards `?` in bit patterns], [ternary transform, $O(3^n)$],
  [OR, AND or gcd of subarrays], [$O(log V)$ distinct values per end],
  [$min_j (f_j + (x xor x_j))$, $x < 2^(18)$], [split the bits: $O(sqrt(V))$ each],
  [edges usable if their mask $supset.eq m$], [one DSU per mask],
  [$[l, r] xor k$, ranges under XOR], [map aligned blocks: $<= B$ ranges],
  [merge equal pairs, level by level], [a run of $n$ leaves the bits of $n$],
)

=== XOR and linear algebra
_Linear algebra facts_.
#cues(
  ["XOR of a subset": max, count], [`linalg/xor-basis`, $2^(n - r)$],
  [XOR of a walk, edges reusable], [cycle basis + root XORs],
  [span or max XOR of $a_l, dots, a_r$], [prefix basis: `linalg/xor-basis`],
  [toggles, Lights Out], [chase rows, then eliminate over $FF_2$],
  [rectangle sums or flips mod 2], [2D prefix or difference parities],
  [count solutions of parity rules], [$2^f$, $f$ free variables],
  [cyclic 0/1 string, rotated unseen], [polynomials mod $x^n - 1$ over $FF_2$],
  [only "equal" and "different" rules], [parity DSU (`ds/dsu`), 2-colouring],
  [product is a perfect square], [exponent parities as XOR vectors],
  [rank of unions, disjoint bases], [random coefficients mod $p$],
  [traces of $A^k$, closed walk sums], [Newton: power sums give $det$],
  [$det(I + u v^T)$, rank-one updates], [matrix determinant lemma],
  [$A_j <- (A_(j - 1) A_(j + 1) + 1) \/ A_j$, all 1], [frieze: all 1 after $N + 3$ rounds],
  [count spanning trees], [matrix-tree determinant],
  [cost $sum L_e^2 \/ c_e$ over real flows], [Electrical flow: a Laplacian solve],
  [does a perfect matching exist?], [random Tutte matrix],
)

=== Strings
_String facts_.
#cues(
  [prefix equals suffix (borders)], [`strings/prefix-function`],
  ["made of copies", periods, rotations], [period $n - pi_(n - 1)$, Fine-Wilf],
  [two palindromic prefixes], [a period; reflect $x -> 2 y - x$],
  [smallest rotation, suffix or cut], [Lyndon: `strings/lyndon`],
  [many patterns in one text], [`strings/aho-corasick`],
  [equal up to renaming the letters], [previous-occurrence distances],
  [distinct substrings, $k$-th substring], [`strings/suffix-automaton`],
  [compare substrings, LCP], [`strings/string-hash`, suffix array],
  [longest palindrome at each centre], [`strings/manacher`],
  [best value after each appended letter], [a new best ends at the new letter],
  [distinct palindromic substrings], [`strings/eertree`],
  [squares, cubes, repetitions], [runs: fewer than $n$ of them],
  [delete one letter, compare the results], [runs of equal letters],
  [is it a subsequence, embeddings], [greedy leftmost embedding],
  [matching with wildcards], [FFT: three products (Wildcards)],
  [mismatches at every alignment], [FFT, one product per letter],
  [lengths $10^18$ from repeated prefixes], [Euclid-like shrinking],
)

=== Geometry
_Geometry facts_, _Graph theory facts_ (Euler's formula), the
notes of `geometry/convex-hull` and `geometry/minkowski`.
#cues(
  [max of $a_k x + b_k y$ per query], [hull, tangent binary search],
  [sums of two choices, collisions], [`geometry/minkowski`],
  [farthest pair, width], [rotating calipers],
  [best window as (length, sum)], [D&C, Minkowski sums of hulls],
  [mixtures with weights summing to 1], [convex hull of the options],
  [region inside many lines], [`geometry/half-plane`],
  [nearest circle by tangent length], [power diagram: half-planes],
  [exact answers, coordinates $10^9$], [integer cross products],
  [one parameter added to everything], [each candidate is a line],
  [Manhattan distance], [rotate: $(x + y, x - y)$],
  [around one point, or over directions], [angular sort, sweep, two pointers],
  [a beam bouncing off mirrors], [unfold the reflections],
  [regions or components of a drawing], [Euler: $V - E + F = 1 + C$],
  [polygon sides glued in pairs], [surface words: orientable, $chi$],
  [sum of areas over many polygons], [shoelace: count each edge],
  [groups split by lines], [lines through two input points],
  [lattice points in a polygon], [Pick; or column by column],
  [convex lattice $n$-gon, $n$ large], [Primitive vectors sorted by angle],
  [all pairs closer than $d$], [grid of cells, scan the neighbours],
  [integral of a density over a region], [Green's theorem, quadrature],
  [least perimeter, area $A$, in convex $K$], [a disk, or corners rounded by $r$],
  [shortest path around obstacles], [tangents and arcs, visibility graph],
  [order points with only left turns], [always possible: a spiral],
  [join boundary pairs, no crossings], [no two pairs alternate],
  [triangle centres, circles, ellipses], [the formulas in _Geometry facts_],
)

=== DP design and speed-ups
_DP techniques_, _Numbers, estimates and numerics_ (KKT),
_Designing a segment tree node_ (saturating maps).
#cues(
  [$(h_i - h_j)^2$, $a_i b_j$, costs crossing once], [`ds/li-chao`, line container],
  [$f(x_i - x_j)$ with $f$ concave], [newer $j$ wins a prefix: a stack],
  ["exactly $k$ pieces", "at most $k$"], [`dp/wqs` if the cost is convex in $k$],
  [cost with the quadrangle inequality], [`dp/dc-opt`, `dp/knuth`],
  [two centres, each group whole to one], [quadrangle inequality: `dp/dc-opt`],
  [costs $|x - a|$, "make it sorted"], [`dp/slope-trick`],
  [$sum_i b_i = m$, convex costs $f_i (b_i)$], [the $m$ cheapest unit steps],
  [one constraint couples convex terms], [binary search its multiplier (KKT)],
  [maximise $sum a \/ sum b$], [binary search $lambda$],
  [best with $c$ units from two parts], [concave: merge the slopes],
  [minimum over a sliding window], [monotone deque],
  [DP pays the maximum of each block], [stack of groups: Block maximum],
  [merge two neighbours, most steps], [fewest segments that collapse: DP],
  [longest chain, increasing subsequence], [`dp/lis`; Dilworth],
  [choose a subset and its order], [exchange argument, sort, then DP],
  [subset sums, $n S <= 10^(10)$], [bitset: $O(n S \/ 64)$],
  [grid with a short side ($<= 10$)], [broken profile DP],
  [lexicographically smallest optimum], [DP backwards, walk forwards],
  [best value and how many plans give it], [(best, count) pairs per state],
  [huge counts of a few item kinds], [greedy bulk, exact DP on a margin],
  [values blow up, only the sign matters], [saturate at a bound],
  [two costs must tie, sums of $plus.minus 2^k$], [signed digits: $|V| < D\/(b - 1)$],
)

=== Ranges and updates
_Designing a segment tree node_, _Offline techniques_, _Sqrt
decomposition and small tricks_, _Technique finder_ (step 4).
#cues(
  [range answer by a left-to-right scan], [node = composed function],
  ["after each update, print the DP"], [(min, +) matrices, `ds/segtree`],
  ["first position where ..."], [descend the segment tree],
  [segment-tree query on all $[L, R]$], [split node; $<= 2$ lengths per depth],
  [largest in a group among keys $<= x$], [Best in a group: descent],
  [range add, sums of squares, history], [linear tags (matrices)],
  [range adds of linear functions], [second differences, summed twice],
  [prefix maxima of a range, updates], [Prefix maxima: $O(log^2 n)$],
  [components of the graph on a range], [node keeps boundary labels],
  [range chmin or chmax], [`ds2/segtree-beats`],
  [sweep $r$, answers for all $l$ at once], [all left ends: lazy tree over $l$],
  [good subarrays inside $[L, R]$], [rectangles in the $(l, r)$ plane],
  [edge intervals forming a path or tree], [link-cut two pointers; $V - E = 1$],
  [distinct values in $[l, r]$], [offline by $r$, last occurrence],
  [$k$-th smallest in $[l, r]$], [`ds2/wavelet-matrix`, persistent],
  [questions about an old version], [`ds2/persistent-segtree`],
  [online rectangle sums, fixed points], [`ds2/persistent-segtree` by $x$],
  [$a_j <= a_i$, $b_j <= b_i$, $c_j <= c_i$], [`offline/cdq`],
  [edges added and removed], [`offline/dynamic-connectivity`],
  [only deletions], [reverse time: they become inserts],
  ["the first time when ..." per query], [`offline/parallel-binary-search`],
  [static ranges, $O(1)$ add and remove], [`offline/mo`; rollback variant],
  [for every $i$, all items except $i$], [all but one: divide and conquer],
  [a node's part depends on the query], [requests per segment-tree node],
  [cost from $|x - y|$ or $max - min$], [one 0/1 problem per threshold],
  [a cyclic sequence of transitions], [trace of the matrix product],
  [next greater, span of a maximum], [monotone stack],
  [one greedy scan per query $[l, r]$], [a fixed `nxt[i]`: binary lifting],
  [pairs $(l, r)$ ruled by their maximum], [split at it, loop the shorter side],
  [sum of the max of all subarrays], [contribution of each maximum],
  ["at least one 0 in $[l, r]$"], [complement: runs of ones],
  [sum of the $t$ largest, any $t$], [tree over values, descend],
  [order statistics, insert at the $k$-th], [`ds2/ordered-set`, `ds2/treap`],
  [$max_j (a_j xor x)$], [`ds2/binary-trie`],
  [no $O(log n)$ node, many updates], [sqrt blocks, periodic rebuild],
  [queries with a step or modulus $d$], [tables for small $d$, walk large],
  [paint ranges, each cell once], [skip pointers (DSU)],
  [items wait for a value to fall below $t$], [Wake-up lists: a heap per value],
)

=== Trees
_Tree techniques_, _Counting formulas_.
#cues(
  [per subtree, a multiset statistic], [small-to-large],
  [tree DP over sizes, $n <= 5000$], [tree knapsack: $O(n^2)$ in total],
  [DP indexed by the depth], [long paths: $O(n)$],
  ["for every vertex as the root"], [`tree/rerooting`],
  [all children but one, modulo $p$], [prefix and suffix products],
  [count paths or distances], [`tree/centroid`, FFT of depths],
  [min over every other vertex of a path], [per centroid, two parities],
  [nearest marked vertex, updates], [centroid ancestors],
  [queries on $k$ vertices, $sum k$ bounded], [`tree/virtual-tree`],
  ["only edges of weight $<= x$"], [Kruskal reconstruction tree],
  [path updates and path queries], [`tree/hld`],
  [walk up, pay at each new maximum], [next greater ancestor],
  [compare sequences read upwards], [hashes of $2^k$ steps up],
  [link and cut edges online], [`tree/link-cut`],
  [subtree sums with updates], [Euler tour + `ds/fenwick`],
  [cover or match greedily on a tree], [deepest vertex first],
  [pairs of leaves routed along paths], [Leaf pairings: edge loads],
  [LCA under any root, three paths meet], [the median of three vertices],
  [$sum_x w_x d(x, s)$, best meeting point $s$], [Weighted medians: convex],
  [two meeting points, plus $c dot d(a, b)$], [Weighted medians: on their path],
  [greedy walk on a tree must reach $r$], [$x$ against its grandparent],
  [parents before children, orders], [Tree orders: $n! \/ product "size"$],
  [delete leaves until one is left], [Peeling leaves: the last is the root],
  [trees with given degrees], [Prüfer: degrees $>= 1$, sum $2n - 2$],
  [XOR with the children, $t$ times], [$binom(t, d)$ odd iff $d subset.eq t$],
)

=== Graphs and flows
_Graph theory facts_, _Flow and cut modelling_, _Matroids_, _Sqrt
decomposition and small tricks_ (bitsets), _Offline techniques_
(Dynamic MST).
#cues(
  [two options per object, pair rules], [`graph/two-sat`],
  ["at most one per group" in 2-SAT], [prefix variables: `graph/two-sat`],
  [edges from a vertex to a range], [segment-tree graph],
  [each item takes one of its two ends], [edge per item; $E <= V$ per part],
  [fewest deletions to separate], [min cut: `flow/dinic`],
  [count all minimum cuts, $s$-$t$ or global], [All minimum cuts: residual SCCs],
  [taking $x$ forces $y$, max profit], [project selection],
  [assign with capacities], [bipartite flow, Hall],
  [lower and upper bounds per edge], [flow with lower bounds],
  ["is it always possible?", $n = 10^6$], [cut condition, then greedy],
  [most items, no two conflict, bipartite], [$|V| - nu$ (Kőnig)],
  [cheapest assignment or transport], [`flow/hungarian`, min-cost flow],
  [tokens moved on a grid, unit steps], [transport dual: potentials],
  [trade-off between two objectives], [hull with a min-cut oracle],
  [cover a DAG with disjoint paths], [$n - nu$],
  [use every edge exactly once], [`graph/euler-path`],
  [degrees fixed modulo 2 or $k$], [parity fixing on a spanning tree],
  [a move on $(u, v)$ costs $max(c_u, c_v)$], [the dearer end pays: $sum c - min c$],
  [no cycle / independent / matchable], [matroid greedy],
  [vector rank, forest, matchable vertices in $[l, r]$], [latest basis: sweep $r$],
  [two such rules at once], [matroid intersection],
  ["differ by exactly 1 on each edge"], [bipartite: parity = colour],
  [closed walks of length mod $k$], [SCC period: labels mod $k$],
  [state = vertex plus extra info], [BFS or Dijkstra on pairs],
  [$v$ takes the label of $A_v$, in label order], [Sequential overwrite, then shifts],
  [nearest of many sources], [multi-source Dijkstra, owners],
  [times set by earlier events], [Dijkstra in time order],
  [rules $x_v - x_u <= c$, largest $x$], [`graph/bellman-ford`: distances],
  [shortest cycle, chordless cycle], [BFS from every vertex],
  [MST of an implicit dense graph], [Borůvka with a data structure],
  [MST with small integer weights], [$sum_v (c_v - 1)$ over thresholds],
  [MST after each edge change, offline], [Dynamic MST: contract, reduce],
  [one arc per vertex, cycles banned], [`graph/directed-mst`: contract],
  [edges $(u + k, v + k)$ for all $k < ell$], [one DSU per power of two],
  [bridges, cut vertices, cactus], [`graph/bcc`, block-cut tree],
  ["make DFS output this", orders free], [undirected: iff no cross edges],
  [is a free grid cell a cut vertex?], [ring of its 8 neighbours],
  [series-parallel, no $K_4$ minor], [contract degree 2, merge parallels],
  [reachability, cycles in a digraph], [`graph/scc`, condensation],
  [reachability from every vertex, DAG], [bitsets in topological order],
  [smallest order under precedences], [`graph/topo-sort` with a heap],
)

=== Games and interaction
_Game theory_, `misc/interactive`, _Linear algebra facts_ (least
squares), _Constructive problems and invariants_ (set replies).
#cues(
  [sum of independent games], [Grundy values, XOR],
  [huge numbers, simple moves], [brute force table, period],
  [every play has the same length], [only its parity matters],
  [token game, visited vertices deleted], [wins iff start in all max matchings],
  [symmetric position], [mirror or pairing strategy],
  [different moves per player], [win/lose DP, no Grundy],
  [players collect points], [DP on my score minus yours],
  [chance moves, cycles of states], [value iteration],
  [all moves fail with the same chance], [remoteness of the plain game],
  [opponent sees your mixed strategy], [minimax LP: `linalg/simplex`],
  [hidden position, adaptive opponent], [play against the candidate set],
  [query limit near $log_2$(candidates)], [halving: `misc/interactive`],
  [set replies, limit near the depth], [one question per level],
  [only $<$, $=$, $>$ of two set values], [a set with $f approx 0$, flip one item],
  [counts of pairs inside $[l, r]$], [edges: grow $r$, binary search $l$],
  [replies linear in hidden numbers], [a linear system (least squares)],
  [sort with comparison queries], [#cpp[`stable_sort`]#py[`cmp_to_key`]: the judge compares],
  [sort by questions, few distinct values], [deque passes of $n - 1$ questions],
  [the judge is not adaptive], [relabel at random, undo it],
  [limit = candidates per item, no slack], [invariant: candidates $<=$ queries left],
  [hidden vertex in a tree], [centroid search],
)

=== Randomisation
_Randomisation and hashing_, _Probability and expectation_
(concentration), _Graph theory facts_ (random resources).
#cues(
  [all or none per value, even counts], [random XOR labels],
  [equal multisets, "is a permutation"], [sums of random labels],
  [if the answer is no, many witnesses], [sample random candidates],
  [count equal subarrays or paths], [prefix fingerprints],
  [greedy fast for a random order], [shuffle first],
  [a random order is guaranteed], [few records: $H_k$ on average],
  [$k$ objects that must all differ], [colour coding],
  [random input, typical behaviour], [concentration: $O(sqrt(n))$ spread],
)

=== Constructions
_Constructive problems and invariants_, _Number theory facts_ (tilings).
#cues(
  ["print any, or $-1$"], [necessary condition, brute force],
  [output only, "any valid" dense grid], [hard rule by pattern, local search],
  [reach B from A by moves], [invariant: parity, sum mod $k$, gcd],
  [any order of moves seems to work], [Commuting moves: then greedy],
  [operations sort a root path or prefix], [insertions: Commuting moves],
  [tokens that cannot pass each other], [their order never changes],
  [the input is only $n$ (and $k$)], [brute force $n <= 8$, pattern],
  [a construction for every $n$], [induction, periodic blocks],
  [budget of $floor(k\/3)$ changes], [3 classes, take the smallest],
  [grid cells, no two touching], [4 classes $(i mod 2, j mod 2)$],
  [colours must identify a walk on a grid], [neighbours differ: $floor((x plus.minus y)\/2)$ bits],
  [exactly $k$ of something], [gadgets that add up; subset sum],
  [no value more than $L$ times in a row], [iff $c <= L (n - c + 1)$; round-robin],
  [exactly $X$ ways, $X$ huge], [double-and-add: $(p, 1) -> (2 p + b, 1)$],
  [regular: "each in exactly 3"], [Hall, perfect matchings],
  [a process that repairs violations], [decreasing potential],
  [two matchings must form one cycle], [merge cycles: swap two edges],
  [a switch flips whenever it is passed], [Rotor-router: $ceil(c\/2)$, $floor(c\/2)$],
  [fair split, envy-free up to one item], [envy-cycle elimination],
  [the answer always seems small], [prove $<= c$, then the rest],
  ["your program runs twice"], [encode a unique structure],
  [forest, labels in $[1, 2 n]$, run twice], [DFS brackets: label = `(` position],
  [run twice, bits far below $n log n$], [greedy decoder, hint where stuck],
  [3 values: equal stays, else the third], [it is $-(x + y)$ mod 3: linear],
  [orient $K_n$, given out-degrees], [Landau, greedy build],
)

=== Greedy, search and ad hoc
_Technique finder_ (step 4), _Constructive problems and
invariants_ (exchange arguments), _Numbers, estimates and
numerics_, _Sqrt decomposition and small tricks_, _DP techniques_
(Huffman).
#cues(
  [$k$-th smallest of $n^2$ pair values], [binary search the value, count],
  [best order of jobs or items], [exchange two neighbours, sort],
  [pair two lists, least max or sum], [sort both, pair in or against order],
  [merge lists, $o_t$ = others before item $t$], [any non-decreasing $o_t$, at $t + o_t$],
  [jobs with deadlines], [earliest deadline; heap of the taken],
  [a job needs $v >= a_i$, then $v <- v + b_i$], [Threshold jobs: gains first, by $a$],
  [reachable or feasible values], [an interval: keep both ends],
  [only a few candidates can be optimal], [prove which, try them all],
  [one parameter decides the rest], [enumerate it, solve the rest],
  [lex-min counts, short moves first], [shortest only where longer fail],
  [dodge $[L, R]$ each turn, fixed costs], [stay if outside, else $L - 1$ or $R + 1$],
  [long stretches of equal values], [run-length: work per run],
  [cyclic order, most $sum abs(x_i - x_(i + 1))$], [twice (top half $-$ bottom half)],
  [conditions that split by axis], [each axis alone, then combine],
  [cyclic array, cover a circle], [double it; total minus largest gap],
  [hard forwards, simple from the end], [run the process backwards],
  [a process far too long to simulate], [stages: when is $1, 2, dots$ final?],
  [lengths summing to $n$], [fewer than $sqrt(2n)$ distinct],
  [no three lengths form a triangle], [sorted, they grow like Fibonacci],
  [two costs trade off through a size], [equate them, as for sqrt blocks],
  [merge two for cost $a + b$, repeatedly], [Huffman: two sorted queues],
)
