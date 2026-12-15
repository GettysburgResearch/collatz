"""Finite-window Bellman checks and integer-lift identities for BUFFER.md."""


def gap(x):
    v = 3*x + 1
    return (v & -v).bit_length()-1


def step(x):
    return (3*x+1) >> gap(x)


def phi(x):
    return (3*x+(x & -x)) >> (1 if x % 4 == 3 else 2)


def incoming(y):
    # Restrict the illustrative finite trees to gaps through six.
    for a in range(1, 7):
        x, rem = divmod((y << a)-1, 3)
        if not rem:
            assert x % 2 == 1 and gap(x) == a and step(x) == y
            yield x, a


def finite(root, h):
    # Entries at depth n are log2(3^n V/V(root)), hence integer clocks.
    tree = [{root: 0}]
    for _ in range(h):
        old = tree[-1]
        new = {}
        for y, t in old.items():
            for x, a in incoming(y):
                assert x not in new
                new[x] = t+a
        tree.append(new)

    c = [{x: 0 for x in layer if x % 3} for layer in tree]
    for n in reversed(range(h)):
        for y in c[n]:
            c[n][y] = max(0, min(a-2+c[n+1][x] for x, a in incoming(y) if x % 3))
    K = max(max(d.values()) for d in c)
    color = [{x: t+c[n][x] for x, t in layer.items() if x % 3}
             for n, layer in enumerate(tree)]
    P = [min(row.values()) for row in color]
    B = [min(layer.values()) for layer in tree]
    C = B.copy()
    for n in range(1, h+1):
        C[n] = min(C[n], C[n-1]+2)
    assert all(0 <= P[n]-C[n] <= K+2 for n in range(h+1))
    for n in range(1, h+1):
        p, k = P[n]-P[n-1], C[n]-C[n-1]
        assert p in (1, 2) and k in (1, 2)
        src = {x for x, t in color[n].items() if t == P[n]}
        dst = {y for y, t in color[n-1].items() if t == P[n-1]}
        for x in src:
            y = step(x)
            X = x << c[n][x]
            assert phi(X) == y << c[n-1][y]
            assert (y in dst) == (p == 1 or X % 4 != 3)
        if p == 1:
            assert all(c[n][x] == 0 and x % 4 == 3 for x in src)
        else:
            assert dst <= {step(x) for x in src}
        for D in range(K+2, K+5):
            bandsrc = {x for x, t in color[n].items() if t <= C[n]+D}
            banddst = {x for x, t in color[n-1].items() if t <= C[n-1]+D}
            for x in bandsrc:
                y = step(x)
                if y in banddst:
                    u = x << (D+C[n]-tree[n][x])
                    v = y << (D+C[n-1]-tree[n-1][y])
                    assert (v << k) == 3*u+(u & -u)
                else:
                    assert k == 2 and color[n][x] == C[n]+D
                    assert x % 4 == 3 and c[n][x] == 0
            if k == 2:
                assert banddst <= {step(x) for x in bandsrc}
    return K, max(P[i]-C[i] for i in range(h+1))


def lifts():
    for x in range(1, 20000, 2):
        z = x
        q = 0
        for _ in range(12):
            q = max(q+gap(x)-2, 0)
            z = phi(z)
            x = step(x)
            assert z == x << q


if __name__ == "__main__":
    lifts()
    samples = [finite(y, 8) for y in range(1, 200, 2) if y % 3]
    print("Checked 10000 launches and", len(samples), "bounded inverse trees")
    print("Largest sample exponent and clock offset", *map(max, zip(*samples)))
