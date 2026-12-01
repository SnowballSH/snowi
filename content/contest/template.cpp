/**
 * Title: Contest template
 * Description: Fast I/O with `cin` and `cout`. A failed read
 *   throws. Put snippet definitions above `main()` and call them
 *   inside it.
 * Usage:
 *   int n; cin >> n; vi a(n); for (int& x : a) cin >> x;
 * Notes: Remove `cin.exceptions` when reading until EOF with
 *   `while (cin >> x)` or `getline`.
 *   With sync disabled, use `cin` and `cout` for all I/O.
 * Source: kactl (CC0).
 * Status: compiled and run by tests/contest/template.test.cpp
 */
#include <bits/stdc++.h>
using namespace std;

#define rep(i, a, b) for (int i = a; i < (b); ++i)
#define all(x) begin(x), end(x)
#define sz(x) (int)(x).size()
typedef long long ll;
typedef pair<int, int> pii;
typedef vector<int> vi;

int main() {
  ios::sync_with_stdio(false);
  cin.tie(nullptr);
  cin.exceptions(cin.failbit);
}
