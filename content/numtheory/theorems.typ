#import "/typst/notes.typ": *

Below `p` is a prime, $v_p (n)$ the exponent of `p` in `n`, and
$d(n)$, $sigma(n)$ the number and the sum of the divisors of `n`.

=== Congruences
#fact[Euler][For any `a` and $e >= log_2 m$:
  $a^e equiv a^(e mod phi(m) + phi(m)) thick (mod m)$; apply it
  recursively to power towers.]
#full[#fact[CRT][$x equiv r_i thick (mod m_i)$ is solvable iff
  $r_i equiv r_j thick (mod gcd(m_i, m_j))$ for all pairs; a
  problem modulo $product p_i^(e_i)$ splits into one per
  $p_i^(e_i)$.]]
#full[#fact[Modulo $2^k$][With unsigned $k$-bit wrap-around, an odd
  `d` has an inverse `y`: from $y = d$, each step
  $y <- y (2 - d y)$ doubles the correct low bits (4 steps for
  $k = 32$, 5 for $k = 64$; $3^(-1) equiv$ `0xAAAAAAAB` modulo
  $2^32$). If $d | x$, then $x\/d equiv x y$ even after `x`
  wrapped, and for $0 <= x < 2^k$: $d | x$ iff
  $x y mod 2^k <= floor((2^k - 1)\/d)$. Powers of 2 do not divide
  out: $x mod 2^k$ of an even `x` gives $x\/2$ only modulo
  $2^(k - 1)$, so an answer modulo $2^m$ that divides by $2^j$
  needs `x` modulo $2^(m + j)$.]]

=== Orders and primitive roots
#full[#fact[Order][For $gcd(a, m) = 1$: $op("ord")(a^k) = op("ord")(a) \/
  gcd(k, op("ord")(a))$.]
#fact[Orders of maps][Modulo a prime $P$, an affine map
  $z -> c z + d$ ($c != 0$), or a triangular matrix of size at
  most $P$ with nonzero diagonal, has order dividing $P (P - 1)$:
  a power $S^n$ of such a map $S$ depends on $n$ only through
  $n mod (P (P - 1))$. $n mod (P - 1)$ is not enough ($z -> z + 1$
  has order $P$), nor is size $P + 1$ (ones on and just above the
  diagonal: order $P^2$).]]
#fact[Carmichael][$lambda(m)$, the least `e` with
  $a^e equiv 1$ for all `a` coprime to `m`: $lambda(p^k) = phi(p^k)$
  for odd `p`, $lambda(2) = 1$, $lambda(4) = 2$,
  $lambda(2^k) = 2^(k - 2)$ for $k >= 3$, and the lcm over the prime
  powers of `m`.]
#fact[Primitive roots][They exist only modulo 1, 2, 4, $p^k$ and
  $2 p^k$ (odd `p`), $phi(phi(m))$ of them; modulo $2^k$, $k >= 3$,
  the units are $plus.minus 5^j$. Modulo `p` with
  $g = gcd(k, p - 1)$: $x^k equiv a$, $p divides.not a$, has `g`
  solutions if $a^((p - 1)\/g) equiv 1$ and none otherwise; a
  primitive `k`-th root of unity exists iff $k | p - 1$.]

=== Quadratic residues
#fact[Legendre symbol][For odd `p`,
  $(a\/p) = a^((p - 1)\/2) mod p in {0, 1, -1}$ is 1 iff `a` is a
  nonzero square#full[ (root: `numtheory/mod-sqrt`)]. It is
  multiplicative in `a`; $(-1\/p) = 1$ iff $p equiv 1 thick (mod 4)$ and
  $(2\/p) = 1$ iff $p equiv plus.minus 1 thick (mod 8)$.]
#full[#fact[Reciprocity][For odd primes $p != q$, $(p\/q) (q\/p) = -1$
  iff `p` and `q` are both $3 mod 4$.]]
