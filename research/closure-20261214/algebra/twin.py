"""Exact bridge certificate and finite replay for TWIN. Python 3.11+."""

from fractions import Fraction


def valuation(x):
    assert x > 0
    return (x & -x).bit_length() - 1


def step(k, r, e):
    b = e ^ (r & 1)
    j = k + b - e
    assert j >= 0
    t, rem = divmod(3**b * r + (1 - b) - 3**j * (1 - e), 2)
    assert not rem
    return j, t, b


def bridges():
    root = (0, 0)
    queue = [root]
    route = {root: ""}
    for j, t in queue:
        if len(route[j, t]) == 11:
            continue
        for e in (0, 1):
            for b in (0, 1):
                k = j + e - b
                if not 0 <= k <= 3:
                    continue
                r, rem = divmod(2 * t - (1 - b) + 3**j * (1 - e), 3**b)
                if rem or abs(r) > 16 * 3**k or (k, r) in route:
                    continue
                assert step(k, r, e) == (j, t, b)
                route[k, r] = str(e) + route[j, t]
                queue.append((k, r))
    out = {r: route[3, r] for r in range(4, 205)}
    for r, word in out.items():
        k = 3
        for e in word:
            k, r, _ = step(k, r, int(e))
        assert (k, r) == root
    return out


def construct(K, routes):
    assert K >= 4
    w, v = [], []
    k, r = K, 3**K
    zeros = 0
    while k > 3:
        u = Fraction(r, 3**k)
        if zeros >= 120 and Fraction(5, 4) <= u <= 5:
            e = 1 ^ (r & 1)
        elif r & 1:
            e = int(u < 5)
        elif u < Fraction(5, 4):
            e = 1
        elif u > 2:
            e = 0
        else:
            e = int(valuation(r) <= valuation(3**k - 1))
        k, r, b = step(k, r, e)
        zeros = 0 if b else zeros + 1
        w.append(str(e))
        v.append(str(b))
        assert 3**k <= 8 * r and 5 * r <= 38 * 3**k
        assert len(w) <= 5000 * K
    for e in routes[r]:
        k, r, b = step(k, r, int(e))
        w.append(e)
        v.append(str(b))
    assert (k, r) == (0, 0)
    return "".join(w), "".join(v)


def dyadic_numerator(w, u):
    for i, bit in enumerate(w):
        if bit == "1":
            u = 3 * u + (1 << i)
    return u


def replay_lift(y, word):
    for bit in reversed(word):
        assert y % 3
        if bit == "0":
            y *= 2
        else:
            y, rem = divmod(2 * y - 1, 3)
            assert not rem and (y & 1)
        assert y > 0
    assert y % 3 and y & 1
    return y


def main():
    routes = bridges()
    print("bridges, maximum length", len(routes), max(map(len, routes.values())))
    for K in (*range(4, 129), 256, 512, 1024):
        w, v = construct(K, routes)
        n = len(w)
        assert len(v) == n and w[0] == "1" and v[0] == "0"
        assert w.count("1") - v.count("1") == K
        assert "0" * 14 not in w and "0" * 149 not in v
        num = dyadic_numerator(w, -2)
        assert num == dyadic_numerator(v, -1) and num & 1
        if K in (4, 32, 128, 256, 512, 1024):
            m = 20 * n
            mod = 3 ** (m + n + 1)
            y = (num * pow(2, -n, mod)) % mod
            if y % 2 == 0:
                y += mod
            a = replay_lift(y, w)
            c = replay_lift(y, "1" * m + v)
            print("K, N, Q(w), Q(v), lift input bits",
                  K, n, w.count("1"), v.count("1"), a.bit_length(), c.bit_length())


if __name__ == "__main__":
    main()

