"""Exhaust the arithmetic queries in TRACE.md on small genuine and false pairs.

For speed this checks the M queries directly. The separate reduce_margin.py
test exercises their translation to ordinary unpadded descent.
"""
from reduce_margin import step


def forward(x, t):
    q = 0
    for _ in range(t):
        q += x % 2
        x = step(x)
    return q, x


def probe(x, t, c, y, length, target, base):
    # Use the exact prefix x, even when its high bits are not zero.
    mod = 1 << length
    u = ((target-y)*pow(3, -c, mod)) % mod
    z = x + (u << t)
    # The initial t steps cannot trigger. Check the remaining inequality
    # with exact integers. For base use slack gamma-1.
    cnt, z = forward(z, t)
    left = 3**cnt
    right = 3**(c+int(base))
    for i in range(1, length+1):
        if z % 2:
            left *= 3
        z = step(z)
        if (left << (length-i+int(base))) < right:
            return True
    return False


def verify(x, t, c, y):
    if c and y % 3 == 0:
        return False, False
    k = t+x.bit_length()+y.bit_length()+10
    length = 16*k*k
    if not probe(x, t, c, y, length, 0, True):
        return False, False
    for j in range(6*k):
        if probe(x, t, c, y, length, 1 << j, False):
            return False, True
    return True, False


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    # Fast equivalent evaluation for exhaustive testing. Only the first probe
    # can accept a false pair. Simulate its rational residue and the single
    # promised rejecting probe in these cases, checking real lifts below.
    cases = fakes = 0
    examples = []
    for t in range(1, 8):
        for x in range(1, 1 << min(5, t+1)):
            q, z = forward(x, t)
            for c in range(t+1):
                for y in range(1, 129):
                    cases += 1
                    if c < q or (c and y % 3 == 0):
                        assert (q, z) != (c, y)
                        continue
                    e = c-q
                    m = 3**e
                    d = m*z-y
                    if d == 0:
                        assert (q, z) == (c, y)
                        continue
                    assert (q, z) != (c, y)
                    if d > 0:
                        continue
                    cnt, num = 0, d
                    for r in range(1, 256):
                        if num % 2:
                            cnt += 1
                            num = (3*num+m)//2
                        else:
                            num //= 2
                        if cnt > e or num == 0:
                            break
                    assert cnt > e or num == 0
                    if not num:
                        fakes += 1
                        assert cnt == e
                        j = r-1
                        assert j < 6*(t+x.bit_length()+y.bit_length()+10)
                        shifted = d+(1 << j)
                        grade = 0
                        for _ in range(j):
                            grade += shifted % 2
                            shifted = (3*shifted+m)//2 if shifted % 2 else shifted//2
                        assert shifted == 0 and grade == e-1
                        if len(examples) < 8:
                            examples.append((x, t, c, y, j))
    for x, t, c, y, j in examples:
        k = t+x.bit_length()+y.bit_length()+10
        h = 16*k*k
        assert probe(x, t, c, y, h, 0, True)
        assert probe(x, t, c, y, h, 1 << j, False)
    for x, t in ((1, 1), (7, 4), (10, 3), (31, 8)):
        c, y = forward(x, t)
        assert verify(x, t, c, y) == (True, False)
    assert fakes and examples
    print("Pairs checked algebraically:", cases, "spurious zero fits:", fakes)
    print("Positive-lift witness replays:", len(examples), "plus 4 complete true lists")
