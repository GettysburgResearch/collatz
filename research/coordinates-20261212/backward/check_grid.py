"""Finite checks for BINARY_GRID. Uses no analytic hypotheses."""

from fractions import Fraction
from itertools import combinations


def physical(m: int, q: int, n: int) -> tuple[tuple[int, ...], int, Fraction]:
    """Execute n odd steps on the numerator, accumulating the correction c."""
    assert m > 0 and m % 2 == q % 2 == 1
    gaps = []
    c = Fraction(1)
    for _ in range(n):
        c *= Fraction(3*m, 3*m+q)
        z = 3*m+q
        g = (z & -z).bit_length()-1
        gaps.append(g)
        m = z >> g
    return tuple(gaps), m, c


def congruence(w: tuple[int, ...], q: int) -> tuple[int, Fraction, int, int]:
    """Return r, qV, terminal numerator and P from the word alone."""
    t, k = 0, 0
    for g in w:
        k = 3*k + (1 << t)
        t += g
    d = 3**len(w)
    p = 2 << t
    r = ((1 << t) - q*k*pow(d, -1, p)) % p
    h, rem = divmod(d*r+q*k, 1 << t)
    assert rem == 0 and r % 2 == h % 2 == 1
    return r, Fraction(q*k, d), h, p


def verify(n: int, q: int) -> int:
    cap = 1 << (4*n)
    least: dict[int, Fraction] = {}
    first_period = Fraction(0)
    full = Fraction(0)
    count = 0
    for t in range(n, 6*n+1):
        for cuts in combinations(range(1, t), n-1):
            dates = (0, *cuts, t)
            w = tuple(v-u for u, v in zip(dates, dates[1:]))
            r, qv, h, p = congruence(w, q)
            count += 1
            for j in (0, 1):
                m = r+j*p
                gaps, terminal, c = physical(m, q, n)
                assert gaps == w and terminal == h + 2*j*3**n
                assert c/m == 1/(m+qv)
            if r <= cap:
                assert r not in least
                least[r] = 1/(r+qv)
                full += least[r]
                if h <= 2*3**n:
                    first_period += least[r]

    other_full = Fraction(0)
    other_period = Fraction(0)
    for m in range(1, cap+1, 2):
        gaps, h, c = physical(m, q, n)
        t = sum(gaps)
        if t > 6*n:
            assert m not in least
            continue
        if h <= 2*3**n:
            other_period += c/m
        if m < 2 << t:
            assert least[m] == c/m
            other_full += c/m
        else:
            assert m not in least
    assert other_full == full and other_period == first_period
    return count


def main() -> None:
    cases, count = 0, 0
    for n in (1, 2, 3, 4):
        for q in (1, 5, 7, 11, 25):
            count += verify(n, q)
            cases += 1
    print(f"{cases} cases, {count} words, two inputs per word. All passed.")


if __name__ == "__main__":
    main()
