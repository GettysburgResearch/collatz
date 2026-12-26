"""Exact finite checks for SparseMerger.md. Python 3.10+ standard library.

The finite paths use the actual 29- and 145-step words. To keep the exponents
small enough to run, the terminal is a power of two times a small explicitly
checked integer. The paper's asymptotic schedules instead end at pure powers.
No test here proves the theorem on infinitely many inputs.
"""

from functools import lru_cache
from math import gcd, lcm

V = ("1100111100", "1010011101")
D = tuple(v + "0" + "1" * 12 + "0" * 6 for v in V)
C = "1" * 115 + "00" + D[0][1:]
W = D + (C,)
F = "110100"
K, KC, Q, QC = 29, 145, 18, 132
DET = QC * K - Q * KC
M3 = 3**QC


def check(ok, label):
    if not ok:
        raise AssertionError(label)


def horizon(n):
    # floor(n^(3/5)), by exact integer comparisons
    lo, hi = 0, n + 1
    while hi > lo + 1:
        mid = (lo + hi) // 2
        if mid ** 5 <= n ** 3:
            lo = mid
        else:
            hi = mid
    return lo


def step(x):
    return (3 * x + 1) >> 1 if x & 1 else x >> 1


def trace(x, steps):
    bits = []
    for _ in range(steps):
        bits.append(str(x & 1))
        x = step(x)
    return "".join(bits), x


@lru_cache(None)
def inverse_word(w):
    a = 1
    b = 0
    for i, bit in enumerate(w):
        if bit == "1":
            a *= 3
            b = 3 * b + (1 << i)
    m = 1 << len(w)
    return (-b * pow(a, -1, m)) % m


U = tuple(inverse_word(w) for w in W)
END = tuple(trace(u, len(w))[1] for u, w in zip(U, W))


def check_words():
    check(trace(595, 10) == (V[0], 425), "ten-step word 0")
    check(trace(593, 10) == (V[1], 425), "ten-step word 1")
    check(U[:2] == (88569427, 88569425), "lifted representatives")
    check(END[:2] == (63914084, 63914084), "equal endpoints")
    check((END[2] - END[0]) % (3**Q) == 0, "computation endpoint class")
    check((DET, gcd(4 * 3**17, KC)) == (1218, 1), "determinant and period")
    check(all(F[:j] != F[-j:] for j in range(1, len(F))), "marker border")
    check(2 * 3**Q > 2**K > 3**Q, "drain multiplier")
    check(3**QC > 2 ** (KC + 64), "growth")
    for i, w in enumerate(W):
        q = w.count("1")
        check(q == (Q if i < 2 else QC), "word count")
        check(len(w) == (K if i < 2 else KC), "word length")
        for h in (0, 1, 2, 17, 2**153 + 1):
            check(trace(U[i] + (h << len(w)), len(w)) ==
                  (w, END[i] + 3**q * h), "ordinary lift")
        for tail in W + ("0" * KC,):
            pair = w + tail
            check(F not in pair, "forbidden marker")
            for shift in range(1, len(w)):
                for z in W:
                    part = pair[shift:shift + len(z)]
                    check(part != z[:len(part)], "interior or partial start")
    print("ordinary words: lifts, endpoints, 12 boundaries, markers, interior starts passed")


def scaled_log_interval(z, bits):
    # ln(z) = 2 sum_{j>=0} 1 / ((2j+1) a^(2j+1)), a=3 or 2.
    # Each downward rounding costs <1 unit at scale 2^bits.
    a = {2: 3, 3: 2}[z]
    d = a
    s = 0
    num = 1 << (bits + 1)
    n = bits // 2 + 4
    for j in range(n):
        s += num // (d * (2 * j + 1))
        d *= a * a
    check(2 * num < d, "geometric tail bound")
    return s, s + n + 1


