"""Exact local carry tests and group-algebra identities over the Eisenstein integers."""
from itertools import product


def digits(x, n):
    return tuple(x // (3**i) % 3 for i in range(n))


def jump(x, step, n):
    return tuple((a - b) % 3 for a, b in zip(digits(x + step, n), digits(x, n)))


def carries():
    count = 0
    for a in range(2, 1201):
        if a % 3 == 0:
            continue
        g = 1
        while 3**g <= a:
            g += 1
        r = g + 1
        while 3**(r - 1) <= 2*a:
            r += 1
        for l in range(r, r + 5):
            w = 3**l // a
            v = w + 3**(l - 1)
            n = l + g + 2
            assert a * (v + 1) < 3**n and v + 1 < 3**(l+2)
            assert jump(w, 1, n) == jump(v, 1, n)
            diff = tuple((x-y) % 3 for x,y in zip(jump(a*w, a, n), jump(a*v, a, n)))
            assert diff == tuple(int(j == l) for j in range(n))
            count += 1
    return count


def norm(s):
    return s[0]*s[0] + s[1]*s[1] - s[0]*s[1]


def mul(s, t):
    a, b = s
    c, d = t
    return a*c-b*d, a*d+b*c-b*d


def moments():
    for d in range(1, 6):
        n = 3**d
        grid = list(product(range(3), repeat=d))
        def add(i, j):
            return sum(((a+b) % 3) * 3**r for r, (a,b) in enumerate(zip(reversed(i), reversed(j))))
        def fourier(f, u):
            h = [0]*3
            for x, value in zip(grid, f):
                h[sum(a*b for a,b in zip(x, u)) % 3] += value
            return h[0]-h[2], h[1]-h[2]
        f = [(j*j + 3*j + 8) % 13 - 6 for j in range(n)]
        g = [((j+17)**3) % 23 - 7 for j in range(n)]
        k = [int(j % 5 == 2) for j in range(n)]
        ff, gg, kk = [[fourier(v, u) for u in grid] for v in (f, g, k)]
        pairs = [sum(f[i]*g[add(x, h)] for i, x in enumerate(grid)) for h in grid]
        lhs = sum((n*p - sum(f)*sum(g))**2 for p in pairs)
        rhs = n*sum(norm(a)*norm(b) for a,b in zip(ff[1:], gg[1:]))
        assert lhs == rhs
        triple = sum(f[i]*g[j]*k[add(grid[add(x, y)], grid[add(x, y)])]
                     for i,x in enumerate(grid) for j,y in enumerate(grid))
        terms = [mul(mul(a,b),c) for a,b,c in zip(ff,gg,kk)]
        assert sum(a for a,_ in terms) == n*triple and sum(b for _,b in terms) == 0
    return 5


if __name__ == "__main__":
    print("Local carry comparisons", carries())
    print("Pair variance and triple Fourier tests through dimension", moments())
