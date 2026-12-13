#import "/typst/notes.typ": *
#let xor = sym.plus.o

#full[
=== Single bits
#lang-code(
  cpp: "x & -x                    // lowest set bit, as a number
x & (x - 1)                // x without its lowest set bit
x >> i & 1                 // bit i; set it with x | 1ULL << i
__builtin_popcountll(x)    // number of set bits
__lg(x)                    // highest set bit index; x > 0
__builtin_ctzll(x)          // lowest set bit index; x > 0
x ? __lg(x) + 1 : 0        // number of bits needed, 0 for 0
x ? __builtin_ctzll(x) : 64 // trailing zeros, 64 for 0
x <= 1 ? 1ULL : 2ULL << __lg(x - 1) // next power of 2 >= x",
  py: "x & -x                 # lowest set bit, as a number
x & (x - 1)            # x without its lowest set bit
x >> i & 1             # bit i; set it with x | 1 << i
x.bit_length() - 1     # index of the highest bit; x > 0
(x & -x).bit_length() - 1  # index of the lowest bit; x > 0
x.bit_length()         # bits needed, 0 for 0
1 << (x - 1).bit_length()  # smallest power of 2 >= x >= 1",
)
#cpp[Use `unsigned long long x` for these 64-bit masks. Guard
  `__lg` and `__builtin_ctzll` against zero. Rounding up to a power
  of two needs $x <= 2^63$. Use `1ULL << i` for $0 <= i < 64$.]
]
#full[#py[`x.bit_count()` counts set bits: a 3.10 method that PyPy
  7.3.15 has too, 10 times faster than `bin(x).count("1")`. Ints
  of $2^63$ and more are big ints, about 10 times slower: keep
  masks within 62 bits. Negative ints act as infinite two's
  complement: `-1 >> k == -1`, `~x == -x - 1`.]]

=== Loops over sets
#full[#lang-code(
  cpp: "for (int s = m; s; s = (s - 1) & m) {} // submasks > 0 of m
for (int s = m; s < 1 << n; s = (s + 1) | m) {} // supersets
for (auto t = x; t; t &= t - 1) {
  int i = __builtin_ctzll(t); // each set bit i of x
}",
  py: "s = m                # submasks > 0 of m, decreasing
while s:
  ...                # use s
  s = (s - 1) & m
s = m                # supersets of m within n bits
while s < 1 << n:
  ...
  s = (s + 1) | m
t = x                # each set bit i of x
while t:
  low = t & -t
  i = low.bit_length() - 1
  t ^= low",
)
#import "/typst/fig.typ": *
#canvas(
  214pt,
  38pt,
  tag(107pt, 5pt, [Submasks of $m = 1011_2$ in the order the loop visits them:], width: 214pt),
  cells(16pt, 13pt, ([`1011`], [`1010`], [`1001`], [`1000`], [`0011`], [`0010`], [`0001`]), w: 26pt, index: false),
  tag(107pt, 31pt, [decreasing; it stops before 0, so add the empty set yourself], fill: soft, width: 214pt),
)
All submask loops over every $m$ below $2^n$ take $3^n$ steps
together. The superset loop visits the supersets in increasing
order, $m$ first.
]
#block(breakable: false, lang-code(
  cpp: "using ull = unsigned long long;
ull next_comb(ull x) { // next larger with the same popcount
  ull c = x & -x, r = x + c;
  return (((r ^ x) >> 2) / c) | r;
} // the k-subsets of n bits, 1 <= k <= n < 64:
for (ull x = (1ULL << k) - 1; x < 1ULL << n; x = next_comb(x)) {}",
  py: "def next_comb(x):    # next larger with the same popcount
  c = x & -x
  r = x + c
  return ((r ^ x) >> 2) // c | r",
))

=== Identities
#full[
- Let $f(n) = 0 xor 1 xor dots xor n$ and $f(-1) = 0$. Then
  $f(n)$ is $n, 1, n + 1, 0$ for $n mod 4 = 0, 1, 2, 3$,
  respectively. The XOR of $[l, r]$ is $f(r) xor f(l - 1)$.
]
- The smallest XOR of two elements of a set is attained by two
  neighbours in sorted order.#full[ Largest XOR pair: binary
  trie (`ds2/binary-trie`); of a subset: `linalg/xor-basis`.]
