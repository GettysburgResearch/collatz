"""Finite diagnostics for REVERSAL.md. No search for unknown cycles."""
from fractions import Fraction as Q
from itertools import permutations, product
from math import gcd

if not __debug__:
    raise RuntimeError("This finite check requires assertions enabled.")


def word_data(bits):
    intercept = 0
    for j, u in enumerate(bits):
        intercept = 3**u * intercept + u * 2**j
    return sum(bits), intercept


def width(r, z):
    return (3**r - 2**r) * (2**z - 1)


def weight(r, z):
    return Q(width(r, z), 3**r * 2**(r + z))


def check_words():
    total = 0
    options = {}
    for length in range(2, 14):
        data = [set() for _ in range(length + 1)]
        for bits in product((0, 1), repeat=length):
            r, value = word_data(bits)
            data[r].add(value)
            total += 1
        for r in range(1, length):
            z = length - r
            assert min(data[r]) == 3**r - 2**r
            assert max(data[r]) - min(data[r]) == width(r, z)
            assert weight(r, z) <= Q(z, 12)
            if width(r, z) >= 3**(r + 1) + 2**(length + 2):
                options.setdefault(length, []).append(r)
                assert r >= 4 and z >= 3
                assert Q(z, 12) - weight(r, z) >= Q(3, 16)
    assert min(options) == 9 and options[9] == [5, 6]
    # A local sign change with R=1, G=2. Only the indicated gap
    # divisibilities are checked, with no assertion of periodicity.
    w = (1, 1, 0, 0, 1, 0, 1, 1, 0)
    v = (0, 0, 0, 0, 1, 1, 1, 1, 1)
    assert word_data(w) == (5, 599)
    assert word_data(v) == (5, 3376)
    assert 3**5 * 3 + 599 - 3376 == 2**9 * (-4)
    return total


def check_orders():
    count = 0
    for m in range(2, 8):
        for shift in range(1, m):
            if gcd(shift, m) != 1:
                continue
            for values in permutations(range(m)):
                for flip in (1, -1):
                    if flip == -1 and m % 2 == 0:
                        continue
                    assert any((values[j] - values[k]) * flip *
                               (values[(j + shift) % m] - values[(k + shift) % m]) < 0
                               for j in range(m) for k in range(j))
                    count += 1
                if m % 2 == 0 and m > 2:
                    assert any((values[j] - values[k]) *
                               (values[(j + shift) % m] - values[(k + shift) % m]) < 0
                               for j in range(m) for k in range(j) if (j - k) % 2 == 0)
                    count += 1
    return count


def potential(a, b):
    a, b = abs(a), abs(b)
    assert a or b
    return Q(a, b) if a <= b else 2 - Q(b, a)


def check_variation():
    count = 0
    for r, z in product(range(1, 7), repeat=2):
        for prior, later in product(range(3), repeat=2):
            inactive = 3**prior * 2**(r + z + later)
            bound = weight(r, z) / (3**prior * 2**later)
            for direction in (-1, 1):
                change = direction * Q(width(r, z), 3**r)
                assert abs(change) / inactive == bound
                for start in (-2 * inactive, -1, 1, 2 * inactive):
                    for fraction in (Q(0), Q(1, 3), Q(1, 2), Q(1)):
                        end = start + fraction * change
                        diff = potential(end, inactive) - potential(start, inactive)
                        assert abs(diff) <= fraction * bound
                        assert potential(end, inactive) + potential(inactive, end) == 2
                        count += 1
    assert potential(0, 1) == 0 and potential(1, 0) == 2
    assert 12 * (4 + 2 * Q(3, 16)) == Q(105, 2)
    assert 12 * (Q(144, 13) + 3 * Q(3, 16)) == Q(7263, 52)
    return count


def check_neighbor_weights():
    count = 0
    for size in range(3, 10):
        for axes in product("ABC", repeat=size):
            if len(set(axes)) < 3 or any(axes[i] == axes[i-1] for i in range(size)):
                continue
            for i, axis in enumerate(axes):
                total = 0
                for other in sorted(set("ABC") - {axis}):
                    prior = next(h for h in range(size) if axes[(i-1-h) % size] == other)
                    later = next(h for h in range(size) if axes[(i+1+h) % size] == other)
                    # Largest possible weight for this run pattern: each
                    # intervening run has at least one odd and two steps.
                    total += Q(1, 3**prior * 4**later)
                assert total <= Q(13, 12)
                if axes[i-1] != axes[(i+1) % size]:
                    assert total <= Q(7, 12)
                count += 1
    return count


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions are required. Please run Python without -O.")
    print("Checked", check_words(), "words,", check_orders(), "orders,",
          check_variation(), "fractional displacements and",
          check_neighbor_weights(), "cyclic neighborhoods.")