#full[#fact[Roots modulo $p^e$][The number of `x` modulo $p^e$ with
  $x^2 equiv a$ is $p^(floor(e\/2))$ if $p^e | a$. Otherwise write
  $a = p^k u$ with $p divides.not u$: none for odd `k`, else
  $p^(k\/2) N_(e - k) (u)$. For odd `p`, $N_j (u)$ is 2 if `u` is a
  square modulo `p` and 0 if not; for $p = 2$, $N_1 = 1$,
  $N_2 = 2 [u equiv 1 thick (mod 4)]$ and
  $N_j = 4 [u equiv 1 thick (mod 8)]$ for $j >= 3$. For a composite
  modulus, multiply over its prime powers (CRT).]]
#fact[Sums of squares][$n = x^2 + y^2$ iff every prime
  $equiv 3 thick (mod 4)$ divides `n` an even number of times; there
  are $4 (d_1 (n) - d_3 (n))$ ordered signed pairs, $d_i$ counting
  the divisors $equiv i thick (mod 4)$. Three squares suffice iff
  $n != 4^a (8 b + 7)$; four always do.]
#full[
#fact[Jacobi symbol][For odd $n = product p_i^(e_i)$,
  $(a\/n) = product (a\/p_i)^(e_i)$. It obeys the same rules and is
  computed like a gcd, without factoring `n`. $(a\/n) = -1$ proves
  that `a` is not a square modulo `n`; $+1$ proves nothing when `n`
  is composite.]
#lang-code(
  cpp: "int jacobi(ll a, ll n) { // n odd positive, a >= 0
  int s = 1;
  for (a %= n; a; a %= n) {
    for (; a % 2 == 0; a /= 2)
      if (n % 8 == 3 || n % 8 == 5) s = -s;
    swap(a, n);
    if (a % 4 == 3 && n % 4 == 3) s = -s;
  }
  return n == 1 ? s : 0;
}",
  py: "def jacobi(a, n):  # n odd positive
  a, s = a % n, 1
  while a:
    while a % 2 == 0:
      a //= 2
      if n % 8 in (3, 5):
        s = -s
    a, n = n, a
    if a % 4 == 3 and n % 4 == 3:
      s = -s
    a %= n
  return s if n == 1 else 0",
)
]

=== Factorials and binomials
#fact[Modulo $p^k$][Only multiples of `p` lack inverses: write
  each factor as $p^v u$ with $p divides.not u$, add and subtract
  the exponents `v` as integers and multiply the units
  $u mod p^k$ (to divide, multiply by $u^(-1)$). The value is
  $p^v u mod p^k$, zero once $v >= k$.]
#fact[Lifting the exponent][Odd `p`, $p | a - b$, $p divides.not a b$:
  $v_p (a^n - b^n) = v_p (a - b) + v_p (n)$; for odd `n` and
  $p | a + b$ also $v_p (a^n + b^n) = v_p (a + b) + v_p (n)$. For
  odd `a`, `b` and even `n`: $v_2 (a^n - b^n) = v_2 (a - b) +
  v_2 (a + b) + v_2 (n) - 1$; for odd `n` it is $v_2 (a - b)$.]

=== Multiplicative functions
#full[For $n = product p_i^(e_i)$: $phi(n) = n product_i (1 - 1\/p_i)$,
$d(n) = product_i (e_i + 1)$,
$sigma(n) = product_i (p_i^(e_i + 1) - 1)\/(p_i - 1)$, and
$mu(n) = (-1)^k$ if `n` is a product of `k` distinct primes, else 0.
`numtheory/sieve` gives $phi$ and $mu$ up to $10^7$; its Tweak
adds $d$ and $sigma$.]
#fact[Totients][$phi(m n) = phi(m) phi(n) dot g\/phi(g)$ with
  $g = gcd(m, n)$. For $g | n$, $phi(n\/g)$ of the $x in [0, n)$ have
  $gcd(x, n) = g$.#full[ Jordan's $J_k (n) = n^k product_(p | n)
  (1 - p^(-k))$ counts the $k$-tuples modulo `n` whose gcd with
  `n` is 1; $sum_(d | n) J_k (d) = n^k$, and for $d | n$ exactly
  $J_k (d)$ elements of $(ZZ_n)^k$ have additive order `d`
  (Burnside over the translations of a $k$-dimensional torus).]]
