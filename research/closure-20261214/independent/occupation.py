"""Finite parity replay for OCCUPATION.md. Uses exact arithmetic."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product


def parity(r):
    assert r.denominator % 2 == 1
    return r.numerator % 2


def step(state, e):
    a, b = state
    assert a > 0 and parity(a) == 1
    f = (e + parity(b)) % 2
    ap = a*F(3)**(f-e)
    bp = (3**f*b+f-ap*e)/2
    assert parity(bp) in (0, 1)
    return (ap, bp), f


@lru_cache(None)
def roots(w):
    out = []
    q = c = 0
    for j, e in enumerate(w):
        q += e
        c = 3**e*c + e*2**j
        out.append((q, F(c, 2**(j+1)-3**q)))
    return tuple(out)


@lru_cache(None)
def anchored(w):
    """Largest possible anchored return count, counting the initial time."""
    largest = 1
    witness = (F(5), F(0))
    rw = roots(w)
    for out in product(range(2), repeat=len(w)):
        pts = Counter((x, y) for (q, x), (r, y)
                      in zip(rw, roots(out)) if q == r)
        if 1+sum(pts.values()) <= largest:
            continue
        for (x, y), count in pts.items():
            if count+1 > largest:
                largest = count+1
                witness = F(5), y-5*x
            lines = Counter()
            for (xx, yy), weight in pts.items():
                if x == xx:
                    continue
                a = (yy-y)/(xx-x)
                if a <= 0 or (a.numerator*a.denominator) % 2 == 0:
                    continue
                b = y-a*x
                if (a, b) != (1, 0):
                    lines[a, b] += weight
            if lines:
                state, wgt = lines.most_common(1)[0]
                if count+wgt+1 > largest:
                    largest = count+wgt+1
                    witness = state
    # Check attaining state by ordinary label recurrences.
    st = witness
    visits = 1
    for e in w:
        st, _ = step(st, e)
        visits += st == witness
    assert visits == largest and witness != (1, 0)
    return largest, witness


def replay(n=8):
    words = list(product(range(2), repeat=n))
    hist = Counter()
    for w in words:
        visits, first = max((anchored(w[i:])[0], i) for i in range(n+1))
        hist[visits] += 1
        # Realize the best suffix by taking even output bits before it.
        state = goal = anchored(w[first:])[1]
        for e in reversed(w[:first]):
            a, b = state
            state = 3**e*a, 2*b+a*e
        val = Counter([state])
        for e in w:
            state, _ = step(state, e)
            val[state] += 1
        del val[1, 0]
        assert val[goal] == visits == max(val.values())
    print("M", n, sorted(hist.items()))

    # Check the specified-label geometric bound for both biases.
    for p in (F(2, 3), F(1, 3), F(7, 10), F(9, 10)):
        m = max(p, 1-p)
        rate = 1-(1-m)*(2*m-1)
        for aa, bb in [(3, -7), (5, -5), (5, 4), (1, 1),
                       (1, 2), (3, 0), (F(7, 9), F(-1, 9))]:
            dist = Counter()
            for w in words:
                state = goal = (F(aa), F(bb))
                visits = 1
                for e in w:
                    state, _ = step(state, e)
                    visits += state == goal
                dist[visits] += p**sum(w)*(1-p)**(n-sum(w))
            assert sum(dist.values()) == 1
            for r in range(1, n+2):
                assert sum(pr for v, pr in dist.items() if v >= r) <= rate**(r-1)
    print("specified-label return bounds checked")


if __name__ == '__main__':
    replay()
