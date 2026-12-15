"""Exact finite level laws in PROFILES.md, at s=1, p=2, lambda=1."""


def parity_word(x, n):
    word = 0
    for j in range(n):
        b = x % 2
        word |= b << j
        x = (3 * x + 1) // 2 if b else x // 2
    return word


def check(n):
    m = 6**n
    modulus = 18**n
    start = 4 * 2**n * modulus
    count = [0] * (n + 1)
    profile = [[0] * m for _ in count]
    words = [parity_word(x, n) for x in range(2**n)]
    assert len(set(words)) == 2**n
    seen = set()
    for y in range(start, start + modulus):
        word = words[y % 2**n]
        # Common denominator on inverse level j is 4**(n+j) * 3**(2*n).
        stack = [(y, 0, 3**word.bit_count())]
        while stack:
            x, j, mass = stack.pop()
            assert x not in seen and 24**n <= x <= 5 * 72**n
            seen.add(x)
            count[j] += 1
            w = words[x % 2**n]
            profile[j][w * 3**n + x % 3**n] += mass
            if j < n:
                stack.append((2 * x, j + 1, mass))
                if x % 3 == 2:
                    stack.append(((2 * x - 1) // 3, j + 1, 9 * mass))
    for j, hist in enumerate(profile):
        for u, mass in enumerate(hist):
            w = u // 3**n
            assert mass == 3**(n + w.bit_count()) * 4**j
    print("N =", n, "level sizes", count, "distinct total", len(seen))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    for depth in (2, 3, 4):
        check(depth)