#fact[Dirichlet][$(f * g)(n) = sum_(d | n) f(d) g(n\/d)$ keeps
  multiplicativity. With $1(n) = 1$, $op("id")(n) = n$ and
  $epsilon(n) = [n = 1]$: $mu * 1 = epsilon$, $phi * 1 = op("id")$,
  $phi = mu * op("id")$, $1 * 1 = d$, $op("id") * 1 = sigma$.
  Möbius inversion: $g = f * 1 <=> f = g * mu$; over multiples,
  $g(d) = sum_(d | m) f(m) <=> f(d) = sum_(d | m) mu(m\/d) g(m)$.]
#full[#fact[Divisor transforms][For an array `a[1..n]`, one pass per
  prime $p <= n$ (`primes` from `numtheory/sieve`) replaces `a` in
  place by its sums over divisors, or over multiples up to `n`, in
  $O(n log log n)$; the loop in the opposite direction with `-=`
  undoes it (Möbius inversion).
  gcd convolution $c_g = sum_(gcd(i, j) = g) a_i b_j$: take
  multiple sums of `a` and `b`, multiply entry by entry, undo. lcm
  convolution (lcm $<= n$): the same with divisor sums.]
#lang-code(
  cpp: "for (int p : primes) { // a[k] = sum of old a[d], d | k
  rep(i, 1, n / p + 1) a[i * p] += a[i];
} // undo: for (int i = n / p; i >= 1; i--) a[i * p] -= a[i];
for (int p : primes) { // a[k] = sum of old a[m], k | m
  for (int i = n / p; i >= 1; i--) a[i] += a[i * p];
} // undo: rep(i, 1, n / p + 1) a[i] -= a[i * p];",
  py: "for p in primes:  # a[k] = sum of old a[d], d | k
  for i in range(1, n // p + 1):
    a[i * p] += a[i]
# undo: for i in range(n // p, 0, -1): a[i * p] -= a[i]
for p in primes:  # a[k] = sum of old a[m], k | m
  for i in range(n // p, 0, -1):
    a[i] += a[i * p]
# undo: for i in range(1, n // p + 1): a[i] -= a[i * p]",
)
]
#fact[Prefix sums][If $h = f * g$ and the prefix sums of $g$ and
  $h$ are easy, $g(1) S_f (n) = S_h (n) - sum_(d = 2)^n g(d)
  S_f (floor(n\/d))$ over floor blocks, memoised on the values
  $floor(n\/i)$ and sieved up to $n^(2\/3)$: $O(n^(2\/3))$ (Du).
  $phi$: $g = 1$, $h = op("id")$; $mu$: $g = 1$, $h = epsilon$.]
#fact[Min_25][Multiplicative $f$ with $f(p)$ a polynomial in $p$:
  $G(v) = sum_(p <= v) f(p)$ for all $v = floor(n\/i)$ from one
  `numtheory/prime-count` table per monomial. Then $S(v, j)$, the
  sum of $f(i)$ over $2 <= i <= v$ with no prime factor below
  $p_j$, is $G(v) - G(p_(j - 1)) + sum_(k >= j, p_k^2 <= v)
  sum_(e >= 1, p_k^(e + 1) <= v) (f(p_k^e) S(floor(v\/p_k^e),
  k + 1) + f(p_k^(e + 1)))$, and $sum_(i <= n) f(i) = f(1) +
  S(n, 1)$. Recurse without memo (depth $O(log n)$).]
#fact[gcd sums][Write $[gcd(i, j) = 1] = sum_(d | i, d | j) mu(d)$
  or $gcd(i, j) = sum_(d | i, d | j) phi(d)$ and sum over `d` first:
  the pairs $i <= n$, $j <= m$ with $gcd(i, j) = 1$ number
  $sum_d mu(d) floor(n\/d) floor(m\/d)$; for $gcd = g$ divide `n`
  and `m` by `g`. Also $sum_(i <= n) gcd(i, n) = sum_(d | n) d
  phi(n\/d)$, and the $i <= n$ coprime to $n >= 2$ sum to
  $n phi(n)\/2$. As $gcd(x, s - x) = gcd(x, s)$, the coprime
  pairs $x + y = s$ with $x, y >= 1$ number $phi(s)$, $s >= 2$.]
