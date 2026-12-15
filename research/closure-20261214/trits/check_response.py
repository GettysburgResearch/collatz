"""Exact block, trit and half-sign arithmetic for RESPONSE and WINDOW."""

from math import comb


def chi(v, target=0):
    return 3 * int(v % 3 == target) - 1


def sign(v, length):
    return 1 if 2 * v < 2**length else -1


def count(x, t):
    q = 0
    for _ in range(t):
        e = x % 2
        q += e
        x = (3**e * x + e) // 2
    return q


def verify(n, a):
    h = 2 * n
    D = 3**n
    H = 2**h
    inverse = pow(D, -1, 2**(7*n))
    ratios = [0] * (h+1)
    cleared = [0] * (n+1)
    score = 0
    for v in range(H):
        m = a * H + v
        x = m * inverse % 2**(7*n)
        assert sign(v, h) == (-1)**(m // 2**(h-1))
        b = q = 0
        step = 0
        while step < h and q < n:
            e = x % 2
            q += e
            x = (3**e * x + e) // 2
            b = 3**e * b + e * 2**step
            step += 1
        L = 5*n
        if q == n:
            l = h - step
            j, low = divmod(v, 2**step)
            ceiling = (b + 2**step - 1) >> step
            y = a * 2**l + j + ceiling
            assert low == ceiling * 2**step - b
            assert chi(m) == chi(y, 2)
            assert sign(v, h) == (sign(j, l) if l else sign(low, step))
            cleared[l] += 1
            raw = count(y, l + L) - count(y, l)
            q += count(y, l)
        else:
            r = n - q
            ceiling = (3**r * b + H - 1) >> h
            assert v == ceiling * H - 3**r * b
            assert chi(m) == chi(a + ceiling)
            z = (a + ceiling) * pow(3**r, -1, 2**L) % 2**L
            raw = count(z, L)
        ratios[q] += 1
        m0 = m * inverse % 2**(7*n)
        assert raw == count(m0, 7*n) - count(m0, 2*n)
        score += chi(m) * sign(v, h) * raw
    assert ratios == [comb(h, k) for k in range(h+1)]
    assert cleared == [comb(h-l-1, n-1) * 2**l for l in range(n+1)]
    return score


if __name__ == "__main__":
    checked = 0
    for k in range(1, 8):
        scores = []
        for a in sorted({2**k, (3 * 2**k)//2, 2**(k+1)-1}):
            scores.append(verify(k, a))
            checked += 2**(2*k)
        print("n =", k, "signed numerators", scores)
    print("Inputs checked", checked)

