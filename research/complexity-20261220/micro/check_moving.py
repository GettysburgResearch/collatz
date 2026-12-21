"""Bounded checks for MOVING.md and ROWS.md, standard library only."""

from fractions import Fraction
from math import comb, exp, fsum, isclose, pi, sqrt


def advance(v, t):
    q = 0
    for _ in range(t):
        if v & 1:
            v = (3*v+1)//2
            q += 1
        else:
            v //= 2
    return v, q


def prefix_charts():
    checked = 0
    for m in range(3, 8):
        b = m-1
        full = 1 << m
        mask = (1 << b)-1
        for r in range(full):
            # Signed addition, XOR masks and replacement low words.
            new_words = [r+d for d in range(-mask, mask+1) if d]
            new_words += [r ^ d for d in range(1, mask+1)]
            new_words += [(r & ~mask) + w for w in range(mask+1)]
            for new in new_words:
                carry, rem = divmod(new, full)
                c, q = advance(rem, m)
                slope = 3**q
                translated = c + carry*slope
                for high in (11, 16):
                    x = full*high+r
                    y = full*high+new
                    actual, count = advance(y, m)
                    assert count == q and actual == slope*high + translated
                    assert full*actual - slope*x == full*translated - slope*r
                checked += 1
        gaps = [advance(r, b)[1] for r in range(1 << b)]
        assert sum(abs(i-j) for i in gaps for j in gaps) == b*comb(2*b, b)
    print(f"{checked} affine charts with carries, masks and redraws passed")


def residual_means():
    for h in range(1, 11):
        period = 1 << h
        for exponent in (0, 1, 3):
            for offset in (0, 7, 10**5):
                residual_sum = 0
                for w in range(period):
                    x = w*3**exponent + offset
                    y, q = advance(x, h)
                    residual = period*y - 3**q*x
                    assert residual >= 0
                    residual_sum += residual
                assert Fraction(residual_sum, period**2) == Fraction(h, 4)
    print("one-block mean affine correction passed")


def normal(x, t):
    return exp(-x*x/(2*t)) / sqrt(2*pi*t)


def convolution():
    # Numerically compose the initial derivative density with the
    # two-particle killed kernel over the ordered half-plane.
    for tau in (0.125, 0.5, 0.875):
        n = 180
        delta = 16/n
        xs = [-8 + (i+0.5)*delta for i in range(n)]
        initial = [normal(x, tau) for x in xs]
        for u, v in ((-2.0, -1.0), (-1.0, 0.25), (0.5, 1.5)):
            g = [normal(x-u, 1-tau) for x in xs]
            h = [normal(x-v, 1-tau) for x in xs]
            total = fsum(initial[i]*initial[j]*(xs[j]-xs[i])/tau
                         * (g[i]*h[j]-g[j]*h[i])
                         for i in range(n) for j in range(i+1, n))
            target = (v-u)*normal(u, 1)*normal(v, 1)
            assert isclose(total*delta**2, target, rel_tol=1e-9)
    print("nine Gaussian convolution checks passed")


if __name__ == "__main__":
    prefix_charts()
    residual_means()
    convolution()
