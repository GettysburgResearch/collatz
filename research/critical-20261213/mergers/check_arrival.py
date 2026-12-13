"""Verify a single witness for TARGET. Run with assertions enabled.

Every label is (value, adjusted odd count). Reducing low bits in
advance is unnecessary. The table below only batches exact shortcuts.
"""

from pathlib import Path


def iterate(z, n):
    k = 0
    for _ in range(n):
        if z % 2:
            z = 3 * z + 1
            k += 1
        z //= 2
    return z, k


def main():
    H = 15
    radius = 2**H
    n = 2394
    x = int(Path(__file__).with_name("center.txt").read_text())
    assert x % radius == 27 and x - radius > 2**n
    # All values before time n are > 1, even if every step halves.
    assert 3**0 * x + radius < 3*x - radius  # intervals disjoint
    arms = (H + 1) * (2*radius + 1)
    print("Starts", arms, "digits of center", len(str(x)))

    # T^w(2^w q + a) = 3^k q + T^w(a), where k depends only on a.
    w = 14
    assert n % w == 0
    mod = 2**w
    table = [iterate(a, w) for a in range(mod)]
    powers = [3**k for k in range(w + 1)]

    def advance(z, h):
        last, k = table[z & (mod-1)]
        return powers[k] * (z >> w) + last, h + k

    labels = {advance(z, h) for h in range(H+1)
              for z in range(3**h*x-radius, 3**h*x+radius+1)}
    for t in range(w, n+1, w):
        if t in (w, 70, 280, 700, 1400, n):
            print("Shortcuts", t, "distinct labels", len(labels))
        if t == n:
            break
        labels = {advance(z, k) for z, k in labels}

    assert len(labels) == 1
    z, k = labels.pop()
    assert (z, k) == iterate(x, n) and k == 1226
    assert z > 1
    h = n + k
    while z != 1 and h <= 18364:
        if z % 2:
            z = 3*z + 1
            k += 1
        else:
            z //= 2
        h += 1
    assert z == 1 and h == 18364
    print("For center x, ordinary first arrival", h, "odd departures", k)
    print("For each interval about 3^j x subtract j from both numbers.")


if __name__ == "__main__":
    assert __debug__
    main()
