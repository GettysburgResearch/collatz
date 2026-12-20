"""Finite checks for LONG and SANDWICH, not tests of the limiting estimates."""
from collections import defaultdict
from fractions import Fraction
from itertools import product
from random import Random


def centered(a, m):
    return (a + m//2) % m - m//2


def codes():
    rng = Random(2037)
    windows = records = 0
    for r in range(2, 10):
        L = r+10
        for _ in range(5):
            J = 5
            n = J*(L+1)
            start = rng.randint(70, 130)
            a = [2*(n-i)+start for i in range(n)]
            b = [rng.randrange(50, 100)]
            for _ in range(n-1):
                b.append(b[-1]+rng.randrange(3))
            m = [3**t for t in b]
            inv = [pow(2, -e, q) for e, q in zip(a, m)]
            chosen = []
            for j in range(L, n, L+1):
                u = pow(2, -a[j]-2*L, m[j])
                if all((abs(centered(d*u, m[j])) << (2*L)) > m[j]
                       for d in range(1, 2**(r+1)+1)):
                    chosen.append(j)
            stores = [set() for _ in chosen]
            mass = 0
            windows += len(chosen)
            for h in range(-(1 << r), (1 << r)+1):
                g = [centered(h*f, q) for f, q in zip(inv, m)]
                active = [14*abs(x) > q for x, q in zip(g, m)]
                c = []
                for i in range(n-1):
                    z, rem = divmod(g[i+1]-4*g[i], m[i])
                    assert rem == 0 and abs(z) <= 6
                    assert z == 0 or active[i] or active[i+1]
                    c.append(z)
                for j, store in zip(chosen, stores):
                    row = tuple(c[j-L:j])
                    assert row not in store
                    store.add(row)
                    records += 1
                # beta = 2 log(2), exact rational check of LONG (5).
                mass += Fraction(1, 4**sum(active))
            assert chosen
            assert mass <= (1+Fraction(12, 2**len(chosen)))**L
    return windows, records


def martingale():
    # Exact change of measure in (6) for a rational bias and activity factor.
    p = Fraction(2, 3)
    F = Fraction(39, 40)
    bias = (1-p)**2, 2*p*(1-p), p**2
    exp_beta = 1/(1-bias[1]*(1-F**2))
    tests = 0
    for h in (-174, 0, 19, 84, 913):
        law = defaultdict(lambda: [0, 0, 0])
        for pairs in product(range(3), repeat=6):
            wt = 1
            total = active = mixed = 0
            for i, pair in enumerate(pairs):
                mod = 3**(3+total)
                g = centered(h*pow(2, 2*i-31, mod), mod)
                if 14*abs(g) > mod:
                    active += 1
                    mixed += pair == 1
                total += pair
                wt *= bias[pair]
            row = law[total]
            row[0] += wt*F**(2*mixed)*exp_beta**active
            row[1] += wt*F**mixed
            row[2] += wt/exp_beta**active
        assert sum(z[0] for z in law.values()) == 1
        for a, b, c in law.values():
            assert b*b <= a*c and a <= 1
            tests += 1
    return tests


def walk(x, n):
    w = 0
    for i in range(n):
        if x % 2:
            w |= 1 << i
            x = (3*x+1)//2
        else:
            x //= 2
    return w, x


def offset(w):
    d = 0
    while w:
        low = w & -w
        d = 3*d+low
        w -= low
    return d


def positive(w, n):
    return all(3**(w % (1 << i)).bit_count() > (1 << i)
               for i in range(1, n+1))


def align():
    # Check eligible histories, including alternative intercepts and lower
    # scores down to one bit of slack, even without ordinary competitors.
    cap = 16
    idx = defaultdict(list)
    for l in range(1, cap+1):
        for v in range(1, 1 << l, 2):
            if positive(v, l):
                b = v.bit_count()
                mod = 3**b
                idx[l, b, (offset(v)*pow(2, -l, mod)) % mod].append(v)
    tested = wins = nonzero = 0
    for x in range(1, 1 << cap, 2):
        w, Y = walk(x, cap)
        if not positive(w, cap):
            continue
        q = w.bit_count()
        for d in range(1, cap):
            z = w % (1 << d)
            u = w >> d
            b, l = u.bit_count(), cap-d
            _, U = walk(x, d)
            for g in range(z.bit_count()+1):
                if 2**(d+1) * 3**(b+g) < 3**q:
                    continue
                for v in idx[l, b+g, Y % 3**(b+g)]:
                    c, rem = divmod(offset(v)-offset(u), 3**b)
                    assert rem == 0 and ((c << d)-offset(z)) % 3**g == 0
                    assert abs(c) <= 3*cap*3**g
                    assert (U-c) % 3**g == 0
                    V = (U-c)//3**g
                    assert walk(V, l) == (v, Y)
                    K = g
                    for i in range(l):
                        e = (u >> i) & 1
                        f = (v >> i) & 1
                        K += e-f
                    assert K == 0
                    tested += 1
                    wins += 0 < V < x
                    nonzero += g > 0
    return tested, wins, nonzero


if __name__ == "__main__":
    w, c = codes()
    print("good windows", w, "carry records", c)
    print("weighted count tests", martingale())
    a, b, g = align()
    assert min(w, c, a, b, g) > 0
    print("aligned trials", a, "smaller positive", b, "positive gap", g)

