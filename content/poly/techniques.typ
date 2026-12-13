#import "/typst/notes.typ": *

#full[
Tools: `poly/ntt` (products), `poly/poly-ops` (inverse, log, exp,
power, division), `poly/lagrange`, `poly/linear-rec`,
`poly/subset-transforms`. Modelling with series is in the
generating functions note; this note is about computing them.
]

=== NTT primes and sizes
#table(
  columns: 4,
  table.header[prime $p$][$p - 1$][longest NTT][root],
  [998244353], [$119 dot 2^23$], [$2^23$], [3],
  [167772161], [$5 dot 2^25$], [$2^25$], [3],
  [469762049], [$7 dot 2^26$], [$2^26$], [3],
  [754974721], [$45 dot 2^24$], [$2^24$], [11],
  [1004535809], [$479 dot 2^21$], [$2^21$], [3],
)
#full[
- A primitive $2^k$-th root of unity is $g^((p - 1) \/ 2^k)$ for
  the root $g$ above. The modulus 998244353 in a statement is the
  setter's hint that NTT is welcome.
]
- For a modulus $m$ such as $10^9 + 7$, use `poly/fft-mod` or
  combine the second through fourth primes with CRT. With input
  residues in $[0, m)$ and at most $n$ terms per coefficient,
  $n m^2 < 2^85$ is enough for unique reconstruction.
#full[
- `conv` pads by itself. With `ntt` called directly, the length $n$
  must be a power of two $>= |a| + |b| - 1$, the number of
  coefficients of the product. A shorter transform gives the
  cyclic product: $x^n$ lands on $x^0$.#cpp[ Reduce negative
  values into `[0, MOD)` first.]
]
#full[

=== Divide-and-conquer products
#fact[Many factors][For $P_1 P_2 dots P_m$ of total degree $D$
  multiply in rounds, two at a time: every coefficient takes part
  in $O(log m)$ products, $O(D log D log m)$ in all. Multiplying
  left to right is $O(D^2)$.]
#lang-code(
  cpp: "deque<vl> q(all(P)); // multiply all polynomials in P
while (sz(q) > 1) {
  q.push_back(conv(q[0], q[1]));
  q.pop_front();
  q.pop_front();
}
vl product = q.empty() ? vl{1} : q.front();",
  py: "from collections import deque
q = deque(P)  # multiply all polynomials in P
while len(q) > 1:
  q.append(conv(q.popleft(), q.popleft()))
product = q[0] if q else [1]",
)
- Uses: $product_i (1 + y_i x)$ gives all elementary symmetric
  sums $e_k$; one row of Stirling numbers of the first kind is
  $x (x + 1) dots (x + n - 1)$; "each item adds $a_i x^(s_i)$ or
  $b_i x^(t_i)$".
- A DP with $s$ states where each element is skipped or taken
  ($times x$) is a product of $s times s$ matrices of polynomials.
  Multiply them by halves; in a merge, `ntt` all $2 s^2$ entries
  once at a common length, combine pointwise and invert $s^2$
  results.
- Weighted sums of prefix products $sum_t c_t product_(j < t) P_j$:
  each block returns its product $F$ and its weighted sum $H$;
  merge $F = F_L F_R$, $H = H_L + F_L H_R$. $O(D log^2 D)$ for
  total degree $D$.
- The transpose, $q_t = sum_i a_i [x^i] product_(j < t) P_j$ for
  every $t$, also in $O(D log^2 D)$. Recurse on $[l, r]$ with a
  vector $a$ such that $q_t = sum_i a_i [x^i] product_(l <= j < t)
  P_j$ there: the left half $[l, m]$ keeps $a$, the right half gets
  the correlation $a'_i = sum_s g_s a_(s + i)$ with
  $g = P_l P_(l + 1) dots P_m$ (a product tree), a leaf $t$ gives
  $q_t = a_0$, and $a$ needs only $1 + sum_(l <= j < r) deg P_j$
  entries. Falling moments
  $Q_k = sum_u X_u^(underline(k)) = k! sum_u binom(X_u, k)$ for all
  $k <= n$: $P_j = x - j$ and $a$ the power sums
  $a_i = sum_u X_u^i$, from
  $ln product_u (1 - X_u z) = -sum_(i >= 1) a_i z^i \/ i$ ($a_0$ is
  the count). $X_u$ may be huge: only $X_u mod p$ matters while
  $k < p$.

]

