"""Exact controls for TRIT_WINDOWS.md. Run with python3 -B check_windows.py."""
from collections import defaultdict
from itertools import product
from math import prod
from check_transfer import numerator, require, words
from check_towers import centered


def valuation(x, prime):
    require(x != 0)
    power = 1
    while x % prime == 0:
        power *= prime
        x //= prime
    return power


def phases(n, totals, h):
    data = []
    q = 0
    for j in range(len(totals) + 1):
        i = 2 * j
        period = 3**(n - q)
        d = centered(h * pow(2, -i-2, period), period)
        data.append((q, d))
        if j < len(totals):
            q += totals[j]
    return data


def carries(n, data):
    result = []
    for (_, d), (next_q, next_d) in zip(data, data[1:]):
        period = 3**(n - next_q)
        value, remainder = divmod(4 * next_d - d, period)
        require(remainder == 0 and abs(value) <= 6, data, value)
        result.append(value)
    return tuple(result)


def check_pairs():
    tests = 0
    n, modulus = 9, 3**9
    for bits in product((0, 1), repeat=8):
        totals = [sum(bits[i:i+2]) for i in range(0, 8, 2)]
        for h in (-8, 0, 7, 243, 701):
            data = phases(n, totals, h)
            carries(n, data)

            def mark(vector):
                return sum(
                    h * 3**sum(vector[:j]) * pow(2, -j-1, modulus)
                    for j, bit in enumerate(vector) if bit
                ) % modulus

            for j, g in enumerate(totals):
                if g == 1:
                    i = 2 * j
                    other = bits[:i] + (bits[i+1], bits[i]) + bits[i+2:]
                    q, d = data[j]
                    expected = (bits[i] - bits[i+1]) * d * 3**q
                    require((mark(bits) - mark(other) - expected) % modulus == 0)
                    tests += 1
    return tests


def check_collision():
    cases = [0, 0]
    nonzero = [0, 0]
    n = 8
    for totals in product(range(3), repeat=3):
        if sum(totals) >= n:
            continue
        for start, stop in ((0, 2), (1, 3)):
            s, t = 2 * start, 2 * stop
            for exponent in (-6, 0, 6, 11, 15):
                power = t + 2 - exponent
                branch = int(power < 0)
                for shift in (0, 17):
                    seen = defaultdict(list)
                    for a in range(21):
                        h = shift + a * pow(2, exponent, 3**n)
                        data = phases(n, totals, h)
                        code = carries(n, data)[start:stop]
                        q_s, d_s = data[start]
                        q_t, d_t = data[stop]
                        mod = 3**(n - q_s)
                        for old_a, old_s, old_t in seen[code]:
                            delta, difference = a - old_a, d_t - old_t
                            require(d_s - old_s == (difference << (t - s)))
                            require((pow(2, power, mod) * difference - delta) % mod == 0)
                            if power >= 0:
                                x = difference << power
                                y = x - delta
                            else:
                                x = delta << -power
                                y = x - difference
                            require(y % mod == 0, x, y, mod)
                            require(abs(difference) <= 3**(n - q_t))
                            cases[branch] += 1
                            if x and y:
                                product_height = abs(x * (x - y))
                                denominator = prod(valuation(x * y, prime) for prime in (2, 3))
                                require(product_height * mod <= abs(delta * difference) * denominator)
                                nonzero[branch] += 1
                        seen[code].append((a, d_s, d_t))
    require(min(nonzero) > 0)
    return cases, nonzero


def check_prefix():
    tests = 0
    for n in range(2, 8):
        modulus = 3**n
        for s in range(n, 12):
            for positions in words(n, s):
                whole = numerator(positions, s) * pow(2, -s, modulus)
                d = n // 2
                u = positions[d-1]
                first = numerator(positions[:d], u) * pow(2, -u, modulus)
                small = 3**(n-d)
                rest = tuple(i-u for i in positions[d:])
                tail = numerator(rest, s-u) * pow(2, u-s, small)
                for k in (-7, s, 2*s):
                    a, shift = 17, -31
                    h = shift + a * pow(2, k, modulus)
                    small_h = shift * pow(2, -u, small) + a * pow(2, k-u, small)
                    require((h * (whole - first) - 3**d * small_h * tail) % modulus == 0)
                    tests += 1
    return tests


if __name__ == "__main__":
    print("Mixed phases", check_pairs())
    print("Collisions and nonzero vectors in each case", *check_collision())
    print("Prefix identities", check_prefix())
