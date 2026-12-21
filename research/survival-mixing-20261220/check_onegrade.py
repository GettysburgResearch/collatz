"""Exact finite checks for ONEGRADE.md and ATOMS.md. No asymptotic input."""
from collections import Counter
from fractions import Fraction
from math import comb


def trajectory(x, t):
    heights = [0]
    for _ in range(t):
        odd = x % 2
        heights.append(heights[-1] + 2*odd - 1)
        x = (3*x+1)//2 if odd else x//2
    return heights, x


def parity_row(t):
    """Use the word's integer affine numerator, and every bottom trit precision."""
    cells = {}
    N = 1 << t
    for word in range(N):
        d, h, high, q = 0, 0, 0, 0
        for i in range(t):
            high = max(high, h)
            if (word >> i) & 1:
                d = 3*d + (1 << i)
                h += 1
                q += 1
            else:
                h -= 1
        if high >= h:
            continue
        x = (-d*pow(3, -q, N)) % N
        z, rem = divmod(3**q*x+d, N)
        assert not rem and x and x not in cells
        cells[x] = (h, z)
        for r in range(1, q+1):
            assert z % (3**r) == d*pow(N, -1, 3**r) % (3**r)
    return cells


def check(t):
    cells = parity_row(t)
    direct = {}
    for x in range(1, 1 << t):
        path, z = trajectory(x, t)
        if max(path[:-1]) < path[-1]:
            direct[x] = (path[-1], z)
    assert direct == cells
    tallies = Counter(h for h, _ in cells.values())
    for h in range(1, t+1):
        if (h+t) % 2 == 0:
            assert tallies[h]*t == h*comb(t, (t+h)//2)
    if t <= 10:
        for h in range(1+(t % 2 == 0), t-1, 2):
            for mod in (3, 9, 27, 3**t):
                pairs = [(z % mod, Fraction(1 if a == h else -1, x))
                         for x, (a, z) in cells.items() if a in (h, h+2)]
                difference = Counter()
                for z, weight in pairs:
                    difference[z] += weight
                loss_energy = sum(w*w for w in difference.values() if w > 0)
                assert loss_energy == sum(u*v for z, u in pairs for y, v in pairs
                                          if y == z and difference[z] > 0)
    return len(cells)


def check_laps():
    # Synthetic periods exercise the fixed-period telescoping identity.
    # In the variable u=S-1, multiply through by S^P. Then
    # C*S^P=(1+u)^(P-Q)-(1+u/2)^P, B^P*S^P=(1+u/2)^P.
    count = 0
    for period in range(1, 52):
        for grade in range(period//2+1, period+1):
            b = [Fraction(comb(period, j), 2**j) for j in range(13)]
            c = [comb(period-grade, j)-v for j, v in enumerate(b)]
            assert c[0] == 0 and 2*c[1] == period - 2*grade
            v = []
            for j in range(1, 13):
                tail = sum(v[i]*c[j-i] for i in range(j-1))
                v.append((b[j-1]-tail)/c[1])
            assert all(sum(v[i]*c[j-i] for i in range(j)) == b[j-1]
                       for j in range(1, 13))
            count += 1
    return count


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    print("First-passage words through t=16:", sum(check(t) for t in range(1, 17)))
    print("Formal positive-gain lap pairs through P=51:", check_laps())
