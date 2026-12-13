"""Replay signed 2-adic examples for the finite potential classification."""


def require(p):
    if not p:
        raise ArithmeticError("invalid signed orbit certificate")


def signed(n, d, period, ones, bottom, width):
    """Shortcut cycle through -n/d. Every listed odd date must avoid 1**width."""
    first = n
    dates = []
    qs = 0
    for _ in range(period):
        require(n > 0 and n not in dates)
        dates.append(n)
        if n % 2:
            qs += 1
            # For k = bottom + width, ..., test the high 'width' bits
            # of (-n/d) mod 2**k. Once n < 2**k, their fraction is
            # less than (n * 2**(-k) mod d) / d.
            k = bottom + width
            while (1 << k) <= n:
                r = (-n * pow(d, -1, 1 << k)) % (1 << k)
                require((r >> (k - width)) != (1 << width) - 1)
                k += 1
            u = n * pow(2, -k, d) % d
            tested = set()
            while u not in tested:
                require(0 < u and (u << width) < ((1 << width) - 1) * d)
                tested.add(u)
                u = (u * pow(2, -1, d)) % d
            n = (3 * n - d) // 2
        else:
            n //= 2
    require(n == first and qs == ones and 3**qs > 2**period)
    print("denominator", d, "period", period, "odd", qs, "magnitudes", dates)


def check_middle_bit():
    def allowed(n):
        return n & (n >> 1) == 0

    middle = set()
    for x in range(32):
        for u in range(3):
            for v in range(3):
                y = (3 * x + u) % 32
                z = (3 * y + v) % 32
                if all(map(allowed, (x, y, z))):
                    middle.add(y)
    require(not any(i & 8 for i in middle))
    print("middle words with no adjacent ones", sorted(middle))


if __name__ == "__main__":
    signed(29, 11, 4, 3, 0, 4)
    signed(2743, 23, 19, 12, 10, 3)
    check_middle_bit()