def resonance(R):
    n = 128 * R
    m = 3 * n // 2
    scale = 3 ** (n // 2) * lcm(*range(1, m + 1))
    coeffs = [1]
    for _ in range(n):
        out = [0] * (len(coeffs) + 3)
        for i, v in enumerate(coeffs):
            out[i] -= 24 * v
            out[i + 1] += 26 * v
            out[i + 2] -= 9 * v
            out[i + 3] += v
        coeffs = out
    check(coeffs[m] > 0, "positive central coefficient")
    antiderivative = []
    for x in (2, 3, 4):
        acc = 0
        for i, v in enumerate(coeffs):
            j = i - m
            if not j:
                continue
            top, bottom = scale * v, j
            if j > 0:
                top *= x**j
            else:
                bottom *= x**(-j)
            q, r = divmod(top, bottom)
            check(r == 0, "integral denominator clearing")
            acc += q
        antiderivative.append(acc)
    b23 = antiderivative[0] - antiderivative[1]
    b34 = antiderivative[1] - antiderivative[2]
    q, h = DET * (b23 + b34), DET * (2 * b23 + b34)
    check(2 ** (64 * R) <= min(q, h) <= max(q, h) <= 2 ** (1280 * R), "sizes")
    bits = max(q, h).bit_length() + 5 * R + 48
    l2, u2 = scaled_log_interval(2, bits)
    l3, u3 = scaled_log_interval(3, bits)
    lower, upper = q * l3 - h * u2, q * u3 - h * l2
    abs_bound = max(abs(lower), abs(upper))
    check(abs_bound < 1 << (bits - 5 * R), "power approximation")
    # A sample multiple of the determinant for B-R.
    B = R + 3 * DET
    a, r1 = divmod(K * q - Q * (h + B - R), DET)
    s, r2 = divmod(QC * (h + B - R) - KC * q, DET)
    check(r1 == r2 == 0 and min(a, s) > 0, "switch dates")
    check((QC * a + Q * s, KC * a + K * s) == (q, h + B - R), "switch equations")
    print(f"resonance R={R}, Q bits={q.bit_length()}, H bits={h.bit_length()}, "
          f"certified |Q ln3 - H ln2| < 2^-{bits - abs_bound.bit_length()}")


def center(Z, num_c, num_d):
    # Floor of Z G^num_c g^num_d (both exponents may have either sign).
    q, k = QC * num_c + Q * num_d, KC * num_c + K * num_d
    return (Z * 3**max(q, 0) << max(-k, 0)) // (3**max(-q, 0) << max(k, 0))


def terminal(P, s):
    for R in range(4700 * P, 4700 * P + 5000):
        small = END[0] * pow(2, -R, 3**Q) % (3**Q)
        Z = small << R
        n = center(Z, -P, -s).bit_length()
        if n % KC == K - 1 and KC * P + K * 140 * P <= n < KC * P + K * s:
            y = small
            for _ in range(10000):
                if y == 1:
                    return Z, R, small, n
                y = step(y)
    raise AssertionError("no finite alignment")


def finite_launch(P):
    """Finite instance of the swap lemma with finite tape payloads."""
    s = 210 * P
    Z, R, small, N = terminal(P, s)
    no_end = N // KC + 3
    # Labels (type, date or remaining words, payload). Zero payload at a C
    # word means continue beyond the deadline. Others switch at date P.
    messages = (0, 17, 18, 19, 257, 0b10110100110101)
    initial = [(2, 0, u) for u in messages]

    def successor(label):
        i, j, u = label
        if i == 2:
            if u and j + 1 == P:
                return (0, s, u)
            return (2, j + 1, u)
        if j == 1:
            check(u == 0, "drain empty")
            return None
        return (u & 1, j - 1, u >> 1)

    def future(label, length):
        # Here a bounded trace builds the short predetermined type stream.
        bits = ""
        while len(bits) < length:
            if label is None:
                bits += "0" * (length - len(bits))
            else:
                bits += W[label[0]]
                label = successor(label)
        return bits[:length]

    labels = {}
    pairs = {}
    next_label = {}
    for first in initial:
        label = first
        while label is not None and label not in labels:
            i, j, u = label
            A = center(Z, j-P, -s) if i == 2 else center(Z, 0, -j)
            S = A.bit_length()
            L = 2 * horizon(S)
            check(L > 2 * KC, "lookahead length")
            short = future(label, L)
            word = short + F
            record = (u << 20) + (j << 2) + i
            check(record < 1 << (2 * L), "description fits")
            residue = inverse_word(word) + (record << (L + len(F)))
            two = 1 << (3 * L + len(F))
            modulus = M3 * two
            residue += two * ((END[2] - residue) * pow(two, -1, M3) % M3)
            x = A + (residue - A) % modulus
            if A >= (3 << (S - 2)) and x > A:
                x -= modulus
            check(x.bit_length() == S and abs(x-A) < modulus, "inward encoding")
            check(trace(x, len(word))[0] == word, "ordinary lookahead")
            labels[label] = x
            if i == 2 and j == no_end:
                break
            nxt = successor(label)
            next_label[label] = nxt
            label = nxt

    check(len(labels) == len(set(labels.values())), "start injectivity")
    for label, nxt in next_label.items():
        i = label[0]
        x = labels[label]
        y = Z if nxt is None else labels[nxt]
        q = W[i].count("1")
        d, r = divmod(y - END[i], 3**q)
        check(r == 0, "ordinary odd inverse")
        partner = U[i] + (d << len(W[i]))
        S = x.bit_length()
        L = 2 * horizon(S)
        check(partner > 0 and (partner - x) % (1 << L) == 0, "shared low bits")
        check(abs(partner - x) < 1 << (S // 2), "small global adjustment")
        check(x != partner and x not in pairs and partner not in pairs, "disjoint swaps")
        pairs[x], pairs[partner] = partner, x

    def modified(x):
        return step(pairs.get(x, x))

    check(all(x & 1 and pairs[pairs[x]] == x for x in pairs), "odd involution")
    for label, nxt in next_label.items():
        i = label[0]
        x = labels[label]
        for j, digit in enumerate(W[i]):
            if j:
                check(x not in pairs, "no edit inside ordinary word")
            check(x & 1 == int(digit), "full ordinary word")
            x = modified(x)
        check(x == (Z if nxt is None else labels[nxt]), "exact edge")
    for first in initial:
        X = labels[first]
        check(X.bit_length() == N, "launch bit length")
        x, hit, ordinary = X, False, X
        deadline_horizon = horizon(N)
        for j in range(N):
            if j < deadline_horizon:
                check(x % 2 == ordinary % 2, "parity agreement on the launch")
                ordinary = step(ordinary)
            x = modified(x)
            hit |= x < X
        check(hit == bool(first[-1]), "descent decision")
        check(x % 2 == int(not first[-1]), "parity decision")
    x = Z
    for _ in range(R + 10000):
        if x == 1:
            break
        x = modified(x)
    check(x == 1, "terminal reaches 1")
    print(f"finite P={P}, N={N}, R={R}, terminal multiplier={small}, "
          f"{len(next_label)} swaps, {len(initial)} deadline checks passed")


def first_entry_example():
    def records(choices):
        out = {}
        for x in range(1, 4):
            time = 0
            while x < 6:
                x = choices[x]
                time += 1
            out[x] = min(time, out.get(x, time))
        return out
    a = records([0, 4, 5, 6, 6, 7])
    b = records([0, 4, 5, 7, 6, 7])
    check((a, b) == ({6: 1, 7: 2}, {6: 2, 7: 1}), "changed minima")
    check(len(set(a.items()) ^ set(b.items())) == 4, "pair sets")
    print("first-entry example: two changed minima and four changed pairs")


if __name__ == "__main__":
    check_words()
    for R in (1, 2, 3, 5):
        resonance(R)
    for P in (1, 2, 4):
        finite_launch(P)
    first_entry_example()