#fact[Floor blocks][$floor(floor(n\/a)\/b) = floor(n\/(a b))$, so
  recursions on $floor(n\/i)$ stay inside its at most $2 sqrt(n)$
  values.]
#full[
#fact[Block loop][$floor(n\/i)$ is constant for `i` in $[l, r]$ with
  $r = floor(n\/floor(n\/l))$, so a sum of $f(i) g(floor(n\/i))$
  needs one term per block and prefix sums of $f$:]
#lang-code(
  cpp: "for (ll l = 1, r; l <= n; l = r + 1) {
  r = n / (n / l); // n / i == n / l for all i in [l, r]
  ans += (F(r) - F(l - 1)) * g(n / l); // F: prefix sums of f
}",
  py: "l = 1
while l <= n:
  r = n // (n // l)  # n // i == n // l for all i in [l, r]
  ans += (F(r) - F(l - 1)) * g(n // l)  # F: prefix sums of f
  l = r + 1",
)
#{
  import "/typst/fig.typ": *
  let w = 10.4pt
  let x0 = 4pt
  let vals = (20, 10, 6, 5, 4, 3, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
  let marks = (0, 2, 4, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19).map(i => (str(i), tint)).to-dict()
  canvas(
    216pt,
    42pt,
    cells(x0, 8pt, vals.map(str), w: w, marks: marks, first: 1),
    span(x0 + 6 * w + 1pt, x0 + 10 * w - 1pt, 23pt, [7..10]),
    span(x0 + 10 * w + 1pt, x0 + 20 * w - 1pt, 23pt, [`l` = 11, `r` = $floor(20\/floor(20\/11))$ = 20]),
    tag(108pt, 38pt, [$floor(20\/i)$ for `i` = 1..20: 8 blocks, one per distinct value.], width: 216pt),
  )
}
]

=== Primes
#fact[Near powers of ten][The largest prime below $10^k$ is
  $10^k - delta$, for $k = 1, dots, 18$: $delta =$ 3, 3, 3, 27, 9, 17,
  9, 11, 63, 33, 23, 11, 29, 27, 11, 63, 3, 11. The smallest above is
  $10^k + delta$: 1, 1, 9, 7, 3, 3, 19, 7, 7, 19, 3, 39, 37, 31, 37,
  61, 3, 3.]
#fact[Goldbach][Every even $4 <= n <= 4 dot 10^18$ is a sum of two
  primes (verified; the smaller one is tiny, so try $p = 2, 3, 5,
  dots$), and every odd $n >= 7$ is a sum of three primes (proved).]

=== Continued fractions
#fact[Convergents][$x = [a_0; a_1, a_2, dots]$: $a_0 = floor(x)$,
  then continue with $1\/(x - a_0)$; for $x = p\/q$ the $a_i$ are
  Euclid's quotients. With $h_(-2) = 0$, $h_(-1) = 1$,
  $k_(-2) = 1$, $k_(-1) = 0$, $h_i = a_i h_(i - 1) + h_(i - 2)$ and
  $k_i = a_i k_(i - 1) + k_(i - 2)$, $h_i\/k_i = [a_0; dots, a_i]$
  in lowest terms, $h_i k_(i - 1) - h_(i - 1) k_i = (-1)^(i - 1)$
  and $|x - h_i\/k_i| <= 1\/(k_i k_(i + 1))$. For $i >= 1$ a
  fraction closer to `x` than $h_i\/k_i$ has a denominator
  above $k_i$. The closest fraction with denominator at most $N$
  is the closer of the last $h_i\/k_i$ with $k_i <= N$ and
  $(h_(i - 1) + t h_i)\/(k_(i - 1) + t k_i)$,
  $t = floor((N - k_(i - 1))\/k_i)$.]
#fact[Square roots][For a non-square $D$, from $m = 0$, $d = 1$,
  $a = a_0 = floor(sqrt(D))$ repeat $m <- d a - m$,
  $d <- (D - m^2)\/d$, $a <- floor((a_0 + m)\/d)$: exact integers,
  periodic after $a_0$.]
