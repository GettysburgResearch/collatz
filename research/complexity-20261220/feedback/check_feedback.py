"""Finite checks for FOLDED.md and GRAMMAR.md. Run with Python 3.10+."""

from itertools import product


def step(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def iterate(x, n):
    odd = 0
    for _ in range(n):
        odd += x & 1
        x = step(x)
    return x, odd


# A 12-bit shift table keeps the full-size fixture quick.
CHUNK = [(endpoint, odd, 3**odd)
         for endpoint, odd in (iterate(low, 12) for low in range(4096))]


def chunks(x, n):
    odd = 0
    for _ in range(n // 12):
        c, a, factor = CHUNK[x & 4095]
        x = (x >> 12) * factor + c
        odd += a
    x, rest = iterate(x, n % 12)
    return x, odd + rest


def merger(forms):
    """Search dyadic classes for a constant common affine endpoint."""
    queue = [(0, tuple(forms))]
    for depth in range(12):
        next_queue = []
        for low, family in queue:
            if len(set(family)) == 1:
                (power, constant) = family[0]
                return depth, low, power, constant
            for bit in (0, 1):
                new_family = []
                for power, constant in family:
                    start = bit * 3**power + constant
                    new_family.append((power + (start & 1), step(start)))
                next_queue.append((low + (bit << depth), tuple(new_family)))
        queue = next_queue
    raise AssertionError("fixture needs a longer merger")


def solve_congruence(y, power, constant, q):
    modulus = 3 ** (power + q)
    rhs = -1 + 3**q * pow(2, -q, modulus) * (constant + 1)
    target = (rhs * pow(y, -1, modulus)) % modulus
    u = 0 if target % 3 == 1 else 1
    period = 2
    for j in range(2, power + q + 1):
        options = [u + i * period for i in range(3)]
        u, = [v for v in options if pow(2, v, 3**j) == target % 3**j]
        period *= 3
    while u < 80:
        u += period
    assert pow(2, u, modulus) * y % modulus == rhs % modulus
    return u, period


def folded():
    # access high word, access low word, k residue
    cases = ((1, 0, 0), (1, 1, 0), (1, 1, 1), (3, 0, 0))
    centers = ((0, 0), (1, 0), (1, 1))
    count = 0
    for P, R, k0 in cases:
        length = P.bit_length()
        c, s = iterate(R, length)
        M = 2 * 3**(s-1) if s else 1
        B = (c * pow(2, -k0, 3**s)) % 3**s if s else 0
        assert not c or B > 0  # sufficient for these fixtures
        forms = []
        for b, w in centers:
            intercept, odd = iterate(w * 3**s + B, b)
            forms.append((s + odd, intercept))
        D, h0, A, C = merger(forms)

        for y in (1, 2, 5, 7, 11, 13, 17):
            for q in range(max(1, s), 7):
                u, period = solve_congruence(y, A, C, q)
                W, rem = divmod(((y << u) + 1) << q, 3**q)
                assert rem == 0
                W -= 1
                v, rem = divmod(W - C, 3**A)
                assert rem == 0
                h = h0 + (v << D)
                k = h.bit_length() - length
                if k % M == k0 and h >> k == P:
                    break
            else:
                raise AssertionError("failed to find a phase")
            for _ in range(3):
                W = (((y << u) + 1) << q) // 3**q - 1
                v, rem = divmod(W - C, 3**A)
                assert rem == 0
                h = h0 + (v << D)
                k = h.bit_length() - length
                assert k % M == k0 and h >> k == P
                z, rem = divmod((B << k) - c, 3**s)
                assert rem == 0 and 0 <= z < 2**k
                for b, w in centers:
                    x = (((h << b) + w) << (k + length)) + (z << length) + R
                    assert x.bit_length() == 2 * (k + length) + b
                    value = x
                    for i in range(k + length + b + D + q + u):
                        assert value >= y
                        if i == k + length:
                            assert value == 3**s * ((h << b) + w) + B
                        if i == k + length + b + D:
                            assert value == W
                        if i == k + length + b + D + q:
                            assert value == y << u
                        value = step(value)
                    assert value == y
                    count += 1
                u += period
    print(f"Folded ancestors: {count} direct trajectories through their targets")


def inverse(u, bit):
    choices = [j for j in range(1, 7) if (u << j) % 9 in (4, 7)]
    assert len(choices) == 2
    j = choices[bit]
    return ((u << j) - 1) // 3, j


def ancestor(u, bits):
    elapsed = 0
    for bit in bits:
        u, cost = inverse(u, bit)
        elapsed += cost
    return u << (6 * len(bits) - elapsed)


def grammar(k, L):
    a = 4 * k
    r = 6 * a
    m, ell, D = L + 16 * k, 7 * k + 3, 3**a
    mask = (1 << L) - 1
    witnesses = []
    for bits in product(range(2), repeat=k):
        y = ancestor(1 << (k + 3), bits)
        assert (7 << (ell - 3)) < 3**k * y < (1 << ell)
        assert iterate(y, ell) == (1, k)
        assert iterate(y, ell - 2)[0] > 2
        p, c = divmod(y << m, D)
        s = ancestor(c, bits * 4)
        assert 0 < s < (1 << r)
        x = (p << r) + s
        assert iterate(x, r) == (y << m, a)
        assert p >> L > 0
        assert x.bit_length() - L <= 48 * k
        witnesses.append((x, y, p & mask))
    assert len({y for _, y, _ in witnesses}) == 2**k
    assert len({x.bit_length() for x, _, _ in witnesses}) <= 2
    for offset in range(L - 7*k + 1):
        window = {(middle >> offset) & ((1 << (7*k)) - 1)
                  for _, _, middle in witnesses}
        assert len(window) == 2**k

    damaged = 0
    for x, y, middle in witnesses:
        # A single low bit, a single high bit, zeroing the whole middle,
        # and every smaller middle from another valid word.
        decreases = {1, 1 << (middle.bit_length() - 1), middle}
        decreases.update(middle - other for _, _, other in witnesses if other < middle)
        for d in decreases:
            altered = x - (d << r)
            checkpoint, odds = iterate(altered, r)
            assert odds == a and checkpoint == (y << m) - D * d
            residual, j = chunks(-D*d, m)
            assert residual < 0 and j >= 6*k + 1
            Z = 3**j * y + residual
            assert Z > 1 << (ell + 7*k)
            if L <= 200:
                assert iterate(checkpoint, m) == (Z, j)
            else:
                assert chunks(checkpoint, m) == (Z, j)
            damaged += 1
    print(f"Grammar k={k}, L={L}: {len(witnesses)} ancestors, "
          f"{L-7*k+1} distinct-substring checks, {damaged} delayed inputs")


def slack_reader(x, slack, standard):
    """LSB finite-state rule of GRAMMAR §5, reserving the leading one."""
    c = s = 0
    while x > 1:
        y = c + (x & 1) * 3**s
        s += y & 1
        if 3**s > 1 << (slack + 1):
            return False
        c = step(y)
        assert 3*c < 4*3**s
        x >>= 1
    value = c + 3**s
    remaining = slack + 1 - (s if standard else 0)
    while value != 1 and remaining > 0:
        remaining -= 1 + (int(standard) & value)
        value = step(value)
    return remaining >= 0 and value == 1


def slack():
    tests = 0
    for x in range(1, 4096):
        for g in range(11):
            for standard in (False, True):
                y = x
                for _ in range(x.bit_length() + g):
                    if y == 1:
                        break
                    if standard and y & 1:
                        y = 3*y + 1
                    else:
                        y = step(y)
                assert slack_reader(x, g, standard) == (y == 1)
                tests += 1
    print(f"Slack: {tests} reader checks against direct stopping tests")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    folded()
    slack()
    grammar(4, 64)       # replay the entire m-step checkpoint directly
    grammar(4, 24_000)   # full-length interior, verify via signed shift
