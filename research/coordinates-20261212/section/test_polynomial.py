"""Check (2)-(3) and the slope and waiting rules in POLYNOMIAL.md."""
from itertools import product

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def mark(t, x):
    count = 0
    for _ in range(t):
        e = x & 1
        count += e
        x = (3**e * x + e) // 2
    return x, count


def order(x):
    assert x
    return (abs(x) & -abs(x)).bit_length() - 1


def test_polynomial():
    probes = [
        (lambda x: x, lambda x: 1),
        (lambda x: x*x, lambda x: 2*x),
        (lambda x: x**3, lambda x: 3*x*x),
        (lambda x: -6*x**3+4*x*x-x+8, lambda x: -18*x*x+8*x-1),
    ]
    tested = 0
    for t in range(3, 9):
        for x in range(1, 2**t):
            u, q = mark(t, x)
            for poly, derivative in probes:
                value = derivative(x)
                if not value or order(value) >= t:
                    continue
                s = order(value)
                modulus = 1 << (t-s)
                base, g = mark(t+s, poly(x))
                a = (value // (1 << s) * pow(3, g-q, modulus)) % modulus
                assert a % 2
                b = (base-a*u) % modulus
                for z in (0, 1, 2, 3, 7, 18, -2):
                    y = x + (1 << t)*z
                    state, grade = mark(t, y)
                    out, count = mark(t+s, poly(y))
                    assert order(derivative(y)) == s
                    assert (q, g) == (grade, count)
                    assert (out-a*state-b) % modulus == 0
                    new = pow(3, g-q+(out & 1)-(state & 1), modulus)
                    assert (new*(derivative(y) >> s) -
                            a*pow(3, (out & 1)-(state & 1), modulus)) % modulus == 0
                    tested += 1
    return tested


def test_wait():
    tested = 0
    for l in range(1, 8):
        n = 2**l
        assert sorted(sum((mark(j, x)[0] % 2) << j for j in range(l))
                      for x in range(n)) == list(range(n))
        for a, b in product(range(1, n, 2), (0, 1, 2, 5, 11)):
            v = l if a == 1 else order(a-1)
            hits = [x for x in range(n) if (a*x+b-x) % n == 0]
            if hits:
                assert hits == list(range(hits[0] % (1 << (l-v)), n, 1 << (l-v)))
            tested += 1
    return tested


if __name__ == "__main__":
    print("Polynomial lifts", test_polynomial(), "waiting classes", test_wait())