=== Online (relaxed) convolution
When $f_t$ needs $"acc"_t = sum_(0 < i <= t) g_i f_(t - i)$ and then
a non-linear step (a min, a per-index fix-up), $f$ cannot be
multiplied in one go. Split $[l, r)$ at $m$: finish $[l, m)$, add
$f[l, m) times g[0, r - l)$ into $"acc"$ on $[m, r)$, then do
$[m, r)$. Each pair $(i, t)$ meets once, where they are split:
$O(n log^2 n)$.#py[ Depth $log n$, so recursion is fine in PyPy.]
#lang-code(
  cpp: "void cdq(int l, int r) { // f, g, acc: vl of length n
  if (r - l == 1) return void(f[l] = finish(l, acc[l]));
  int m = (l + r) / 2;
  cdq(l, m);
  vl c = conv(vl(f.begin() + l, f.begin() + m),
              vl(g.begin(), g.begin() + r - l));
  rep(t, m, r) acc[t] = (acc[t] + c[t - l]) % MOD;
  cdq(m, r);
}",
  py: "def cdq(l, r):  # f, g, acc: lists of length n
  if r - l == 1:
    f[l] = finish(l, acc[l])
    return
  m = (l + r) // 2
  cdq(l, m)
  c = conv(f[l:m], g[: r - l])
  for t in range(m, r):
    acc[t] = (acc[t] + c[t - l]) % MOD
  cdq(m, r)",
)
#full[
Call `cdq(0, n)` with `acc` all zero. `finish(t, x)` is yours: it
returns $f_t$ from $x = "acc"_t$, which is complete by then. `g[0]`
is never used.
#import "/typst/fig.typ": *
#canvas(
  220pt,
  62pt,
  tag(14pt, 13pt, [`f`]),
  region(30pt, 8pt, 80pt, 10pt, radius: 0pt, stroke: 0.5pt + ink),
  region(110pt, 8pt, 80pt, 10pt, fill: white, radius: 0pt, stroke: 0.5pt + ink),
  tag(70pt, 13pt, [final]),
  tag(150pt, 13pt, [not yet known]),
  tag(30pt, 3pt, [`l`], fill: soft),
  tag(110pt, 3pt, [`m`], fill: soft),
  tag(190pt, 3pt, [`r`], fill: soft),
  tag(14pt, 41pt, [`acc`]),
  region(30pt, 36pt, 80pt, 10pt, fill: white, radius: 0pt, stroke: 0.5pt + ink),
  region(110pt, 36pt, 80pt, 10pt, radius: 0pt, stroke: 0.5pt + ink),
  arrow((70pt, 18.5pt), (148pt, 35.5pt)),
  tag(84pt, 30pt, [$times$ `g[0, r - l)`]),
  place(dx: 0pt, dy: 50pt, box(width: 220pt, align(center)[
    `acc[t] += ` $sum_(l <= i < m) f_i g_(t - i)$ for `m <= t < r`
  ])),
)
]
- A linear step $f_t = h_t + "acc"_t$ needs no recursion:
  $f = h \/ (1 - g)$ after setting $g_0 = 0$ ($"acc"$ never reads
  $g_0$), one `poly_inv` and one `conv`.
- Both factors unknown ($f_t = sum_(i + j = t - 1) f_i f_j$): at
  $l = 0$ multiply $f[0, m)$ by itself; for $l > 0$ multiply
  $f[l, m)$ by $f[0, r - l)$ and add twice. Pad $n$ to a power of
  two so that $r - l <= l$ there.

#full[
=== Answer polynomial in a parameter
`poly/lagrange` (Notes) covers a DP over values $0, dots, K$ whose
answer is a polynomial in $K$, its degree, and a DP dimension that
only adds under merges replaced by a variable $z$. Further:
- Lattice points in the $t$-times dilated lattice polytope: a
  polynomial in $t$ of degree = dimension (Ehrhart).
- With that $z$ (a component size, a total weight) and an answer
  $sum_s q_s ["count with size" s]$, $s <= n$: precompute weights
  $w_j$ with $sum_j w_j z_j^s = q_s$; the answer is
  $sum_j w_j "DP"(z_j)$, no interpolation. A 2-D tree knapsack in
  $O(n^4)$ becomes $O(n^3)$.
- A rational answer $N(x) \/ D(x)$ with a known denominator (such
  as $product_i (1 - i x)^(c_i)$) and $deg N <= d$: run the scalar
  DP at $d + 1$ points $x_0$ that are not poles, multiply by
  $D(x_0)$, `interpolate` $N$, then expand $N \/ D$ by dividing by
  each factor $1 - i x$: $s_n <- s_n + i s_(n - 1)$ for increasing
  $n$.
- A fixed linear transition repeated $N$ times (fixed matrix or
  automaton) gives a linear recurrence instead:
  `poly/linear-rec`.

