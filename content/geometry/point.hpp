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
 * Interface:
 *   `P<T> p(x, y)` is a point or a vector with public `p.x`, `p.y`;
 *     `P<T>{}` is `(0, 0)`. `T` is `ll`, `double` or `long double`.
 *   `p + q`, `p - q`, `p * k`, `p / k` work per coordinate; the number
 *     `k` (type `T`) goes on the right. `/` truncates for integer `T`.
 *   `p == q`, `p < q` compare `x` first, then `y`, so points work in
 *     `sort`, `set` and `map`.
 *   `p.dot(q)` returns $p_x q_x + p_y q_y = |p| |q| cos theta$: positive
 *     iff the vectors are less than 90 degrees apart.
 *   `p.cross(q)` returns $p_x q_y - p_y q_x = |p| |q| sin theta$:
 *     positive iff `q` points to the left of `p` (counter-clockwise of
 *     it by less than a half turn), 0 iff they are parallel.
 *   `o.cross(a, b)` returns `(a - o).cross(b - o)`, twice the signed area
 *     of triangle `o a b`: positive iff the path `o -> a -> b` turns
 *     left (counter-clockwise), negative iff it turns right, 0 iff the
 *     three points are collinear.
 *   `p.dist2()` returns $x^2 + y^2$ as a `T`, and `p.dist()` its square
 *     root as a floating value. Points `a`, `b` are `(a - b).dist()`
 *     apart.
 *   `p.perp()` returns `(-y, x)`: `p` turned 90 degrees
 *     counter-clockwise.
 *   `p.unit()` returns `p` scaled to length 1. `p.rotate(a)` returns `p`
 *     turned counter-clockwise by `a` radians about the origin.
 *     Both need floating `T`.
 *   `p.angle()` returns `atan2(y, x)`, in radians in $(-pi, pi]$.
 *   `p.half()` is false for directions with angle in $[0, pi)$ and true
 *     for $[pi, 2 pi)$.
 *   `angle_less(a, b)` is true iff the angle of `a`, measured
 *     counter-clockwise from the positive x-axis in $[0, 2 pi)$, is
 *     strictly smaller than that of `b`. Vectors of the same direction
 *     compare equal, whatever their lengths. Exact for integer `T`.
 *   `sgn(x)` returns -1, 0 or 1, the sign of `x`.
 * Usage:
 *   P<ll> o{}, a{3, 1}, b{1, 2};
 *   ll turn = o.cross(a, b), d2 = (a - b).dist2(); // 5 (left), 5
 *   sort(all(vecs), angle_less<ll>); // by angle in [0, 2 pi)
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
 *   `perp` rotates 90 degrees counter-clockwise. `angle` returns
 *   $-pi$ only for a negative `x` with `y = -0.0`; `half` treats
 *   the negative x-axis as angle $pi$ in that case too.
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
