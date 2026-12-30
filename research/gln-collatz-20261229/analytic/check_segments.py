"""Check the finite arithmetic in Segments. Run with Python 3.11 or later."""

from collections import Counter
from fractions import Fraction


def run_odd_steps(x, h):
    """Return shortcut clock, state and integer intercept numerator."""
    t = seen = b = 0
    while seen < h or x.numerator % 2 == 0:
        bit = x.numerator % 2
        x = (3**bit * x + bit) / 2
        b = 3**bit * b + (bit << t)
        t += 1
        seen += bit
    return t, x, b


def test_parameters(m, h, r):
    d = m + h
    lower, upper, q = 3**m, 3**h, 3**d
    period = 2 * lower // 3
    jump = (pow(2, period, q) - 1) // lower
    assert jump % 3
    e_map = {}
    visible = exceptional = 0
    p = 1
    strides = {}
    for _ in range(2 * q // 3):
        y, z = divmod(p, lower)
        assert 0 < z < lower
        assert ((y + jump * z) % upper) * lower + z == p * pow(2, period, q) % q
        e = z % (1 << r)
        if y == 0:
            strides.setdefault(e, Counter())[jump * z % upper] += 1
        for j in (0, 1, 5):
            x = Fraction(p, q) + j
            t, state, b = run_odd_steps(x, h)
            assert state.denominator == lower
            assert state.numerator % lower == pow(2, -t, lower) * z % lower
            integer_part = (y + j * upper + b) >> t
            assert state == integer_part + Fraction(pow(2, -t, lower) * z % lower, lower)
            label = None if t >= r else (t, integer_part, p % 2)
            key = e, y, j
            assert e_map.setdefault(key, label) == label
            if t >= r:
                exceptional += 1
            else:
                visible += 1
        p = p * 2 % q
    assert p == 1
    for counts in strides.values():
        vals = [counts[u] for u in range(upper) if u % 3]
        assert max(vals) - min(vals) <= 1
    return visible, exceptional


def finite_start_discrepancy():
    """Compare every short start to the full-period joint label law."""
    m, h = 4, 2
    q = 3**(m + h)
    length = 2 * q // 3
    p = 1
    labels = []
    for _ in range(length):
        t, state, _ = run_odd_steps(Fraction(p, q), h)
        labels.append((p % (3**m), t, state, p % 2))
        p = 2 * p % q
    full = Counter(labels)
    for width in (54, 162, 324):
        numerators = []
        for i in range(length):
            part = Counter((labels + labels)[i:i + width])
            numerators.append(sum(abs(length * part[k] - width * v)
                                  for k, v in full.items()))
        print("finite max TV", width, Fraction(max(numerators), 2 * length * width))


if __name__ == "__main__":
    for setup in [(3, 1, 3), (5, 1, 4), (5, 2, 5), (6, 2, 6), (7, 2, 6)]:
        print("parameters, visible and exceptional", setup, test_parameters(*setup))
    finite_start_discrepancy()
