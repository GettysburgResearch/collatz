"""Check GAUSS identities over a split finite field with exact integers."""
from argparse import ArgumentParser
from math import isqrt
from pathlib import Path
from sys import path

path.insert(0, str(Path(__file__).resolve().parents[1] / "dual"))
from check_reciprocity import stream


def split_field(depth):
    order = 2*3**depth
    p = order+1
    while any(p % j == 0 for j in range(2, isqrt(p)+1)):
        p += order
    for seed in range(2, p):
        root = pow(seed, (p-1)//order, p)
        if pow(root, order//2, p) != 1 and pow(root, order//3, p) != 1:
            return p, root
    raise ArithmeticError


def alpha(mod, n):
    # Reciprocal of the convergent log(4)/3.
    total = 0
    for j in range(1, 2*n+3):
        u = j
        v = 0
        while u % 3 == 0:
            v += 1
            u //= 3
        total += (-1)**(j-1)*3**(j-1-v)*pow(u, -1, mod)
    return pow(total, -1, mod)


def check(depth):
    p, root = split_field(depth)
    print(f"depth={depth}, p={p}, primitive root of order {2*3**depth} is {root}")
    periods = {}
    taus = {}
    chars = {}
    logs = {}
    for n in range(2, depth+1):
        mod = 3**n
        m = 2*mod//3
        additive = [pow(root, 2*3**(depth-n)*j, p) for j in range(mod)]
        chars[n] = [pow(root, 3**(depth-n+1)*j, p) for j in range(m)]
        group = [pow(2, j, mod) for j in range(m)]
        logs[n] = {x: j for j, x in enumerate(group)}
        taus[n] = [sum(chars[n][j*a % m]*additive[x]
                       for j, x in enumerate(group)) % p for a in range(m)]
        for a, value in enumerate(taus[n]):
            assert (value == 0) == (a % 3 == 0)
            assert a % 3 == 0 or value*taus[n][-a] % p == ((-1)**a*mod) % p
        if n >= 5:
            al = alpha(mod, n)
            for a in range(m):
                if a % 3 == 0:
                    continue
                x = (-al*a) % mod
                main = 3**(n//2)
                if n % 2:
                    main *= sum(additive[(x*pow(2,-1,mod)*t*t % 3)*(mod//3)]
                                for t in range(3))
                assert taus[n][a] == main*chars[n][a*logs[n][x] % m]*additive[x] % p
        # Sampling endpoints here supplements the full test in check_inherit.py.
        endpoints = sorted({1, 2, 4, 5, mod//3+1, 2*mod//3+2, mod-1})
        periods[n] = {z: [] for z in endpoints}
        for _, row in stream(n, m, False):
            for z in endpoints:
                periods[n][z].append(row[z])

    checks = 0
    for s in range(2, depth):
        ms = len(chars[s])
        weights = {0: 1}
        for n in range(s+1, depth+1):
            mn = len(chars[n])
            # Use raw Gauss sums, cancelling the normalizing square roots.
            weights = {
                a: chars[n][a]*pow(mn*(1-chars[n][a]), -1, p)
                * sum(taus[n][(a-3*b) % mn]*w for b, w in weights.items()) % p
                for a in range(mn) if a % 3
            }
            for c in sorted({1, 2, ms-1, ms-2, 5}):
                freq = [chars[s][-c*k % ms] for k in range(ms)]
                fs = sum(x*y for x, y in zip(freq, periods[s][1]))*pow(ms,-1,p) % p
                factor = fs*taus[s][c]*chars[s][c*(n-s) % ms] % p
                terms = {a: w*pow(taus[n][(3**(n-s)*c+a) % mn], -1, p) % p
                         for a, w in weights.items()}
                for z, row in periods[n].items():
                    lhs = sum(x*freq[j % ms] for j, x in enumerate(row))*pow(mn,-1,p)
                    idx = logs[n][z]
                    rhs = factor*chars[s][idx*c % ms]*sum(
                        w*chars[n][idx*a % mn] for a, w in terms.items())
                    assert (lhs-rhs) % p == 0
                    checks += 1
    print(f"Checked all stationary phase identities through {depth} "
          f"and {checks} transported Fourier values.")


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--depth", type=int, default=6)
    check(parser.parse_args().depth)
