"""Integer checks on Torsion. Measures include only odd residues."""
from itertools import product


def push(vec, i):
    n = 2 * len(vec)
    result = [0] * len(vec)
    for x, a in enumerate(vec):
        result[((3 * (2 * x + 1) + 2**i) % n) // 2] += a
    return result


def plus(u, v):
    return [x + y for x, y in zip(u, v)]


def minus(u, v):
    return [x - y for x, y in zip(u, v)]


def high(v):
    # Twice Delta to stay integral.
    return minus(v, v[len(v) // 2:] + v[:len(v) // 2])


def check():
    for l in range(1, 10):
        n = 1 << l
        actual = [0] * (n // 2)
        computed = [0] * (n // 2)
        for w in range(n):
            mass = 1 + (w * w + 7 * w) % 31
            omega = w if w % 2 else 3 * w + 1
            computed[(omega % n) // 2] += mass
            for bits in product((0, 1), repeat=l):
                y = w
                for i, b in enumerate(bits):
                    y = 3**b * y + (b << i)
                if y % 2:
                    actual[(y % n) // 2] += mass
        for i in range(1, l):
            computed = plus(computed, push(computed, i))
            if i == 1:
                nu = computed[:]
        assert computed == actual
        if l >= 4:
            v = high(actual)
            for i in reversed(range(2, l)):
                alt, term = [0] * len(v), v[:]
                for _ in range(2**(l - 3)):
                    alt = plus(alt, term)
                    term = [-x for x in push(term, i)]
                assert term == [-x for x in v]
                assert not any(x % 2 for x in alt)
                v = [x // 2 for x in alt]
            assert v == high(nu)
    print("All exterior words, incidence matrices and exact inverses through depth 9")


if __name__ == "__main__":
    check()
