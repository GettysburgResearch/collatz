"""Finite prefix and inverse cell tests."""
from fractions import Fraction
from math import comb


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def prefix_class(A, N, l, w, d, b):
    # Determine the affine branch and verify the full image of a CRT class.
    x, q, c = w, 0, 0
    for i in range(l):
        bit = x % 2
        q += bit
        c = 3 ** bit * c + bit * 2 ** i
        x = step(x)
    stride = d * 2 ** l
    lo, hi = A, A + N
    c0 = w + 2 ** l * ((b - w) * pow(2 ** l, -1, d) % d)
    assert c0 % d == b and c0 % 2 ** l == w
    assert (3 ** q * c0 + c) % (2 ** l) == 0
    y0 = (3 ** q * c0 + c) // (2 ** l)
    lower = Fraction(3 ** q * A + c, 2 ** l)
    upper = Fraction(3 ** q * (A + N) + c, 2 ** l)
    residues = range(lo + (c0 - lo) % stride, hi, stride)
    image = []
    for start in residues:
        x = start
        for _ in range(l):
            x = step(x)
        assert 2 ** l * x == 3 ** q * start + c
        image.append(x)
    if image:
        st = 3 ** q * d
        assert image == list(range(image[0], image[-1] + st, st))
        assert (image[0] - y0) % st == 0
        assert image[0] - st < lower <= image[0]
        assert image[-1] < upper <= image[-1] + st
    return q, len(image)


def inverse_cells(target, t):
    # The integer relation avoids real rounding in every check.
    layer = [(target, 0)]
    for s in range(1, t + 1):
        new = []
        for x, j in layer:
            assert 11 * s > 20 * j
            new.append((2 * x, j))
            if x % 3 == 2 and 11 * s > 20 * (j + 1):
                new.append(((2 * x - 1) // 3, j + 1))
        layer = new
    return layer


def verify(target, t):
    roots = inverse_cells(target, t)
    if target <= 2:
        e = 4 if target == 1 else 3
        subset = {(x, j + 1) for x, j in inverse_cells(5, t - e)}
        assert subset <= set(roots)
    else:
        subset = roots
    for x, j in subset:
        k = 0
        for _ in range(t):
            assert x != target
            k += x % 2
            x = step(x)
        assert (x, k) == (target, j)
    return len(roots), len(subset)


def main():
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    classes = inputs = 0
    for A in (1, 103, 10 ** 24 + 25):
        for l in range(1, 8):
            counts = [0] * (l + 1)
            for w in range(2 ** l):
                for d in (1, 3, 5, 9, 15):
                    for b in range(d):
                        j, n = prefix_class(A, 1024, l, w, d, b)
                        inputs += n
                        classes += 1
                        counts[j] += d == 1
            assert counts == [comb(l, j) for j in range(l + 1)]
    print("Prefix classes and tested inputs", classes, inputs)
    print("Strict counts and guaranteed first-hit subset sizes at t=29",
          {y: verify(y, 29) for y in (1, 2, 5, 7, 49, 1024)})


if __name__ == "__main__":
    main()
