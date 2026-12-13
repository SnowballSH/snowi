/**
 * Title: Gaussian elimination (real)
 * Description: Gaussian elimination with partial pivoting for
 *   real matrices. `solve_real` classifies the system and returns
 *   a status code. It writes one solution to `x` if one exists.
 * Precondition: `a` is `n x m` and `b` has length `n`; `solve_real`
 *   has `sz(x)` unknowns. `det_real` needs a square matrix. A pivot
 *   of size at most `eps` (last argument) counts as zero.
 * Time: $O(n m min(n, m))$; $n = m = 500$ takes about 0.07 s.
 * Interface:
 *   `pair<vi, double> gauss_real(vector<vector<double>>& a, int m,
 *     double eps = 1e-9)` reduces `a`, whose rows have at least `m`
 *     entries, to reduced row echelon form in place, with pivots
 *     only in the first `m` columns; later columns are carried
 *     along. Returns `{piv, d}`: `piv` lists the pivot columns in
 *     increasing order, `sz(piv)` is the rank, and row `i` has its
 *     leading 1 in column `piv[i]`. A column gets no pivot when all
 *     its candidates are at most `eps` in absolute value; such entries
 *     stay in `a` as tiny nonzero values. `d` is 0 if the rank is
 *     below `n`; for a square `a` with `m = n` it is $det a$.
 *   `double det_real(vector<vector<double>> a, double eps = 1e-9)`
 *     returns $det a$ for a square `a`: exactly 0 when some pivot is
 *     at most `eps`, and 1 for the empty matrix. `a` is copied.
 *   `int solve_real(vector<vector<double>> a,
 *     const vector<double>& b, vector<double>& x, double eps = 1e-9)`
 *     solves the `n = sz(a)` equations `a * x = b` in `m = sz(x)`
 *     unknowns, so size `x` first. Returns 0 if there is no solution
 *     (`x` is left as it was), 1 if there is exactly one, and 2 if
 *     there are infinitely many. For 1 and 2 it writes a solution
 *     into `x`, with every free (non-pivot) unknown set to 0. `a` and
 *     `b` are not changed.
 * Usage:
 *   vector<double> x(m);
 *   int k = solve_real(a, b, x); // 0 none, 1 unique, 2 many
 *   double d = det_real(a);
 *   // Last: gauss_real works in place, a becomes its RREF.
 *   vi piv = gauss_real(a, m).first; // rank sz(piv)
 * Tweak: For badly scaled equations, divide each nonzero row
 *   and its right-hand side by the largest absolute coefficient
 *   in that row.
 * Example:
 *   vector<double> x(2);
 *   int k = solve_real({{2, 1}, {1, 3}}, {4, 7}, x);
 *   // k = 1, x = {1, 2}
 *   k = solve_real({{1, 1}, {2, 2}}, {1, 2}, x); // 2, x = {1, 0}
 *   k = solve_real({{1, 1}, {2, 2}}, {1, 3}, x); // 0
 *   double d = det_real({{1, 2}, {3, 4}}); // -2
 *   // Random walk on 0..3, reflecting at 0: expected steps to
 *   // reach 3. E_3 = 0, else E_v = 1 + average of E_w over the
 *   // neighbours w. The system has cycles, so no plain DP.
 *   int n = 4;
 *   vector<vector<double>> a(n, vector<double>(n));
 *   vector<double> b(n, 1), e(n);
 *   rep(v, 0, n) {
 *     a[v][v] = 1;
 *     if (v == n - 1) { b[v] = 0; continue; }
 *     vi nb = v ? vi{v - 1, v + 1} : vi{1};
 *     for (int w : nb) a[v][w] -= 1.0 / sz(nb);
 *   }
 *   solve_real(a, b, e); // e = {9, 8, 5, 0}
 * Notes: The answer type decides the method: a probability or
 *   expectation as a real number needs this, "mod p" answers need
 *   the mod p version (exact). `eps` near $10^(-9)$ suits entries
 *   around 1 and $n <= 500$; entries near $10^6$ need a larger one
 *   or rescaling. Partial pivoting keeps errors small for
 *   well-conditioned systems, but a nearly singular system can
 *   still flip between "unique" and "many": if the model says the
 *   solution is unique, trust that. Cues: Markov chains with cycles
 *   (expected time, hitting probabilities), electrical networks
 *   (potentials from Kirchhoff's laws), fitting a polynomial through
 *   points.
 * Source: Standard; kactl SolveLinear (CC0).
 * Status: stress-tested against exact rational elimination
 */
#pragma once

pair<vi, double> gauss_real(vector<vector<double>>& a, int m,
                            double eps = 1e-9) {
  int n = sz(a), r = 0;
  vi piv;
  double det = 1;
  for (int c = 0; c < m && r < n; c++) {
    int p = r;
    rep(i, r + 1, n)
      if (abs(a[i][c]) > abs(a[p][c])) p = i;
    if (abs(a[p][c]) <= eps) continue;
    if (p != r) swap(a[p], a[r]), det = -det;
    det *= a[r][c];
    double inv = 1 / a[r][c];
    rep(j, c, sz(a[r])) a[r][j] *= inv;
    rep(i, 0, n)
      if (i != r && a[i][c] != 0) {
        double f = a[i][c];
        rep(j, c, sz(a[i])) a[i][j] -= f * a[r][j];
      }
    piv.push_back(c), r++;
  }
  return {piv, r == n ? det : 0};
}

double det_real(vector<vector<double>> a, double eps = 1e-9) {
  return gauss_real(a, sz(a), eps).second;
}

int solve_real(vector<vector<double>> a,
               const vector<double>& b, vector<double>& x,
               double eps = 1e-9) {
  int n = sz(a), m = sz(x);
  rep(i, 0, n) a[i].push_back(b[i]);
  vi piv = gauss_real(a, m, eps).first;
  int r = sz(piv);
  rep(i, r, n)
    if (abs(a[i][m]) > eps) return 0;
  x.assign(m, 0);
  rep(i, 0, r) x[piv[i]] = a[i][m];
  return r < m ? 2 : 1;
}
