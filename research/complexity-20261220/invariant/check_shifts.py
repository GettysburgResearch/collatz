"""Exact grade ties for binary and ternary displacements."""
import argparse
from fractions import Fraction
from math import asin, pi, sqrt

from check_transition import landing, shortcut


def paths(m, d, n):
    """Return numerator, denominator, count and unscaled intercept."""
    state = []
    a, h = m, 3**d
    q = intercept = 0
    for k in range(n+1):
        assert ((a << k)*3**d == (3**q*m + 3**d*intercept)*h)
        state.append((a, h, q, intercept))
        if a & 1:
            q += 1
            intercept = 3*intercept + (1 << k)
            if h > 1:
                h //= 3
                a = (a+h)//2
            else:
                a = shortcut(a)
        else:
            a //= 2
    return state


def finite_label(m, d, n):
    y = landing(m, d)
    for _ in range(n):
        if y == 1:
            break
        y = shortcut(y)
    return int(y != 1)


def pair(m, n, i, j):
    d = n//2
    mp = m + (1 << i)*3**(d-j)
    p = paths(m, d, n)
    q = paths(mp, d, n)
    seen = rational = integer = False
    for k, ((x, h, c, b), (y, hp, cp, bp)) in enumerate(zip(p, q)):
        if k <= i:
            assert c == cp and b == bp
        if c != cp:
            assert not seen
            continue
        assert h == hp
        if c >= j:
            assert (y-x) % h == 0
            if k > i:
                integer = True
        else:
            assert h//3**(j-c) == 3**(d-j)
            if k > i:
                rational = True
                assert (y-x) % h != 0
        if k >= i:
            assert (bp-b) % (1 << i) == 0
        if seen:
            assert x == y
        seen |= x == y
    w, wp = int(p[-1][2] >= d), int(q[-1][2] >= d)
    f, fp = finite_label(m, d, n), finite_label(mp, d, n)
    if seen:
        assert w == wp
    if seen and not w:
        assert landing(m, d) == landing(mp, d) and f == fp
    rates = (w != wp, f != fp, w*f != wp*fp, (1-w)*f != (1-wp)*fp)
    assert int(rates[2]) + int(rates[3]) - int(rates[1]) == 2*(w != wp)*f*fp
    return (rational, integer, seen, *rates)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--depth", type=int, default=5)
    args = parser.parse_args()
    print(" d  i  j   frac-tie  int-tie  merger    W     miss  W*miss   late")
    for d in range(2, args.depth+1):
        n = 2*d
        starts = range(1 << n, 2 << n)
        for i, j in sorted({(max(1, n//5), 3*n//10),
                            (3*n//5, 2*n//5), (2*(d//2), d//2),
                            (max(1, n//8), 0), (n//2, d)}):
            rows = [pair(m, n, i, j) for m in starts]
            scores = [float(Fraction(sum(col), len(rows))) for col in zip(*rows)]
            print(f"{d:2} {i:2} {j:2}      " + "   ".join(f"{s:.3f}" for s in scores))
    contrast = 2/pi*(asin(1/sqrt(5))-asin(1/sqrt(10)))
    print(f"Proposed limiting contrast multiplier: {contrast:.9f}")


if __name__ == "__main__":
    main()