#fact[Pell][$x^2 - D y^2 = 1$ for a non-square $D$: the smallest
  solution is the first convergent $h_i\/k_i$ of $sqrt(D)$ with
  $h_i^2 - D k_i^2 = 1$; all solutions are $x_j + y_j sqrt(D) =
  (x_1 + y_1 sqrt(D))^j$. Values explode: $D = 61$ needs
  $x_1 = 1766319049$.]

=== Miscellany
#fact[Frobenius][For coprime $a, b >= 1$ the largest integer that
  is not $a x + b y$ with $x, y >= 0$ is $a b - a - b$, and
  $(a - 1)(b - 1)\/2$ integers are not. With more coins, Dijkstra on
  residues modulo the smallest coin `c` gives the least
  representable $t_r$ in each class $r$; `n` is representable iff
  $n >= t_(n mod c)$.]
#fact[Pythagorean triples][The primitive ones are
  $(m^2 - n^2, 2 m n, m^2 + n^2)$ with $m > n >= 1$,
  $gcd(m, n) = 1$ and $m - n$ odd, each exactly once; the others are
  their multiples. About $N\/(2 pi)$ primitive triples have
  hypotenuse $<= N$.]
#full[#fact[Remainders][$x mod y < x\/2$ for $1 <= y <= x$, so a
  value changes at most $log_2 x + 1$ times under $x <- x mod a_i$,
  and a remainder $c < x$ needs $x > 2c$.]]
#fact[Differences][Adding $|x - y|$ for members `x`, `y` until
  nothing changes turns a set of positive integers into exactly
  the multiples of its gcd up to its maximum.]
#fact[Floor sums of degree 2][For $i = 0..n$ and
  $q_i = floor((a i + b)\/c)$ ($a, b >= 0$, $c >= 1$) let
  $f = sum q_i$, $g = sum i q_i$, $h = sum q_i^2$, and
  $S_1 = n (n + 1)\/2$, $S_2 = n (n + 1)(2n + 1)\/6$. If $a >= c$
  or $b >= c$, with $a = alpha c + a'$, $b = beta c + b'$ and
  $f', g', h'$ of $(a', b', c, n)$: $f = f' + alpha S_1 +
  beta (n + 1)$, $g = g' + alpha S_2 + beta S_1$, $h = h' +
  2 beta f' + 2 alpha g' + alpha^2 S_2 + beta^2 (n + 1) +
  2 alpha beta S_1$. Otherwise let $M = floor((a n + b)\/c)$; if
  $M = 0$ all are 0, else with $f', g', h'$ of
  $(c, c - b - 1, a, M - 1)$: $f = n M - f'$,
  $g = (M n (n + 1) - h' - f')\/2$, $h = n M (M + 1) - 2 g' -
  2 f' - f$. Depth $O(log)$ like Euclid#cpp[; use `__int128`].#full[ Here `i`
  runs up to `n` inclusive, one term more than `numtheory/floor-sum`.]]
#full[
#fact[Universal Euclid][For $p >= 0$ and $0 <= r < q$ let
  $W(p, q, r, ell, U, R) = U^(c_1) R U^(c_2) R dots U^(c_ell) R$
  with $c_x = floor((p x + r)\/q) - floor((p (x - 1) + r)\/q)$: walk
  along $y = (p x + r)\/q$, writing $U$ when $y$ passes an integer
  and $R$ at each integer $x$. In any monoid $W$ equals
  $W(p mod q, q, r, ell, U, U^(floor(p\/q)) R)$ if $p >= q$. Else
  let $m = floor((p ell + r)\/q)$ and $s = q - r - 1$: it is
  $R^ell$ if $m = 0$, otherwise $R^(floor(s\/p)) U
  W(q, p, s mod p, m - 1, R, U) R^(ell - floor((q m - r - 1)\/p))$.
  $O(log)$ levels like Euclid, each with a few fast powers. With
  $r = 0$ it is the sorted merge of the $i\/p$ ($U$) and the $j\/q$
  ($R$), ties $U$ first. A node holding the counts of $U$ and $R$
  and running sums, merged like a segment-tree node, gives sums of
  $x^a y_x^b$ with $y_x = floor((p x + r)\/q)$; matrices give
  products along the line.]
