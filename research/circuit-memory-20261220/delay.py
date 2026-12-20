"""Examples for DELAY.md. Pure integer arithmetic, Python 3.10+."""
from itertools import product
from critical import step


def check(B, E, r, a, b, c, d, variable):
    pairs = list(product(range(2), repeat=2))
    words = {}
    for x, y in pairs:
        for u, v in pairs:
            z = (1 << (B+1)) + r + a*x + b*y + c*u + d*v
            row = []
            for _ in range(B+1):
                row.append(z & 1)
                z = step(z)
            words[(x, y), (u, v)] = tuple(row)
    for p in pairs:
        assert len({words[p, q][:E] for q in pairs}) == 1
        assert len({words[q, p][E:B] for q in pairs}) == 1
    assert len({w[0] for w in words.values()}) == 2
    assert len({w[E] for w in words.values()}) == 2
    counts = [sum(words[p, (0, 0)][:E]) for p in pairs]
    assert (len(set(counts)) > 1) == variable
    assert any(sum(words[p, q][B] for p in pairs) % 2 for q in pairs)
    assert any(sum(words[p, q][B] for q in pairs) % 2 for p in pairs)
    print(f"B={B}, E={E}, coefficients {r,a,b,c,d}, first counts {counts}, both faces nonlinear.")


def growth():
    # beta < 3/5 since (3/2)^5 < 2^3. Work with the weakened 8/3 growth.
    assert 3**5 < 2**8
    L = 1
    for w in range(2, 101):
        # A strict lower bound k > (L-1)/beta for the common-count case.
        fixed = 5*(L-1)//3 + 1
        # Avoid ever constructing integers with exponentially many bits.
        varying = 1 if L == 1 else max(2, 1 << (min(L, 1000)-2))
        if L >= 1000:
            assert varying >= fixed
        L += min(fixed, varying)
        if w <= 4:
            assert L >= 2**(w-1)
        if w >= 4:
            assert (L-1)*3**(w-4) >= 7*8**(w-4)
    print("100 widths checked against the weaker rational growth factor 8/3.")


if __name__ == "__main__":
    assert __debug__
    check(3, 2, 0, 2, 3, 4, 4, True)
    check(6, 5, 11, 17, 18, 32, 32, False)
    growth()
