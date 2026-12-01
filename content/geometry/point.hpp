/**
 * Title: Point and vector
 * Description: `P<T>` stores a 2D point or vector and compares
 *   by `x`, then `y`. `o.cross(a, b)` is positive for a left turn
 *   from `o` through `a` to `b`. `angle_less` orders directions
 *   counter-clockwise from the positive x-axis.
 * Precondition: For `P<ll>`, coordinates up to $10^9$ in absolute
 *   value keep cross products and squared distances in `ll`.
 *   Use floating `T` for `unit` and `rotate`. `unit` and
 *   `angle_less` need nonzero vectors. Equal directions tie.
 * Time: $O(1)$.
 * Usage:
 *   P<ll> o{}, a{3, 1}, b(x, y);
 *   ll c = a.cross(b), turn = o.cross(a, b), d2 = (a - b).dist2();
 *   sort(all(vecs), angle_less<ll>);
 * Tweak: To compare sums or products of cross products with
 *   coordinates near $10^9$, use `P<__int128>`.
 * Example:
 *   // Sort v around c by angle and then distance. v excludes c.
 *   sort(all(v), [&](P<ll> a, P<ll> b) {
 *     P<ll> u = a - c, w = b - c;
 *     if (angle_less(u, w)) return true;
 *     if (angle_less(w, u)) return false;
 *     return u.dist2() < w.dist2();
 *   });
 *   // Same direction: u.cross(w) == 0 && u.dot(w) > 0
 * Notes: Use the sign of the cross product to test which side of
 *   a directed line a point is on. With integer coordinates, use
 *   `dist2` to compare lengths exactly and `angle_less` to sort
 *   integer directions. With `double`, `atan2` can round distinct
 *   directions with coordinates in the tens of millions to the
 *   same angle. Two cross products can each fit in `ll` while
 *   their sum overflows. See Tweak for a wider type.
 *   `perp` rotates 90 degrees counter-clockwise. `angle` uses `atan2`
 *   and returns a value in $[-pi, pi]$. `half` treats the negative
 *   x-axis as angle $pi$ even if `atan2` returns $-pi$ for `-0.0`.
 * Source: kactl Point (CC0); half-plane angle order is folklore.
 * Status: stress-tested against brute force
 */
#pragma once

template<class T> int sgn(T x) { return (x > 0) - (x < 0); }
template<class T> struct P {
  T x = 0, y = 0;
  constexpr P() = default;
  constexpr P(T x_, T y_) : x(x_), y(y_) {}
  P operator+(P p) const { return {x + p.x, y + p.y}; }
  P operator-(P p) const { return {x - p.x, y - p.y}; }
  P operator*(T d) const { return {x * d, y * d}; }
  P operator/(T d) const { return {x / d, y / d}; }
  constexpr bool operator==(P p) const {
    return x == p.x && y == p.y;
  }
  constexpr bool operator!=(P p) const { return !(*this == p); }
  constexpr bool operator<(P p) const {
    return x < p.x || (x == p.x && y < p.y);
  }
  constexpr bool operator>(P p) const { return p < *this; }
  constexpr bool operator<=(P p) const {
    return *this < p || *this == p;
  }
  constexpr bool operator>=(P p) const { return p <= *this; }
  T dot(P p) const { return x * p.x + y * p.y; }
  T cross(P p) const { return x * p.y - y * p.x; }
  T cross(P a, P b) const {
    return (a - *this).cross(b - *this);
  }
  T dist2() const { return x * x + y * y; }
  auto dist() const { return sqrt(dist2()); }
  auto angle() const { return atan2(y, x); }
  P unit() const { return *this / dist(); }
  P perp() const { return {-y, x}; }
  P rotate(T a) const {
    return {x * cos(a) - y * sin(a), x * sin(a) + y * cos(a)};
  }
  bool half() const { return y < 0 || (y == 0 && x < 0); }
};
template<class T> bool angle_less(P<T> a, P<T> b) {
  if (a.half() != b.half()) return b.half();
  return a.cross(b) > 0;
}
