/**
 * Title: Modular integer
 * Description: An integer modulo `MOD` with `+ - * /`, unary minus,
 *   `^` for powers, `inv()`, `==`, `!=` and stream output. The
 *   arithmetic is `constexpr`, so small tables can be built at
 *   compile time.
 * Precondition: $2 <= "MOD" < 2^31$, so products fit in `ll`. `/`,
 *   `inv()` and negative powers need a prime `MOD` and a nonzero
 *   value to invert.
 * Time: $O(1)$; `/` and `inv` take $O(log "MOD")$, `^` takes
 *   $O(log |e|)$.
 * Interface:
 *   `Mint a = v`, `Mint(v)` take any `ll`, negative too, and store
 *     $v mod "MOD"$; `Mint()` is 0. The conversion is implicit, so
 *     `a + 1`, `2 * a` and `a == 5` work.
 *   `a.x` is the residue as an `ll`, always in `[0, MOD)`.
 *   `a + b`, `a - b`, `a * b`, `-a`, `a += b`, `a -= b`, `a *= b`
 *     compute modulo `MOD`.
 *   `a / b`, `a /= b` multiply by `b.inv()`.
 *   `a.inv()` returns $a^("MOD" - 2)$: the inverse when `MOD` is prime
 *     and $a != 0$. `Mint(0).inv()` is 0, with no error.
 *   `a ^ e` returns $a^e$ for any `ll` `e`. `a ^ 0` is 1, also for
 *     $a = 0$. For $e < 0$ it is `a.inv()` to the power $-e$.
 *   `a == b`, `a != b` compare the residues. There is no `<`: compare
 *     `a.x` with `b.x`.
 *   `cout << a` prints `a.x`. There is no `>>`: read an `ll` and
 *     convert it.
 *   `MOD` is the `const ll` of Modular arithmetic (998244353).
 * Usage:
 *   Mint a = 5, b = (a ^ 3) / 2 - 1; // 123 / 2
 *   cout << b * b.inv() << ' ' << b.x << '\n'; // 1 499122238
 * Tweak: Runtime modulus: declare `ll md = 1;` (nonzero, so a stray
 *   global `Mint` cannot divide by zero), use it instead of `MOD` and
 *   drop `constexpr`. Set `md` before making any `Mint`: a value made
 *   earlier, such as a global, stays reduced modulo the old `md`. For
 *   a composite `md`, let `inv()` return `inv_mod(x, md)` from
 *   Extended Euclid; it needs $gcd(x, "md") = 1$.
 * Example:
 *   Mint(-1).x; // 998244352
 *   (Mint(2) ^ -1) == Mint(1) / 2; // true: both 499122177
 *   constexpr auto fact = [] {
 *     array<Mint, 21> f{1};
 *     rep(i, 1, 21) f[i] = f[i - 1] * i;
 *     return f;
 *   }(); // fact[20] = 20! mod MOD = 401576539, at compile time
 *   Mint s = 0;
 *   for (int k : {1, 2, 3}) s += Mint(k).inv(); // 1 + 1/2 + 1/3
 *   assert(s * 6 == 11);
 * Notes: `^` binds more weakly than `+`, `*` and even `==`: always
 *   write `(a ^ e)` in parentheses. Read input into an `ll` and
 *   convert. Build large tables at run time: computing
 *   $2 dot 10^5$ modular factorials at compile time takes g++ 15 s
 *   and 1.2 GB.
 * Source: kactl ModularArithmetic (CC0), AtCoder Library modint
 *   (CC0).
 * Status: stress-tested against `ll` arithmetic, constexpr checked
 */
#pragma once
#include "modpow.hpp"

struct Mint {
  using M = Mint;
  ll x;
  constexpr Mint(ll v = 0) : x((v %= MOD) < 0 ? v + MOD : v) {}
  constexpr M& operator+=(M o) {
    if ((x += o.x) >= MOD) x -= MOD;
    return *this;
  }
  constexpr M& operator-=(M o) {
    if ((x -= o.x) < 0) x += MOD;
    return *this;
  }
  constexpr M& operator*=(M o) { return *this = x * o.x; }
  constexpr M& operator/=(M o) { return *this *= o.inv(); }
  friend constexpr M operator+(M a, M b) { return a += b; }
  friend constexpr M operator-(M a, M b) { return a -= b; }
  friend constexpr M operator*(M a, M b) { return a *= b; }
  friend constexpr M operator/(M a, M b) { return a /= b; }
  constexpr M operator-() const { return M() - *this; }
  constexpr M operator^(ll e) const {
    if (e < 0) {
      M b = inv();
      return b * (b ^ -(e + 1)); // -e can overflow
    }
    M r = 1, b = *this;
    for (; e; e >>= 1, b *= b)
      if (e & 1) r *= b;
    return r;
  }
  constexpr M inv() const { return *this ^ (MOD - 2); }
  friend constexpr bool operator==(M a, M b) {
    return a.x == b.x;
  }
  friend constexpr bool operator!=(M a, M b) {
    return !(a == b);
  }
};
ostream& operator<<(ostream& o, Mint a) { return o << a.x; }
