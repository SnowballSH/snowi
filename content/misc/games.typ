#import "/typst/notes.typ": *
#let xor = sym.plus.o

=== Winning and losing positions
- Retrograde analysis, cycles allowed: BFS backwards from the
  terminal positions. A position becomes winning once one
  successor is losing, and losing once all its successors are
  winning (count them down). Positions never decided are draws.
- A number that one player maximises and the other minimises:
  binary search the threshold $L$ and solve the win/lose game
  "can the maximiser force at least $L$?".

=== Sprague-Grundy
#full[
#fact[Theorem][In a finite acyclic game where both players have
  the same moves and whoever cannot move loses,
  $g(x) = "mex" {g(y) : x -> y}$. A sum of games, where a move
  changes one component, has $g = g_1 xor dots xor g_k$, and the
  player to move loses iff $g = 0$. To win, move in a component
  with $g_i xor g < g_i$ to a position of value $g_i xor g$.]
- A move that splits a component into independent parts leads to
  the XOR of their values.
- Different moves for the two players (partizan games): no
  Grundy values; solve win/lose on the whole state.
]
- Tree, each move claims a connected set of free vertices next to
  the claimed set (which stays connected): the position is the sum
  of the subtrees hanging off the claimed set. Memoise one value
  per directed edge $u -> v$, the part on $v$'s side entered at
  $v$ (these parts have total size $n(n - 1)$); a start $s$ is
  worth the XOR over its neighbours $v$ of $s -> v$.

=== Nim and relatives
#fact[Misère Nim][Whoever makes the last move loses. If every pile
  has at most 1 stone, the mover wins iff the number of piles of
  size 1 is even; otherwise iff the XOR of the piles is nonzero.]
#fact[Subtraction games][If every amount $1, dots, M - 1$ is
  allowed and no multiple of $M$ is, then $g(n) = n mod M$; e.g.
  amounts with at most $m$ set bits: $M = 2^(m + 1) - 1$#full[
  (Digit sums in _Number theory facts_)]. For any finite set of
  allowed amounts, $g$ is eventually periodic: tabulate it and
  find the period.]
#fact[Staircase Nim][Coins on steps $0, 1, dots$; a move shifts
  coins from step $i > 0$ to step $i - 1$. It is Nim on the odd
  steps: moves from even steps are undone by the opponent.]
#fact[Moore's Nim][Up to $k$ piles may be reduced in one move. The
  mover loses iff for every bit, the number of piles with that bit
  set is divisible by $k + 1$.]
#fact[Wythoff][Two piles; take any amount from one pile or the
  same amount from both. The losing positions $(a, b)$ with
  $a <= b$ are $(floor(j phi), floor(j phi) + j)$ for $j >= 0$,
  $phi = (1 + sqrt(5)) \/ 2$ (sort the piles first); exactly,
  $floor(j phi) = floor((j + floor(sqrt(5 j^2))) \/ 2)$ with an
  integer square root.]
#fact[Green Hackenbush][On a rooted tree a move deletes an edge
  and everything no longer connected to the root.
  $g(v) = xor.big_c (g(c) + 1)$ over the children $c$ of $v$; a
  path of $n$ edges is worth $n$. With cycles, first contract each
  2-edge-connected part to one vertex; its $E$ edges become loops,
  together worth $E mod 2$ (fusion principle).]
#fact[Lasker's Nim][Take any amount, or split a pile into two
  nonempty piles: $g(4 i + 1) = 4 i + 1$, $g(4 i + 2) = 4 i + 2$,
  $g(4 i + 3) = 4 i + 4$, $g(4 i + 4) = 4 i + 3$.]

=== Strategy arguments
#full[
- Mirror: on a symmetric position the second player copies the
  first through the centre (two equal piles, a symmetric board);
  if the centre is a legal move, the first player takes it and
  then mirrors.
- Pairing: split the moves into pairs and answer each move with
  its partner.
- Strategy stealing: if an extra move never hurts and there are
  no draws, the first player wins (Chomp, Hex). It shows who
  wins, not how.
]
- Fixed length: if every play has the same number of moves (each
  move adds one item to a forced final set), only that number
  matters. Writing $abs(x - y)$ for two numbers on the board until
  nothing is new (Differences in _Number theory facts_) takes
  $M \/ g - n$ moves from $n$ distinct positive numbers with gcd
  $g$ and maximum $M$.
- Token on an undirected graph, visited vertices deleted: the
  mover wins iff the start vertex is in every maximum matching,
  i.e. $nu(G - s) < nu(G)$.

#full[
=== More
- Games with chance: value of a chance node = probability-weighted
  average; a cycle in the states gives an equation (solve it) or
  value iteration until changes are below $10^(-12)$.
