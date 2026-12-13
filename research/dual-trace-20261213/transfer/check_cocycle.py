"""Exact finite replay of the first-hit current using only bounded tests."""
from collections import Counter
from fractions import Fraction


def check(cond):
    if not cond:
        raise ArithmeticError('cocycle check failed')


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def raw(n, x):
    q = 0
    for _ in range(n):
        q += x & 1
        x = step(x)
    return q


def signed(n, x):
    return 1 + raw(n, 3*x+2) - raw(n, x)


def before(b, h, x):
    q = 0
    while x not in b and q <= h:
        q += x & 1
        x = step(x)
    return q  # h+1 encodes a miss within this test


def reduce_path(p):
    v = []
    for x in p:
        if v and v[-1] == x:
            continue
        if len(v) > 1 and v[-2] == x:
            v.pop()
        else:
            v.append(x)
    return v


def edge(u, v):
    return Counter({min(u, v): (v > u) - (u > v)})


def current(p):
    z = Counter()
    for u, v in zip(p, p[1:]):
        z.update(edge(u, v))
    return z


def add_log_mass(dst, item, left, scale=1, shift=0):
    # Products of rationals encode sums with logarithmic cell weights.
    for level, exponent in item.items():
        if exponent and level+shift < len(dst):
            dst[level+shift] *= Fraction(left+1, left)**(scale*exponent)


def check_paths(k, h, b):
    q = [None] + [before(b, h, x) for x in range(1, 2**(k+1))]
    net = [Fraction(1)] * (h+1)
    expected = net.copy()
    triples = changed = 0
    for i in range(3*2**k, 6*2**k):
        ell = 1 if i < 4*2**k else 2
        y = [q[i//(3*2**(k-l))] for l in range(k+1)]
        z = [min(h+1, 1+q[i//2**(k-l+ell)]) for l in range(k+1)]
        old = []
        for l in range(k+1):
            p = y[:l+1] + z[l::-1]
            v = reduce_path(p)
            check(current(v) == current(p))
            if l:
                if len(set(y[l-1:l+1]+z[l-1:l+1])) <= 2:
                    check(old == v)
                else:
                    triples += 1
                changed += (v != old)
            old = v
        add_log_mass(net, current(old), i)
        add_log_mass(expected, edge(y[-1], z[-1]), i)
    for x in range(1, 2**k):
        check(q[2*x] == q[x])
        e = edge(q[x], q[2*x+1])
        add_log_mass(expected, e, 2*x+1)
        add_log_mass(expected, e, 2*x+1, scale=-1, shift=1)
    check(net == expected)
    print(f'K={k}, H={h}, targets={sorted(b)}, cells={3*2**k}, '
          f'three or more vertices={triples}, path changes={changed}')


def main():
    for n in range(14):
        check(sum(signed(n, x) for x in range(2**n)) == 2**n)
        for x in range(2**n):
            check(signed(n+1, x)+signed(n+1, x+2**n) == 2*signed(n, x))
    print('Signed grade totals and paired lifts through depth 13 checked.')
    for b in [{1}, {5, 7, 11}]:
        for k, h in [(6, 4), (8, 9), (10, 18)]:
            check_paths(k, h, b)


if __name__ == '__main__':
    main()
