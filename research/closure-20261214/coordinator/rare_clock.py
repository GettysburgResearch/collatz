"""Small exact comparisons and a long balanced history for RARE_CLOCK."""
from fractions import Fraction


def history(n):
    # q = floor(log_3(2^j)), b = 3^q, a = 2^j.
    q, b, a = 0, 1, 1
    out = []
    while q < n + 1:
        a *= 2
        odd = a >= 3*b
        if odd:
            b *= 3
            q += 1
        assert b <= a < 3*b
        out.append(int(odd))
    # Decode the terminal trits using the ordinary forward affine numerator.
    num = 0
    for i, e in enumerate(reversed(out)):
        if e:
            num = 3*num + (1 << i)
    z = num*pow(a, -1, b) % b
    assert b == 3**(n+1) and z % 3 != 0
    return out[:n], z


def target(n, z):
    # Test (8) on a smaller convenient scale where the rounding costs
    # are already much less than 1/5.
    a = 1 << (6*n+8)
    mod = 3**(n+1)
    low = (7*a+9)//10
    y = low+(z*pow(2, -1, mod)-low) % mod
    assert 7*a <= 10*y and (10*y-7*a) << (2*n) <= 5*a
    assert y % 3
    return a, y


def histories(n, start, rate, floor=None):
    # floor = None uses the ideal trit and real tests.
    states = [(start, 0, 0, 0, 0)]
    weights = {}
    for h in range(n+1):
        parents = []
        for v, k, score, record, bits in states:
            if score == record and v % 3:
                weights[(h, bits)] = Fraction(3**k, 2**h)
            if h == n:
                continue
            for e in range(1+(v % 3 == 2)):
                u = (2*v-e)//(3**e)
                if floor is None:
                    if 7*2**(h+1) <= 5*3**(k+e):
                        continue
                elif u <= floor:
                    continue
                s = score+10000*e-rate
                if s+(n-h-1)*(10000-rate) < record:
                    continue
                parents.append((u, k+e, s, max(record, s), 2*bits+e))
        states = parents
    return weights


def check(n, rate):
    _, z = history(n)
    floor, y = target(n, z)
    ideal = histories(n, z, rate)
    actual = histories(n, 2*y, rate, floor)
    assert actual == ideal
    assert all(w < Fraction(7, 5) for w in ideal.values())
    return rate, n, len(ideal), sum(ideal.values())


def long(n):
    bits, z = history(n)
    v = z
    h = m = q = 0
    previous = []
    for j, e in enumerate(bits, 1):
        if e:
            assert v % 3 == 2
            v = (2*v-1)//3
        else:
            v *= 2
        q += e
        assert v % 3
        h = 10000*q - 6309*j
        if h >= m:
            previous.append(j)
            m = h
    assert m <= 10000*len(previous)
    return n, len(previous)+1, previous[:6], previous[-1:]


if __name__ == "__main__":
    for depth in [4, 8, 16, 24, 32, 40]:
        print(check(depth, 6309), check(depth, 6290))
    print(long(65536))