- Remoteness (Steinhaus): $r = 0$ if the mover cannot move, else
  $r = 1 +$ the least even child $r$ if there is one, else
  $1 +$ the largest child $r$. The mover wins iff $r$ is odd, and
  $r$ is the length of play when the winner hurries and the loser
  stalls. Nim with total $T$ and XOR $X$: $r = T$ if $X = 0$, else
  $1 + T - max_i (a_i - (a_i xor X))$.
- Every move succeeds with probability $s > 0$, the same for all
  moves, and otherwise passes the turn: the mover wins with
  $W = (1 - s min W_"child") \/ (2 - s)$, so the best move is the
  one remoteness picks and $W = (1 - (-s \/ (2 - s))^r) \/ 2$, with
  $r$ the remoteness of the game without failures.
- Zero-sum game with mixed strategies (simultaneous moves, or the
  opponent sees your probabilities but not your draw): over your
  mix $x$, maximise $v$ with $sum_i x_i A_(i j) >= v$ for every $j$
  and $sum_i x_i = 1$ by LP (`linalg/simplex`), after adding a
  constant to $A$ so that $v > 0$; the dual prices of the $j$
  constraints are the opponent's best mix.
- Players collect points (both play optimally): with $f(s)$ the
  mover's points minus the other's from $s$ on,
  $f(s) = max("gain" - f(s'))$ over moves $s -> s'$.
- A fixed, huge number $N$ of alternating moves, scored at the
  end: the value tables (max or min over the moves, built
  backwards) take only score values, so the two-move step is
  eventually periodic. The cycle can be as long as an lcm of the
  move graph's cycle lengths, so this is fast only with a proven
  small bound $s$ on where it starts (in moves) and its length $l$
  (in two-move steps, or a multiple of it): for $N >= s$ use
  $s + ((N - s) mod 2 l)$ moves. Clamping $N$ with its parity is
  right only if $l = 1$. Maps built from max and min commute with
  thresholds, $[f(a) >= t] = f([a >= t])$, so the bound needs
  proving on 0/1 scores only: the start is the latest and the
  length the lcm over all $t$ (0-1 principle in _Constructive
  problems and invariants_). If every move can be undone and every
  position has one, the value for $N >= 1$ is that for
  $2 - (N mod 2)$ moves: each player undoes every later move of the
  other.
- Hidden information that the opponent need not commit to (a
  hider that only has to stay consistent with the answers): play
  against the set of positions still possible; the hider becomes
  an adversary choosing each answer. Memoise on that set.
- Searching a forest: each turn probe a vertex $x$; a hidden
  target not at $x$ stays or moves to a neighbour other than $x$.
  Some fixed probe sequence always catches it iff every component
  is a caterpillar (no vertex has three neighbours of degree
  $>= 2$): along the spine, at $v$ probe $v, ell_1, v, ell_2,
  dots, v$ over its leaves $ell_i$.
- Recognition: "both play optimally" plus independent piles,
  subtrees or segments: Sprague-Grundy. Huge counts with a simple
  rule: tables and periods. A modification step before the game
  ("change the fewest cells so Alice wins"): characterise the
  winner exactly first, then optimise.

=== Patterns from brute force
Large inputs with a simple rule hide a period or a formula. Write
the brute force, print tables over each parameter, guess, then
check the guess against the brute force on every small case.
Reduce objects to a small invariant first: if only "is the
product a square mod $p$" matters, each number is one Legendre bit
($a^((p - 1) \/ 2) mod p = plus.minus 1$, multiplicative; a
multiple of $p$ makes the product 0, a square), so the
state is a few counts and a parity; tabulate those.
#lang-code(
  cpp: "// g[n] for n < N; opts(n, g) lists the values of the moves
template<class F> vi grundy(int N, F opts) {
  vi g(N);
  rep(n, 0, N) {
    vi s = opts(n, g);
    sort(all(s));
    for (int v : s) g[n] += v == g[n]; // mex
  }
  return g;
}
auto opts = [](int n, const vi& g) { // take 1, 3 or 4
  vi s;
  for (int d : {1, 3, 4}) if (d <= n) s.push_back(g[n - d]);
  return s; // splitting into a, b: push g[a] ^ g[b]
};
vi g = grundy(100, opts); // 0 1 0 1 2 3 2, period 7",
  py: "def grundy(N, opts):  # opts(n, g): values of the moves
  g = [0] * N
  for n in range(N):
    s = set(opts(n, g))
    while g[n] in s:
      g[n] += 1
  return g
# take 1, 3 or 4; splitting into a, b: g[a] ^ g[b]
opts = lambda n, g: [g[n - d] for d in (1, 3, 4) if d <= n]
g = grundy(100, opts)  # 0 1 0 1 2 3 2, period 7",
)
]
