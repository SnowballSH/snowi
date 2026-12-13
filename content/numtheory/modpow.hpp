/**
 * Title: Modular arithmetic
 * Description: $b^e$ and $a^(-1)$ modulo the prime `MOD`. Other
 *   snippets include this file for `MOD` and `modpow`.
 * Precondition: $b, e >= 0$. `modinv`: prime `MOD`, $a != 0$.
 * Time: $O(log e)$.
 * Interface:
 *   `ll modpow(ll b, ll e)` returns $b^e mod "MOD"$ in `[0, MOD)` for
 *     $b >= 0$ and $e >= 0$. `modpow(b, 0)` is 1, also for $b = 0$. A
 *     negative `b` gives a wrong, possibly negative, result: pass
 *     `(b % MOD + MOD) % MOD` instead.
 *   `ll modinv(ll a)` returns `modpow(a, MOD - 2)`. When `MOD` is prime
 *     and does not divide `a`, that is the `x` in `[1, MOD)` with
 *     $a x equiv 1$. For a multiple of `MOD` it returns 0 and reports
 *     nothing.
 *   `MOD` is a global `const ll`, 998244353 unless you change it. Any
 *     modulus up to $3 dot 10^9$ keeps the products inside `ll`.
 * Usage:
 *   ll x = modpow(3, 1'000'000'000'000LL), y = modinv(x);
 * Tweak: For `MOD` above $3 dot 10^9$ multiply in `__int128`.
 * Example:
 *   modpow(2, 10); // 1024
 *   modpow(0, 0); // 1
 *   modinv(2); // 499122177 = (MOD + 1) / 2
 *   modinv(0); // 0: there is no inverse
 *   ll q = 6 * modinv(4) % MOD; // 6/4 = 3/2 = 499122178
 * Status: stress-tested against repeated multiplication
 */
#pragma once

const ll MOD = 998244353;
ll modpow(ll b, ll e) {
  ll r = 1;
  for (b %= MOD; e; e >>= 1, b = b * b % MOD)
    if (e & 1) r = r * b % MOD;
  return r;
}
ll modinv(ll a) { return modpow(a, MOD - 2); }
