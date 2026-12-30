"""Small exact shared-binary-tape tests for Ties.md and Isolation.md."""

from collections import Counter


def step(chart, bit):
    a, b = chart
    x = 3**a*bit+b
    return (a+1, (3*x+1)//2) if x & 1 else (a, x//2)


def triple(rows, n):
    states = Counter({tuple(rows): 1})
    fractions = []
    for t in range(n):
        nxt = Counter()
        for state, weight in states.items():
            a, b, c = sorted(v[0] for v in state)
            before = (b-a)*(c-b)
            after = 0
            for bit in (0, 1):
                fresh = tuple(step(v, bit) for v in state)
                i, j, k = sorted(v[0] for v in fresh)
                after += (j-i)*(k-j)
                if len(set(fresh)) == 3:
                    nxt[fresh] += weight
            if before:
                assert after <= 2*before
            else:
                assert after <= 2*(1+c-a)
        states = nxt
        if t+1 in (4, 8, 12, 16):
            fractions.append(f"{sum(states.values())}/{2**(t+1)}")
    return fractions


def advance(x):
    return (3*x+1)//2 if x & 1 else x//2


def T(x, t):
    for _ in range(t):
        x = advance(x)
    return x


def isolate(first, companions, cap):
    # The first chart is least grade. Find one prefix by breadth first search.
    words = {(first, frozenset(companions)): 0}
    for t in range(cap+1):
        nxt = {}
        for (leader, others), prefix in words.items():
            if len(others) == 1:
                for m in (1, 7, 31):
                    n = (m << t)+prefix
                    a, b = first
                    x = T(3**a*n+b, t)
                    assert x == 3**leader[0]*m+leader[1]
                    z = {T(3**a*n+b, t) for a, b in companions}
                    h, c = next(iter(others))
                    assert z == {3**h*m+c}
                return (t, prefix, leader, next(iter(others)))
            for bit in (0, 1):
                lead = step(leader, bit)
                group = frozenset(step(x, bit) for x in others)
                if lead not in group:
                    nxt.setdefault((lead, group), prefix+(bit << t))
        words = nxt
    raise ValueError("No prefix found in finite test range")


def test_residuals():
    for a in range(3):
        for b in range(-3, 4):
            for h in range(a, 4):
                for c in range(-5, 6):
                    for t in range(9):
                        modulus = 2**t
                        r = -b*pow(3**a, -1, modulus) % modulus
                        beta = c-3**(h-a)*b
                        g, u = (h, c)
                        for i in range(t):
                            g, u = step((g, u), (r >> i) & 1)
                        assert (u-T(beta, t))*modulus == 3**(g-a)*(r*3**a+b)
                        if beta:
                            assert 4**(g-h)*abs(beta) >= 2**t
    print("Residual identity through t=8 for a<=h<=3, a<=2, |b|<=3, |c|<=5")


if __name__ == "__main__":
    test_residuals()
    for rows in ([(0, 0), (0, 1), (0, 2)],
                 [(0, 1), (1, 3), (2, 9)],
                 [(0, -2), (1, 2), (2, 7)]):
        print(rows, "distinct through 4,8,12,16", " ".join(triple(rows, 16)))
    for rows in ([(0, 0), (0, 1), (0, 2), (0, 3)],
                 [(0, 1), (1, 3), (2, 9)],
                 [(1, 1), (1, 2), (2, 7), (3, 17)],
                 [(0, i) for i in range(6)]):
        print("isolate", rows, "=> (length,prefix,singleton,others)",
              isolate(rows[0], rows[1:], 16))