#{
  import "/typst/fig.typ": *
  let ux = 40pt
  let uy = 20pt
  let ox = 30pt
  let oy = 72pt
  let pt(x, y) = (ox + x * ux, oy - y * uy)
  let letter(x, body) = tag(ox + x * ux, oy + 17pt, body)
  canvas(
    216pt,
    114pt,
    ..range(1, 4).map(y => edge(pt(0, y), pt(4.2, y), stroke: 0.4pt + soft)),
    ..range(1, 5).map(x => edge(pt(x, 0), pt(x, 3.3), stroke: 0.4pt + soft)),
    edge(pt(0, 0), pt(4.2, 0), stroke: 0.5pt + ink),
    edge(pt(0, 0), pt(0, 3.3), stroke: 0.5pt + ink),
    edge(pt(0, 1 / 3), pt(4.2, 9.4 / 3), stroke: 0.8pt + ink),
    ..range(5).map(x => tag(ox + x * ux, oy + 6pt, str(x), fill: soft)),
    ..range(1, 4).map(y => tag(ox - 7pt, oy - y * uy, str(y), fill: soft)),
    tag(ox - 14pt, oy + 6pt, [$x$ =], fill: soft),
    letter(1, [$U R$]),
    letter(2, [$R$]),
    letter(2.5, [$U$]),
    letter(3, [$R$]),
    letter(4, [$U R$]),
    tag(108pt, oy + 28pt, [$W(2, 3, 1, 4, U, R) = U R R U R U R$ along $y = (2 x + 1)\/3$,], width: 216pt),
    tag(108pt, oy + 38pt, [$x$ from 1 to 4: $U$ when $y$ reaches an integer, $R$ at each integer $x$.], width: 216pt),
  )
}
#fact[Zeckendorf][Every $n >= 1$ is uniquely a sum of
  non-consecutive Fibonacci numbers $1, 2, 3, 5, 8, dots$; take the
  largest one $<= n$ greedily.]
#fact[Digit sums][A positive multiple of $b^s - 1$ has base-`b`
  digit sum at least $s (b - 1)$; in binary, at least `s` ones.
  Proof: while the top digit sits at $b^e$, $e >= s$, subtract
  $b^e$ and add $b^(e - s)$: the residue stays, the number
  shrinks, the digit sum never grows, and $b^s - 1$ remains.]
#fact[Small solutions][Among the optimal solutions of: minimise
  $sum b_i x_i$ ($b_i > 0$) over integers $x_i >= 0$ with
  $sum a_i x_i equiv m thick (mod n)$, some has
  $product_i (x_i + 1) <= n$. Otherwise two vectors
  $0 <= V != W <= x$ have equal $sum a_i V_i mod n$; $x - V + W$
  and $x - W + V$ are solutions whose costs average to that of
  `x`, and one of them is lexicographically smaller. With four
  variables, enumerate the small ones and meet in the middle.]
#fact[Balanced words][A cyclic 0/1 word of length `n` with `q`
  ones in which any two windows of equal length differ by at most
  one in their number of ones has
  $w_i = floor((q (i + 1) + theta)\/n) - floor((q i + theta)\/n)$
  for some $0 <= theta < n$: the first `i` letters hold
  $floor((q i + theta)\/n)$ ones. Conversely, for any real
  $alpha in [0, 1]$, marking $i >= 1$ iff
  $ceil(alpha i) > ceil(alpha (i - 1))$ puts $ceil(alpha n)$ marks
  in $1, dots, n$ and $floor(alpha L)$ or $ceil(alpha L)$ in every
  window of $L$ consecutive positions.]
