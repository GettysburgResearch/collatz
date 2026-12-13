"""Finite arithmetic checks for the shared-input estimates. Python 3.11+."""

from itertools import combinations


def check(condition):
    if not condition:
        raise AssertionError("arithmetic check failed")


def valuation(number):
    if not number:
        raise ValueError("infinite valuation")
    return (number & -number).bit_length() - 1


def path(x, n):
    """Rows (state, count, affine numerator, parity), before each departure."""
    q = carry = 0
    initial = x
    for t in range(n + 1):
        check((x << t) == 3**q * initial + carry)
        e = x & 1
        yield x, q, carry, e
        carry = 3**e * carry + (e << t)
        q += e
        x = (3**e * x + e) // 2


def decoder(prefix, a, c, t, p, q, r, error_floor):
    """Recover the raw X digits [t-v,t-v+r). No input from the suffix."""
    coefficient = 3**q * a - 3**p
    v = valuation(coefficient)
    j = t - v
    check(j >= 0 and prefix < 2**j)
    diff = (-coefficient * prefix - 3**q * c) % 2**t
    diff += error_floor << t
    check((coefficient * prefix + 3**q * c + diff) % 2**t == 0)
    constant = (coefficient * prefix + 3**q * c + diff) >> t
    return (-constant * pow(coefficient >> v, -1, 1 << r)) % (1 << r)


def check_decoding():
    tested = beyond = negative = 0
    n = 10
    for a, c in [(3, 1), (9, -4), (81, 7), (257, 0), (5, -7), (-3, 8)]:
        for x in range(2**n):
            left = list(path(x, n))
            right = list(path(a * x + c, n))
            for t in range(1, n):
                u, p, b, _ = left[t]
                w, q, d, _ = right[t]
                k = a * 3**q - 3**p
                if not k or valuation(k) > t:
                    continue
                v = valuation(k)
                j = t - v
                for r in range(1, n - t + 1):
                    if (u - w) % (1 << r):
                        break
                    predicted = decoder(x % (1 << j), a, c, t, p, q, r,
                                        (d - b) >> t)
                    check(predicted == (x >> j) % (1 << r))
                    tested += 1
                    beyond += r > v
                    negative += d < b
    check(beyond > 0 and negative > 0)
    return tested, beyond, negative


def check_common_tape():
    """Exact orthogonality at every tested gap, including slope equality."""
    count = 0
    for m in range(1, 10):
        for d in (1, 2, 3, 5, 7, 24 * m):
            for x in (1, 2, 3, 7, 27, 41, 121, 2**m - 1):
                words = []
                for z in range(2**m, 2**(m + 1)):
                    rows = []
                    for offset in (1, x):
                        y, q, _, _ = list(path(offset, d))[-1]
                        value = 3**q * z + y
                        rows.append([e for *_, e in path(value, m - 1)])
                    words.append(tuple(b - a for a, b in zip(*rows)))
                hamming = sum(sum(abs(e) for e in row) for row in words)
                square = sum(sum(row)**2 for row in words)
                check(hamming == square)
                for i, j in combinations(range(m), 2):
                    check(sum(row[i] * row[j] for row in words) == 0)
                count += 1
    return count


if __name__ == "__main__":
    tested, beyond, negative = check_decoding()
    print("decoder", tested, "longer than valuation", beyond,
          "negative carry differences", negative)
    print("common-tape laws", check_common_tape())
