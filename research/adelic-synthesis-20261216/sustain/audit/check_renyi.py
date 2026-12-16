"""Small exact laws and numerical entropy identities for RENYI and SHARP_EXCESS."""
from collections import Counter
from itertools import product
from math import comb, fsum, log2, prod

from check_tower import rows


def trit_law(gaps, n):
    mass = Counter({0: 1})
    mod = 1
    for _ in range(n):
        new = Counter()
        mod *= 3
        for a, c in gaps.items():
            u = pow(2, -a, mod)
            for x, w in mass.items():
                new[(3*x+1)*u % mod] += c*w
        mass = new
    return mass


def moment_entropy(mass, v):
    return (v*log2(sum(mass.values()))-log2(sum(x**v for x in mass.values())))/(v-1)


def entropy(mass):
    total = sum(mass.values())
    return log2(total)-fsum(t*log2(t) for t in mass.values())/total


def law_of(data, ids):
    out = Counter()
    for row, w in data:
        out[tuple(row[j] for j in ids)] += w
    return out


def ent(data, ids):
    return entropy(law_of(data, ids))


def information(data, x, y, given=()):
    return (ent(data, x+given)+ent(data, y+given)
            -ent(data, x+y+given)-ent(data, given))


def divergence(left, right):
    return (log2(sum(right.values())/sum(left.values()))
            +fsum(x*log2(x/right[a]) for a, x in left.items())/sum(left.values()))


def tilted(gaps, n, m, v):
    mu = trit_law(gaps, n+m)
    tail = trit_law(gaps, m)
    data = []
    prior = {}
    seen = set()
    for w in product(gaps, repeat=n):
        raw = prod(gaps[a] for a in w)
        prior[(w,)] = raw
        k = sum(w)
        num = sum(3**j*2**(k-sum(w[:j+1])) for j in range(n))
        assert (k, num) not in seen
        seen.add((k, num))
        c = num*pow(2, -k, 3**n) % 3**n
        u = (num-2**k*c)//3**n % 3**m
        for y, count in tail.items():
            z = (num+3**n*y)*pow(2, -k, 3**(n+m)) % 3**(n+m)
            out = 2**k*((z-c)//3**n) % 3**m
            assert (u+y) % 3**m == out
            data.append(((w, y, z, c, k, u, out), count*raw*mu[z]**(v-1)))
    assert law_of(data, (2,)) == Counter({(z,): mass**v for z, mass in mu.items()})
    x, y, z, c, k, u, out = [(i,) for i in range(7)]
    b = v/(v-1)
    t = moment_entropy(mu, v)
    tn = moment_entropy(trit_law(gaps, n), v)
    tm = moment_entropy(tail, v)
    p1 = ent(data, c)+b*divergence(law_of(data, x), prior)
    tail_prior = {(r,): f for r, f in tail.items()}
    p2 = (ent(data, y)+b*divergence(law_of(data, y), tail_prior)
          +(b-1)*information(data, x, y))
    p3 = information(data, x, z, c)
    assert abs(t-p1-p2-p3) < 1e-10
    assert min(p1-tn, p2-tm, p3) > -1e-10
    assert information(data, u, out, c+k) <= p3+1e-10
    assert information(data, u, y, c+k) <= information(data, x, y)+1e-10

    for d in range(1, min(3, m)+1):
        htotal = itotal = 0
        for i in range(m-d+1):
            def block(r):
                return r//3**i % 3**d
            subset = [(((a, b0, r % 3**i, s % 3**i), block(r), block(s),
                        block(t0), block(r) % 3), wt)
                      for (_, s, _, a, b0, r, t0), wt in data]
            htotal += ent(subset, (0, 4))-ent(subset, (0,))
            itotal += sum(information(subset, (1,), (j,), (0,)) for j in (2, 3))
        assert htotal >= ent(data, u+y+c+k)-ent(data, y+c+k)-d*log2(3)-1e-10
        assert itotal <= d*(information(data, u, y, c+k)
                            +information(data, u, out, c+k))+1e-10
    print('v, n, m, observed and two-part entropy', v, n, m, round(t, 7), round(tn+tm, 7))


def excess(cap=30):
    for quotient in (False, True):
        prev = None
        for n in range(1, 8):
            cols = list(zip(*rows(n, cap, quotient)))
            for k, col in enumerate(cols):
                assert sum(col) == comb(n+k-1, k)
                if prev:
                    for z, count in enumerate(prev[k]):
                        nxt = (3*z+1)*pow(2, -1, 3**n) % 3**n
                        assert col[nxt] >= count
            prev = cols
        print('checked extension through n=7, quotient', quotient)


if __name__ == '__main__':
    tilted({1: 2, 2: 3, 4: 1}, 3, 5, 2)
    tilted({1: 1, 3: 1, 5: 2}, 4, 4, 3)
    excess()