=== Coefficient windows
- Middle product: for $a$ with $n$ and $b$ with $m >= n$
  coefficients, a cyclic convolution of any length $L >= m$ gives
  the coefficients $n - 1, dots, m - 1$ of $a b$ exactly (wrapped
  terms land below $n - 1$). This can halve the required NTT
  length compared with the full product. In general a cyclic
  product of length $L$ is exact at the indices from
  $n + m - 1 - L$ to $L - 1$.
  #import "/typst/fig.typ": *
  #canvas(
    220pt,
    50pt,
    region(20pt, 14pt, 180pt, 10pt, fill: white, radius: 0pt, stroke: 0.5pt + ink),
    region(60pt, 14pt, 100pt, 10pt, radius: 0pt, stroke: 0.5pt + ink),
    tag(110pt, 19pt, [exact]),
    tag(40pt, 19pt, [mixed]),
    tag(180pt, 19pt, [wraps]),
    tag(20pt, 8pt, [0], fill: soft),
    tag(60pt, 8pt, [$n + m - 1 - L$], fill: soft),
    tag(160pt, 8pt, [$L$], fill: soft),
    tag(200pt, 8pt, [$n + m - 1$], fill: soft),
    edge((180pt, 24pt), (180pt, 31pt)),
    edge((180pt, 31pt), (40pt, 31pt)),
    arrow((40pt, 31pt), (40pt, 24.5pt)),
    place(dx: 0pt, dy: 35pt, box(width: 220pt, align(center)[
      Coefficients of $a b$: index $k >= L$ is added to index
      $k - L$.
    ])),
  )
- Binomial kernel: $sum_(i < h) f_i binom(h - 1 - i + t, t)$ for
  $t = 0..w$ is $1\/t!$ times coefficient $h - 1 + t$ of $U F$ with
  $U_i = f_i \/ (h - 1 - i)!$ and $F_m = m!$, $m < h + w$: a middle
  product, cyclic length $h + w$.
- $[y^n] E(y) B(y)^n$ for every $n < N$, $deg B = d$: divide and
  conquer over $n$. For $[l, r)$ only the coefficients of $E B^l$
  with exponents in $[d l - (d - 1) r, r)$ matter. Recurse left on
  the sub-window for $[l, m)$; for the right half multiply the
  window by $B^(m - l)$ (a middle product) and keep
  $[d m - (d - 1) r, r)$. $O(N log^2 N)$ for constant $d$; for
  $B = (1 + y)^2$ the powers are binomials.
- $[x^(c_i)]$ of a prefix times a suffix product for every $i$:
  All but one (Offline techniques), carrying only the window of
  coefficients that the leaves below can still read.

=== Sums as convolutions
- Binomial sums: expand into factorials and split into a factor
  in $i$, one in $k - i$ and one in $k$:
  $sum_i p_i binom(n - i, k - i) = 1/((n - k)!) sum_i (p_i (n - i)!) dot 1/((k - i)!)$,
  one `conv` for all $k$.
- Correlations $sum_i a_i b_(i + d)$: reverse $a$ (`poly/ntt`
  figure). Cyclic $sum_i a_i b_((i + d) mod n)$ with $|a| = |b| = n$:
  multiply the reversed $a$ by $b$ written twice; the answer for
  $d$ is at index $n - 1 + d$.

=== Transforms on bit masks
#table(
  columns: 3,
  table.header[condition][per bit][tool],
  [sum over $T subset.eq S$], [$(u, v) -> (u, u + v)$],
  [#cpp[`'|'`]#py[`"|"`] zeta],
  [sum over $T supset.eq S$], [$(u, v) -> (u + v, v)$],
  [#cpp[`'&'`]#py[`"&"`] zeta],
  [exactly $S$ from within $S$], [$(u, v) -> (u, v - u)$],
  [#cpp[`'|'`]#py[`"|"`] inverse (Möbius)],
  [$sum_T (-1)^(|S inter T|) a_T$], [$(u, v) -> (u + v, u - v)$],
  [#cpp[`'^'`]#py[`"^"`] (Hadamard)],
  [pairs with `i op j == S`], [transform, multiply, invert],
  [`bit_conv`],
  [disjoint $i union j = S$], [zeta per rank, product in rank],
  [`subset_conv`],
)
Per bit: $u$ is the entry without that bit, $v$ the entry with it.
- Sizes: $n = 20$ gives $n 2^n = 2 dot 10^7$ (easy) and
  $n^2 2^n = 4 dot 10^8$ (subset convolution: 1 s and 200 MB in
  C++, 7 s and 450 MB in PyPy). Enumerating all submasks of all
  masks is $3^n$: $4 dot 10^7$ at $n = 16$, $3.5 dot 10^9$ at
  $n = 20$.
- The XOR inverse divides by $2^n$: fine modulo an odd prime,
  impossible modulo $2^64$; with exact integers the division is
  exact if the values fit.
- Wildcard patterns over ${0, 1, ?}^n$: per coordinate
  $(x_0, x_1) -> (x_0, x_1, x_0 + x_1)$ gives all $3^n$ subcube
  sums in $O(3^n)$.
- XOR moves that depend only on the weight ("flip exactly $a$ of
  $n$ bits"): the transform depends only on the weight $j$ of the
  frequency, the Krawtchouk number
  $K_a (j) = [t^a] (1 + t)^(n - j) (1 - t)^j$ with
  $(a + 1) K_(a + 1) = (n - 2j) K_a - (n - a + 1) K_(a - 1)$. Work on
  the $n + 1$ weights in $O(n^2)$: the number of ways to get from
  0 to a fixed $y$ of weight $r$ with moves $a_1, a_2, dots$ is
  $2^(-n) sum_j K_j (r) product_i K_(a_i) (j)$.
]
