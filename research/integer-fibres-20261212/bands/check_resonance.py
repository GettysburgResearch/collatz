"""Finite tests of signed remainders and periodic shadows. No input files."""

from math import gcd


def check(test):
    if not test:
        raise ArithmeticError("resonance check failed")


def centered(x, m):
    return (x + m//2) % m - m//2


def step(x, d):
    e = x & 1
    return (3**e * x + d*e)//2


def edges():
    total = deep = exits = 0
    for d in (1, 3, 5, 9, 15, 27, 33):
        for b in range(4, 13):
            m = 1 << b
            for y in range(-m//2, m//2):
                # Every initial residue r has two possible one-step lifts.
                for x in (y, y + m):
                    z = centered(step(x, d), m)
                    k = (2 * step(y, d) - 2*z)//m
                    check(2 * step(y, d) == 2*z + m*k)
                    if 8*d <= m and y & 1 and k and 8*abs(z) <= m:
                        check(abs(k) == 1)
                        deep += 1
                    if k and 4*abs(step(y, d)) <= m:
                        check(4*abs(z) >= m)
                        exits += 1
                    total += 1
                for s in range(1, b+3):
                    p = 1 << s
                    a = centered(p*y, m)
                    k = (a - p*y)//m
                    A, B = max(1, abs(a)), max(1, abs(y))
                    check(A <= p*B and abs(k)*A <= 2*p*B)
                    total += 1
    check(deep > 0 and exits > 0)
    print("edges and runs", total, "deep odd crossings", deep, "exit jumps", exits)


def grids():
    total = 0
    for d, m in ((1, 2), (5, 4), (7, 6), (11, 10)):
        w, v = 0, 2**m-1
        while v % 3 == 0:
            v //= 3
            w += 1
        for u in range(w, w+4):
            mod = 3**(u+1)*d
            n = 3**(u+1-w)
            mul = pow(2, m, mod)
            for a in range(mod):
                if a % 3 == 0:
                    continue
                x, observed = a, set()
                for _ in range(n):
                    observed.add(x)
                    x = x*mul % mod
                check(observed == {(a+j*(mod//n)) % mod for j in range(n)})
                total += 1
    print("translated grids", total)


def shadows():
    total = 0
    cycles = set()
    for d in (1, 3, 5, 7, 9, 11, 15, 27):
        for start in range(-300, 0):
            path, y = [], start
            while y < 0 and y not in path and len(path) < 70:
                path.append(y)
                y = step(y, d)
            if y in path:
                cycle = path[path.index(y):]
                z = cycle.index(min(cycle))
                cycles.add((d, tuple(cycle[z:] + cycle[:z])))
    for d, cycle in cycles:
        check(3**sum(r & 1 for r in cycle) > 2**len(cycle))
        for b in (10, 13, 18):
            if max(map(abs, cycle)) >= 2**(b-1):
                continue
            m = 1 << b
            for h in (0, 1, 3, 8, 15, 30):
                for i in range(len(cycle)):
                    # Build a positive path with these signed low residues.
                    a = cycle[i]
                    p = m << h
                    check(gcd(d, p) == 1)
                    x = p + (a*pow(d, -1, p)) % p
                    q = 0
                    for j in range(h+1):
                        r = cycle[(i+j) % len(cycle)]
                        check(centered(d*x, m) == r)
                        check((d*x-r) % ((m << (h-j)) * 3**q) == 0)
                        check(x % 2 == r % 2)
                        q += r & 1
                        x = step(x, 1)
                        total += 1
    print("negative cycles", len(cycles), "mixed checks", total)


if __name__ == "__main__":
    edges()
    grids()
    shadows()
