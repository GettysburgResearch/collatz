"""Finite identities for INTERACTION.md. Python 3, standard library."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations_with_replacement


def check(b, *data):
    if not b:
        raise ValueError(data)


def affine(bits):
    q = c = 0
    for i, e in enumerate(bits):
        q += e
        c = (3 ** e) * c + (e << i)
    return q, c


def all_words(u):
    for a in range(1, 1 << u, 2):
        w = tuple((a >> i) & 1 for i in range(u))
        d, c = affine(w)
        ones = [i for i in range(u) if w[i]]
        t = ones[1:] + [u]
        rec = all(4 * s < 7 * j for j, s in enumerate(t, 1))
        check(F(c, 3 ** d) == sum(F(2 ** i, 3 ** (j + 1))
                                    for j, i in enumerate(ones)))
        yield w, d, c, u - ones[-1], rec


def track(x, w):
    values = [x]
    for a in w:
        check(x % 2 == a, x, a)
        x = (3 ** a * x + a) // 2
        values.append(x)
    return values


def pairing(bound=9):
    stats = Counter()
    for u, v in combinations_with_replacement(range(1, bound + 1), 2):
        b = v - u
        ws = list(all_words(u))
        for z, e, cp, f, rp in all_words(v):
            y0 = -cp * pow(3 ** e, -1, 2 ** v) % (2 ** v)
            for w, d, c, g, rec in ws:
                if f == g or ((c << b) - cp) % (3 ** min(d, e)):
                    continue
                stats["pairs"] += 1
                h = e - d
                hp, hm = max(h, 0), max(-h, 0)
                stats["negative h"] += h < 0
                stats["both records"] += rp and rec
                t = ((c << b) - cp) // 3 ** min(d, e)
                check((3 ** hp * y0 - t) % (2 ** b) == 0)
                check(abs(t) <= (2 ** b * 3 ** hm * F(c, 3 ** d)
                                 + 3 ** hp * F(cp, 3 ** e)))
                y = y0 + (2 ** v) * ((t - 3 ** hp * y0) *
                        pow(2 ** v * 3 ** hp, -1, 3 ** hm) % (3 ** hm))
                x = (3 ** hp * y - t) // (2 ** b * 3 ** hm)
                X = track(x, w)
                Y = track(y, z)[b:]
                check(X[-1] == Y[-1])
                r = [h + sum(w[:i]) - sum(z[:b+i]) for i in range(u + 1)]
                shift = [X[i] - F(3) ** r[i] * Y[i] for i in range(u + 1)]
                check(r[-1] == shift[-1] == 0)
                for i in range(u):
                    a, ap = w[i], z[b+i]
                    check(shift[i].denominator % 2)
                    check(2 * shift[i+1] == 3 ** a * shift[i] + a
                          - F(3) ** r[i+1] * ap)
                    check((a != ap) == bool(shift[i].numerator % 2))
                    if i <= u - min(f, g):
                        check(r[i] or shift[i])
                rows = [i for i, ri in enumerate(r) if not ri]
                s = rows[0]
                rhs = 3 ** sum(z[b+s:]) * shift[s]
                for i, j in zip(rows, rows[1:]):
                    q, p = affine(w[i:j])
                    qp, pp = affine(z[b+i:b+j])
                    check(q == qp)
                    diff = p - pp
                    check((2 ** (j-i) * shift[j]
                           == 3 ** q * shift[i] + diff))
                    stats["nonzero packets"] += diff != 0
                    rhs += 2 ** (i-s) * 3 ** sum(z[b+j:]) * diff
                check(rhs == 2 ** (u-s) * shift[-1])
    check(min(stats.values()) > 0, stats)
    return dict(stats)


def energy(bound=4):
    # Combine gaps differing by a full period in the linear sum,
    # and separately in the diagonal sum of their squares.
    H = [F(1)]
    E = F(1)
    for n in range(1, bound + 1):
        m = 3 ** n
        period = 2 * (m // 3)
        Hnew = []
        diagonal = F(0)
        for y in range(m):
            new = F(0)
            for g in range(1, period + 1):
                z = 2 ** g * y - 1
                if z % 3:
                    continue
                c = 3 * H[z // 3 % len(H)] / (2 ** g)
                new += c / (1 - F(1, 2 ** period))
                diagonal += c * c / (1 - F(1, 4 ** period))
            Hnew.append(new)
        check(sum(Hnew) == m)
        En = sum(h * h for h in Hnew) / m
        check(diagonal / m == E)
        check(En - E > 0)
        print("level, energy, distinct-branch mass", n, float(En), float(En - E))
        H, E = Hnew, En


if __name__ == "__main__":
    print(pairing())
    energy()
