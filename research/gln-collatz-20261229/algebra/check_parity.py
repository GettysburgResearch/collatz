"""Finite arithmetic checks for Parity.md, Labels.md and Width.md."""

from collections import Counter
from math import comb


def advance(x):
    return (3*x + 1)//2 if x & 1 else x//2


def orbit(x, t):
    q = 0
    for _ in range(t):
        q += x & 1
        x = advance(x)
    return q, x


def rank_modulo(rows, width, prime=1009):
    pivots = {}
    used = 0
    for row in rows:
        used += 1
        row = list(row)
        for j in range(width):
            if not row[j] % prime:
                continue
            if j not in pivots:
                c = pow(row[j], -1, prime)
                pivots[j] = [(c*x) % prime for x in row]
                break
            row = [(x-row[j]*y) % prime for x, y in zip(row, pivots[j])]
        if len(pivots) == width:
            break
    return len(pivots), used


def rows_at_dates(arms, dates):
    for t in dates:
        for n in range(2**t):
            yield [(-1)**(orbit(a*n+b, t)[1] % 2) for a, b in arms]


def test_parity():
    for D in range(4):
        H = 2
        arms = [(3**a, b) for a in range(D+1) for b in range(-H, H+1)]
        L = (2*18**D*(H+1)).bit_length()
        dates = range(L, L+D+1)
        rank, used = rank_modulo(rows_at_dates(arms, dates), len(arms))
        assert rank == len(arms)
        print(f"depth {D}, dates {L}..{L+D}, rank {rank} by row {used}")
    # Check both halves of the Fourier identity as equality of coefficients
    # modulo X^(2^t)+1. No floating point roots are needed.
    for t in range(1, 11):
        M = 2**(t+1)
        inverse = pow(3, -1, M)
        original = Counter()
        rebuilt = Counter()
        for x in range(M):
            original[x] = (-1)**(orbit(x, t)[1] % 2)
        for y in range(M//2):
            sign = (-1)**(orbit(y, t-1)[1] % 2)
            rebuilt[2*y] += sign
            rebuilt[(2*y-1)*inverse % M] += sign
        for x in range(M//2):
            assert original[x] == -original[x + M//2]
            assert original[x]-original[x + M//2] == rebuilt[x]-rebuilt[x + M//2]
    print("Fourier identity and signs through date 10")


def test_grades():
    coefficients = (4, -7, 2, 1)
    arms = ((0, -2), (1, 2), (2, 3), (2, 8))
    old = 0
    for t in range(11):
        total = 0
        for n in range(2**t):
            g = [a+orbit(3**a*n+b, t)[0] for a, b in arms]
            exact = -sum(c*d*abs(x-y) for c, x in zip(coefficients, g)
                         for d, y in zip(coefficients, g))
            by_cuts = 2*sum(sum(c for c, x in zip(coefficients, g) if x > r)**2
                            for r in range(max(g)))
            assert exact == by_cuts
            total += abs(sum(c*x for c, x in zip(coefficients, g)))
        assert total >= 2*old
        old = total
    print("distance identity and first absolute moment through date 10")


def test_width():
    for t in range(17):
        words = Counter()
        pairs = set()
        for c in range(2**t):
            q, b = orbit(c, t)
            assert 0 <= b < 3**q
            assert q == 0 or b % 3
            words[q] += 1
            pairs.add((q, b))
        upper = 0
        for q in range(t+1):
            assert words[q] == comb(t, q)
            upper += min(words[q], 2*3**(q-1) if q else 1)
        # Direct enumeration of the formal translations, independently
        # of the above parity-table enumeration.
        possible = {(0, 0)}
        for i in range(t):
            possible = possible | {(q+1, 3*A+2**i) for q, A in possible}
        assert len(possible) == 2**t
        residues = {(q, A*pow(2**t, -1, 3**q) % (3**q)) for q, A in possible}
        assert residues == {(q, b % (3**q)) for q, b in pairs}
        assert residues == pairs
        assert len(pairs) <= upper
        if t % 4 == 0:
            print(f"depth {t}, pairs {len(pairs)}, residues {len(residues)}, upper {upper}")


if __name__ == "__main__":
    test_parity()
    test_grades()
    test_width()
