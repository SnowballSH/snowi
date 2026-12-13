/**
 * Title: Gaussian elimination mod p
 * Description: Systems `a * x = b`, determinant, inverse and rank
 *   modulo a prime. `gauss(a, m)` reduces `a` to reduced row echelon
 *   form in place, with pivots only in the first `m` columns; later
 *   columns (`b`, `I`) ride along.
 * Precondition: `MOD` prime, entries in $[0, "MOD")$. Any `n x m`.
 *   `solve_linear` has `sz(x)` unknowns.
 * Time: $O(n m min(n, m))$. For $n = m = 500$ `solve_linear` takes
 *   about 0.2 s and `mat_inv` 0.6 s.
 * Interface:
 *   `pair<vi, ll> gauss(vector<vector<ll>>& a, int m)` reduces `a`,
 *     whose rows have at least `m` entries, in place and returns
 *     `{piv, d}`. `piv` lists the pivot columns in increasing order and
 *     `r = sz(piv)` is the rank of the first `m` columns. Afterwards
 *     row `i < r` has a 1 in column `piv[i]`, which is 0 in every
 *     other row, and rows `r..n-1` are 0 in the first `m` columns.
 *     `d` is 0 if `r < n`; for a square `a` with `m = n` it is
 *     $det a$ in `[0, MOD)`.
 *   `ll det(vector<vector<ll>> a)` returns $det a$ in `[0, MOD)` for
 *     a square `a` (1 for the empty matrix). `a` is copied.
 *   `int solve_linear(vector<vector<ll>> a, const vector<ll>& b,
 *     vector<ll>& x)` solves the `n = sz(a)` equations `a * x = b` in
 *     `m = sz(x)` unknowns, so size `x` first; row `i` of `a` holds
 *     the `m` coefficients of equation `i`. No solution: returns -1
 *     and leaves `x` as it was. Otherwise returns the rank `r` and
 *     writes one solution into `x`, with every free (non-pivot)
 *     unknown set to 0; it is the only solution iff `r == m`. `a`
 *     and `b` are not changed.
 *   `vector<vector<ll>> mat_inv(vector<vector<ll>> a)` returns the
 *     inverse of a square `a`, or an empty vector if `a` is singular.
 * Usage:
 *   vector<ll> x(m); // m unknowns
 *   int r = solve_linear(a, b, x); // -1 if none, else rank
 *   ll d = det(a);
 *   auto inv = mat_inv(a); // {} if singular
 *   // Last: gauss works in place, a becomes its RREF.
 *   vi piv = gauss(a, m).first; // rank sz(piv)
 * Tweak: Over $FF_2$ with many columns use rows of
 *   `bitset<2048>`: drop the scaling and eliminate with
 *   `a[i] ^= a[r]`, so a row update costs $m\/64$ word operations.
 * Example:
 *   // x + 2y + z = 4, 2x + 4y + 3z = 9, 3x + 6y + 4z = 13
 *   vector<vector<ll>> a = {{1, 2, 1}, {2, 4, 3}, {3, 6, 4}};
 *   vector<ll> x(3);
 *   int r = solve_linear(a, {4, 9, 13}, x); // 2, x = {3, 0, 1}
 *   int no = solve_linear(a, {4, 9, 14}, x); // -1
 *   ll d = det(a), e = det({{0, 1}, {1, 0}}); // 0, MOD - 1
 *   // Kernel basis of an n x m matrix: one vector per free
 *   // column f, with x_f = 1 and x_c = -a[i][f] for pivot c.
 *   int m = 3;
 *   vector<vector<ll>> ker;
 *   vi piv = gauss(a, m).first, is_piv(m); // piv = {0, 2}
 *   for (int c : piv) is_piv[c] = 1;
 *   rep(f, 0, m) if (!is_piv[f]) {
 *     vector<ll> v(m);
 *     v[f] = 1;
 *     rep(i, 0, sz(piv)) v[piv[i]] = (MOD - a[i][f]) % MOD;
 *     ker.push_back(v);
 *   } // ker = {{MOD - 2, 1, 0}}
 * Notes: When consistent, $A x = b$ has $"MOD"^(m - r)$ solutions:
 *   the one returned plus any kernel vector. Rank and solvability
 *   depend on the field: a matrix can be singular mod $p$ but not
 *   over the rationals. Cues: "count assignments satisfying linear
 *   conditions mod p" ($p^(m - r)$), "determinant / number of
 *   spanning trees mod p" (matrix-tree), random-weight rank tests
 *   (Schwartz-Zippel). With a composite modulus, pivots may have no
 *   inverse: for a determinant, clear each column with Euclid-style
 *   row subtractions in $O(n^3 log "MOD")$.
 * Source: Standard Gauss-Jordan; kactl MatrixInverse-mod (CC0).
 * Status: stress-tested against permutation determinants and minor
 *   ranks
 */
#pragma once
#include "../numtheory/modpow.hpp"

pair<vi, ll> gauss(vector<vector<ll>>& a, int m) {
  int n = sz(a), r = 0;
  vi piv;
  ll det = 1;
  for (int c = 0; c < m && r < n; c++) {
    int p = r;
    while (p < n && !a[p][c]) p++;
    if (p == n) continue;
    if (p != r) swap(a[p], a[r]), det = MOD - det;
    det = det * a[r][c] % MOD;
    ll inv = modinv(a[r][c]);
    for (ll& v : a[r]) v = v * inv % MOD;
    rep(i, 0, n)
      if (i != r && a[i][c]) {
        ll f = MOD - a[i][c];
        rep(j, c, sz(a[i]))
          a[i][j] = (a[i][j] + f * a[r][j]) % MOD;
      }
    piv.push_back(c), r++;
  }
  return {piv, r == n ? det : 0};
}

ll det(vector<vector<ll>> a) { return gauss(a, sz(a)).second; }

int solve_linear(vector<vector<ll>> a, const vector<ll>& b,
                 vector<ll>& x) {
  int n = sz(a), m = sz(x);
  rep(i, 0, n) a[i].push_back(b[i]);
  vi piv = gauss(a, m).first;
  int r = sz(piv);
  rep(i, r, n)
    if (a[i][m]) return -1;
  x.assign(m, 0);
  rep(i, 0, r) x[piv[i]] = a[i][m];
  return r;
}

vector<vector<ll>> mat_inv(vector<vector<ll>> a) {
  int n = sz(a);
  rep(i, 0, n) a[i].resize(2 * n), a[i][n + i] = 1;
  if (sz(gauss(a, n).first) < n) return {};
  for (auto& row : a) row.erase(row.begin(), row.begin() + n);
  return a;
}
