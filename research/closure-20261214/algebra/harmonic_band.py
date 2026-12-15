"""Exact checks for HARMONIC_BAND.md. Run python -B harmonic_band.py."""
from fractions import Fraction as F

from ranks import strict, admissible


def check_start(x):
    path, scores = [x], [0]
    while path[-1] != 4:
        y = path[-1]
        scores.append(scores[-1]+22-35*(y & 1))
        path.append((3*y+1)//2 if y & 1 else y//2)
        assert len(path) < 2000
    s = scores.index(max(scores))
    u = path[s]
    assert strict(x, s)
    assert admissible(u, len(path)-s-1)
    # First maximum is unique among strict/admissible splits.
    candidates = [i for i, d in enumerate(scores)
                  if (i == 0 or d > max(scores[:i])) and d == max(scores[i:])]
    assert candidates == [s]
    best = 0
    overlaps = 0
    for t in range(len(path)):
        if scores[t] > scores[best]:
            best = t
        j = t-best
        if s <= t:
            assert best == s
            if 4**j < path[best]:
                assert 4**(t-s) < u
                overlaps += 1
    return overlaps


def check_window():
    for rho in (F(1, 8), F(1, 13), F(7, 32)):
        def psi(z):
            return max(F(0), min(z+rho, 1)-max(z-rho, 0))/(2*rho)

        for i in range(-256, 257):
            v = F(i, 41)
            assert sum(psi(v-k) for k in range(-10, 11)) == 1


if __name__ == "__main__":
    check_window()
    overlaps = sum(check_start(x) for x in range(3, 10001))
    print("Full partition and log-window checks passed, overlap cases", overlaps)