#fact[Continuants][The numerator $K(a_1, dots, a_n)$ of
  $[a_1; a_2, dots, a_n]$ satisfies $K(a_1, dots, a_n) =
  K(a_n, dots, a_1)$. A rational has exactly two expansions,
  $[dots, a_n]$ with $a_n >= 2$ (or a single term) and
  $[dots, a_n - 1, 1]$. So sequences $(a_1, dots, a_n)$ of
  positive integers, $n >= 0$, match one-to-one the rationals
  $y\/x = [a_n; dots, a_1, 1] >= 1$ (empty: $1\/1$), i.e. the
  coprime pairs $x <= y$. Here $(x, y) = (f_n, f_(n + 1))$ for
  $f_0 = f_1 = 1$, $f_(i + 1) = a_i f_i + f_(i - 1)$; then
  $sum_i a_i f_i = f_n + f_(n + 1) - 2$ (telescoping), and
  $x + y$ does not change when the sequence is reversed.]
#fact[Snake graphs][Chain $d$ square tiles, tile $i$ sharing edge
  $e_i$ with tile $i + 1$ ($e_0$, $e_d$ outer edges of the end
  tiles). Sign $e_0, dots, e_d$ with $a_1$ times $+$, $a_2$ times
  $-$, and so on, so $d = sum a_i - 1$; a tile whose two edges
  differ in sign is straight, equal signs make a turn. While tiles
  meet only in the $e_i$ it has exactly $K(a_1, dots, a_n)$ perfect
  matchings (Çanakçı, Schiffler), so mirroring the tail beyond any
  $e_i$ keeps the count if the tail still meets the rest only there.]
#fact[Exactly $X$ tilings by a snake][A proven construction on two
  rails, 4 rows by up to 182 columns, is Exactly $X$ domino tilings
  in _Constructive problems and invariants_. This one is smaller,
  about 10 rows by 55 columns, but only tested:
  $2 times 2$ blocks of cells, each sharing
  two cells with the next, form a snake with $K$ domino tilings if
  no other cells touch: $2 d + 2$ cells, $3 d + 1$ adjacent pairs.
  Mirroring folds it into few rows; opposite vertical runs need 3
  east moves between them. For $X >= 2$ scan $Y < X$ coprime to $X$
  outward from $2 X \/ (1 + sqrt(5))$ until the fold fits, not just
  until $sum a_i$ is small (vertical runs with fewer than 3 east
  moves between them must all climb the same way): $X \/ Y$ starts
  with many 1s (straight tiles), and $d$ is its Stern-Brocot depth
  with $1\/1$ at 0. Empirical: every $X < 1.2 dot 10^7$, the top
  $1.5 dot 10^6$ values below $2^30$ and random samples in between
  fitted 10 rows with at most 85 tiles.]

=== Recognition
- Answer modulo a composite: solve modulo each prime power, then
  CRT. A huge exponent or a power tower: reduce it modulo $phi(m)$,
  keeping the $+ phi(m)$ when the true exponent is large. Counting
  modulo $2^k$ or 4: (valuation, unit) pairs, as in Modulo $p^k$.
- "gcd", "coprime", "lowest terms" inside a sum: Möbius or
  $phi$ substitution, then floor blocks.
- $a^n - 1$ divisible by a power of `p`, or the exact power of `p`
  in a product: LTE, Legendre, Kummer.
- "Write `n` as a sum of primes or squares": Goldbach, two, three
  and four squares. "Amounts payable with coins": Frobenius.
- $a^x equiv b$: `numtheory/discrete-log`; $x^2 equiv a$:
  `numtheory/mod-sqrt`; $x^k equiv a$ modulo `p`: take logs to a
  primitive root (`numtheory/primitive-root`). Counting or summing
  primes up to $10^11$: `numtheory/prime-count`.
- A process that keeps subtracting the smaller of two quantities,
  or shifts a group of values by a fixed amount per round, is
  subtractive Euclid: replace each run of equal steps by one
  division, $O(log)$ phases.
- $f_(i + 1) = a_i f_i + f_(i - 1)$, a best fraction, a network
  built by adding unit resistors one at a time, each in series or
  in parallel with all of it (resistance $[a_0; a_1, dots]$ needs
  $sum a_i$ of them): continued fractions.
- Sums of floors or of `mod` over an arithmetic progression:
  `numtheory/floor-sum`; with squares or an extra factor `i`, the
  degree-2 floor sums above.
]
