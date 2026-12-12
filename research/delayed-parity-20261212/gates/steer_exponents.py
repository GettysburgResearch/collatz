"""Build and verify the residue classes of STEER.md."""

from check_exponents import move, pilot


def valuation(n):
    assert n
    return (n & -n).bit_length() - 1


def steering_word(gap, offset, first):
    """Lower-arm parities, including the required first departure."""
    word = []

    def step(e):
        nonlocal gap, offset
        f = (e + offset) & 1
        gap += f - e
        assert gap >= 0
        offset = (3**f * offset + f - 3**gap * e) // 2
        word.append(e)

    def standard():
        v = valuation(3**gap - 1)
        if offset and valuation(offset) <= v:
            wait = valuation(offset)
        else:
            step(1)
            wait = v - 1
        for _ in range(wait):
            step(0)
        assert offset & 1
        step(1)

    def pair():
        assert gap > 0 and gap % 2 == 0
        v = valuation(3**gap - 1)
        begin = len(word)
        if offset and valuation(offset) < v:
            wait = valuation(offset)
            standard()
            for _ in range(v - 1 - wait):
                if offset & 1:
                    break
                step(0)
            standard()
        else:
            a = -offset >> v
            r = (3**gap - 1) >> v
            if a & 1:
                ones = () if a % 4 == 3 else (2,)
            elif (3 * a + r) % 4 == 3:
                ones = (0,)
            else:
                second = 2 if v == 3 or (9 * a + 7 * r) % 8 == 7 else 3
                ones = (0, second)
            for i in range(v):
                step(int(i in ones))
            assert -offset % 4 == 3
            step(1)
            assert offset & 1
            step(1)
            if v >= 4 and len(ones) == 2:
                assert offset & 1
        assert len(word) - begin <= v + 2
        return 3 * sum(word[begin:]) - (len(word) - begin)

    step(first)
    while gap % 4:
        standard()
    while gap:
        start, index = len(word), gap
        if pair() == 4 and len(word) == start + 2:
            standard()
            standard()
        else:
            pair()
        assert gap == index - 4
        assert len(word) - start <= 11 + valuation(index // 4)
        assert 3 * sum(word[start:]) - (len(word) - start) <= 10
    while offset:
        if offset % 2 == 0:
            step(0)
        else:
            low = next(x for x in (2, 4, 5) if (x + offset) % 8 in (2, 4, 5))
            high = low + offset
            for _ in range(3):
                word.append(low & 1)
                low, high = move(low), move(high)
            offset = high - low
    return word


def compile_class(h, s, u=1):
    """Return k0,L. Every k>s congruent to k0 mod 2**(h+L-2) works."""
    assert h >= 4 and s >= 1 and u > 0 and u % 8 in (1, 3)
    n, q = pilot(h, s)
    gap = h - 3 + s - q
    offset = -1 - 3 ** (gap - max(s - q, 0)) * n
    word = steering_word(gap, offset, (n + 1) & 1)
    length = len(word)
    assert length <= 3 * (h + s) + 30
    modulus = 1 << length
    x = 0
    inv = pow(3, -1, modulus)
    for e in reversed(word):
        x = ((2 * x - 1) * inv if e else 2 * x) % modulus
    m = ((x * 3 ** (s - q) - n) if s >= q
         else (x - n) * pow(3, s - q, modulus)) % modulus
    assert m & 1
    target = ((m << h) - 5) * pow(u, -1, 1 << (h + length))
    k = int(target % 8 == 3)
    for bit in range(3, h + length):
        if (pow(3, k, 1 << (bit + 1)) - target) >> bit & 1:
            k += 1 << (bit - 2)
    assert (pow(3, k, 1 << (h + length)) - target) % (1 << (h + length)) == 0
    return k, length


def replay(h, s, u, J=0):
    """Check the two physical crests modulo all digits used, independently."""
    k, length = compile_class(h, s, u)
    period = 1 << (h + length - 2)
    if J:
        assert u == 1
        k += period * (((1 - k) * pow(period, -1, 3**J)) % 3**J)
        period *= 3**J
    k += period
    assert k > s
    if J:
        assert pow(2, k, 3 ** (J + 1)) == 2
    bits = 1 << (h + length)
    v = 3**s * (u * pow(3, k - s, bits) % bits)
    assert valuation(v + 5) == h
    x, y = v // 3**s - 1, v - 1
    gap = s
    for _ in range(h + length):
        gap += (y & 1) - (x & 1)
        x, y = move(x), move(y)
    assert gap == 0 and x == y
    return length, k


if __name__ == "__main__":
    count = 0
    for h in range(4, 36):
        for s in range(1, 49):
            for u in (1, 3, 11):
                replay(h, s, u)
                count += 1
    print("verified classes", count)
    for h, s in ((16, 8), (32, 64), (64, 256)):
        length, k = replay(h, s, 1, J=h)
        print("h = J, s, L, k bit length", h, s, length, k.bit_length())