- Gray code $g(i) = i xor floor(i \/ 2)$ (`i ^ i >> 1`): $g(i)$ and
  $g(i + 1)$ differ exactly in the lowest set bit of $i + 1$, and
  $g(2^n - 1)$ and $g(0)$ in bit $n - 1$, so the codes of
  $0, dots, 2^n - 1$ form a cycle. Inverse: $i$ is the XOR of
  $floor(g \/ 2^j)$ over all $j >= 0$.
#full[
  #import "/typst/fig.typ": *
  #canvas(
    214pt,
    48pt,
    tag(10pt, 17pt, [$g(i)$]),
    cells(22pt, 12pt, ([`000`], [`001`], [`011`], [`010`], [`110`], [`111`], [`101`], [`100`]), w: 23pt),
    tag(10pt, 29pt, [bit]),
    cells(22pt, 24pt, ([], [0], [1], [0], [2], [0], [1], [0]), w: 23pt, index: false, marks: ("0": tint)),
    tag(107pt, 42pt, [bit: the one that changed from $g(i - 1)$; $g(7)$ and $g(0)$ differ in bit 2], fill: soft, width: 214pt),
  )
  - $a + b = (a xor b) + 2 (a "&" b)$: XOR adds without carries, so
    $a + b = a xor b$ iff $a "&" b = 0$. For $a >= b >= 0$:
    $a - b <= a xor b <= a + b$.
  - $x xor (x + 1) = 2^(t + 1) - 1$, where $t$ is the number of
    trailing 1 bits of $x$: adding 1 clears them and sets the next
    bit.
  #cpp[
    - Precedence: `x & 1 == 0` means `x & (1 == 0)`; shifts bind
      looser than `+`: `1 << n - 1` is `1 << (n - 1)`.
  ]
  #py[
    - Precedence: comparisons bind looser than `&`, so `x & 1 == 0`
      works; shifts bind looser than `+`: `1 << n - 1` is
      `1 << (n - 1)`.
  ]
]

#full[
=== More facts and cues
- Gray code, recursively: $0$ followed by $G_(n - 1)$, then $1$
  followed by $G_(n - 1)$ reversed.
- "XOR each vertex with its children", $t$ times, i.e.
  $(I + C)^t$ over GF(2): _Tree techniques_.
- For a fixed right end $r$, the ORs (or ANDs, or GCDs) of
  $a_l, dots, a_r$ over all $l$ take $O(log V)$ distinct values
  (at most $b + 1$ for values below $2^b$): keep the list of
  distinct values with their leftmost $l$ and update it per
  element, $O(n log V)$ in total.
- Items of sizes $2^j$ ($a_j$ of each) fit into bins of capacities
  $H_i$ iff for every $l$:
  $sum_i floor(H_i \/ 2^l) >= sum_(j >= l) a_j 2^(j - l)$.
  Largest first, into any bin with room, is optimal: powers of two
  up to $2^l$ with total at least $2^l$ contain a subset summing to
  exactly $2^l$.
- $[l, r] xor k$, the set of $y xor k$ for $l <= y <= r$, is a union
  of at most $B$ ranges for $B$-bit values (checked exhaustively
  for $B <= 8$, where $B$ ranges do occur; not proven). Split $[l, r]$ into
  aligned blocks $[c 2^j, (c + 1) 2^j)$ as a segment tree does (at
  most $2 B - 2$ for $B >= 2$); XOR by $k$ maps such a block to the
  aligned block that starts at $(c 2^j) xor k$ with the low $j$
  bits cleared, and adjacent images merge. In the binary trie,
  $[0, m]$ is the path to $m$ plus the left sibling subtree at every
  level where the path goes right, and XOR by $k$ swaps the two
  children on the levels of the set bits of $k$.
- "Choose numbers so that a bitwise expression is extreme":
  decide bits from the highest down greedily, keeping the
  candidates (or a trie node) that can still reach the prefix.
]
