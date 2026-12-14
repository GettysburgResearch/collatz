"""Exact finite checks for SUMMABLE.md. Run in this directory."""
from fractions import Fraction as R
from itertools import combinations, product
from math import lcm
from height import move, order, remove


def advance(x, m, e, f, a, bit):
    if a == 1:
        d = (x >> e) % 2 + 8*bit
        y = move(x-d*m, 1)
        assert y % (1 << e) == 0
    else:
        z = next(x+i*m for i in range(3) if (x+i*m-1) % (3**(f+1)) == 0)
        z += 12*m*bit
        y = 1 + 4*((z-1)//3)
        assert move(y, 2) == z and (y-1) % (3**f) == 0
    return y


def sample(m, e, f, a, n, start):
    for bits in product((0, 1), repeat=(n+5)//6):
        x = start
        for i in range(n):
            x = advance(x, m, e, f, a, 0 if i % 6 else bits[i//6])
        yield x, bits


def spread(m, e, f, a):
    n = 38
    z = 10000*m + (a == 2)
    c = R(3, 2) if a == 1 else R(4, 3)
    leaves = list(sample(m, e, f, a, n, z))
    assert all(abs(y/c**n-z) < 64*m for y, _ in leaves)
    bounds = [4*m*c**(n-6*j-1) for j in range((n+5)//6)]
    for (x, u), (y, v) in combinations(leaves, 2):
        k = next(j for j in range(len(u)) if u[j] != v[j])
        assert abs(x-y) >= bounds[k]
    return len(leaves)*(len(leaves)-1)//2


def extend(word, x, v, e, m):
    c = [v % (1 << e)]
    for a in reversed(word):
        h = (1 << a)*c[-1] - (1 << (a-1)) + 1
        c.append(h*pow(3, -1, 1 << e) % (1 << e))
    c.reverse()
    assert x % (1 << e) == c[0]
    for t, a in enumerate(word):
        h = (1 << a)*c[t+1] - (1 << (a-1)) + 1
        x = move(next(x-r*m for r in range(4) if (3*(x-r*m)-h) % (1 << (e+a)) == 0), a)
        assert x % (1 << e) == c[t+1]
        yield x


def middle(q, source):
    # Word in ordinary moves taking source to each residue modulo q.
    found = {source % q: []}
    todo = [source % q]
    for r in todo:
        for a in (1, 2):
            y = (3*r+(1 << (a-1))-1)*pow(2, -a, q) % q
            if y not in found:
                found[y] = found[r]+[a]
                todo.append(y)
    assert len(found) == q
    return found


def connections(m, e, f, q, L):
    n = L*((e+18)//L+1)
    w = (10**12+1)*m + 2**e
    runs = 0
    for target, U in middle(q, w).items():
        a, b = R(3, 2), R(4, 3)
        k = R(3**len(U), 2**sum(U))
        l = L
        while k*a**n/b**(l+L) >= 1:
            l += L
        assert l >= f
        R0 = k*a**n/b**l
        # Use an endpoint just below the nominal one in the needed class.
        v0 = int(R0*w)-10**6*m
        v = next(v0-j for j in range(m) if (v0-j) % q == target and (v0-j-1) % 3**f == 0)
        word = [1]*e + U + [2]*l
        for x, _ in sample(m, e, f, 1, n-e, w):
            actual = list(extend(word, x, v, e, m))
            y = actual[-1]
            assert y >= v and (y-v) % m == 0 and y-v <= 2*10**6*m
            nominal = k*a**e*x
            for j in range(1, l+1):
                nominal /= b
                assert abs(actual[-l+j-1]-nominal) < 100000*m
            runs += 1
    return runs


def transfers(m, e, f):
    if e:
        for residue in range(1 << e):
            z, t, word = residue + (1 << e), 0, []
            while t < e:
                _, a = remove(3*(2*z-1)+1, 2)
                word.append(a)
                t += a
                z = move(z, a)
            k = (-z*pow(3, -len(word), 1 << e)) % (1 << e)
            cls = residue+(1 << e)+(k << t)
            start = residue + (1 << (t+e))*m*10**6
            y = next(start-r*m for r in range(1 << t) if (start-r*m-cls) % (1 << (t+e)) == 0)
            for a in word:
                y = move(y, a)
            assert y % (1 << e) == 0
    for z in range(1, 2*3**(f+1), 2):
        x = z + 2*3**(f+1)
        if x % 3:
            a = next(a for a in range(1, 2*3**f+1) if ((x << a)-4) % 3**(f+1) == 0)
            u = ((x << a)+2)//6
            assert (u-1) % (3**f) == 0 and move(u, a) == (x+1)//2


if __name__ == "__main__":
    pairs = total = 0
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 15, 18, 21, 24, 27,
              30, 36, 45, 60, 84, 120, 180):
        n, e = remove(m, 2)
        q, f = remove(n, 3)
        L = lcm(order(3, 2, q), order(4, 3, q))
        pairs += sum(spread(m, e, f, a) for a in (1, 2))
        total += connections(m, e, f, q, L)
        transfers(m, e, f)
    print("verified", pairs, "pairs and", total, "returns")
