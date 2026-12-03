"""Integer controls for the support bound on mixed rank differences."""
from fractions import Fraction
from itertools import accumulate, combinations_with_replacement, product
from math import gcd


def require(ok, label):
    if not ok:
        raise AssertionError(label)


def shift(data, a, q, lag, repetitions=1):
    p = len(data)
    h = lag * a % q
    return [
        data[(i + lag * repetitions) % p]
        * (1 << ((i * a % q + repetitions * h) // q))
        for i in range(p)
    ]


def difference(data, a, q, lags, powers=None):
    for lag, power in zip(lags, powers or (1,) * len(lags)):
        image = shift(data, a, q, lag, power)
        data = [y - x for x, y in zip(data, image)]
    return data


def native_forcing(data, a, q):
    p = len(data)
    return [
        (data[(i + 1) % p] << (((i + 1) * a) // q - (i * a) // q)) - 3 * data[i]
        for i in range(p)
    ]


def rational_cycle(word):
    p = len(word)
    A = sum(word)
    det = (1 << A) - 3**p
    carry = sum(3 ** (p - 1 - i) << e for i, e in enumerate(accumulate((0,) + word[:-1])))
    x = Fraction(carry, det)
    c = x.denominator
    g = gcd(p, A)
    q, a = p // g, A // g
    offsets = [e - i * a // q for i, e in enumerate(accumulate((0,) + word[:-1]))]
    marks = [1 << (e - min(offsets)) for e in offsets]
    folded = []
    for i, e in enumerate(word):
        require(x.denominator == c and x.numerator % 2, "native odd numerator")
        folded.append(marks[i] * x.numerator)
        x = (3 * x + 1) / (1 << e)
    require(x == Fraction(carry, det), "native closure")
    require(native_forcing(folded, a, q) == [c * z for z in marks], "native forcing")
    for i, y in enumerate(folded):
        rel_q = Fraction(y, folded[0]) ** q / (1 << (i * a % q))
        lim_q = Fraction(1 << A, 3**p) ** q
        require(1 / lim_q <= rel_q <= lim_q, "real profile, qth powers")
    return a, q, c, marks, folded


def native_controls():
    cases = multisheet = nonunits = zero_states = 0
    for p in range(2, 8):
        for word in product((1, 2, 3), repeat=p):
            if (1 << sum(word)) <= 3**p:
                continue
            if any(word[i:] + word[:i] <= word for i in range(1, p)):
                continue
            a, q, c, marks, folded = rational_cycle(word)
            possible = [k for k in range(1, p) if k % q]
            for d in (1, 2, 3):
                for lags in combinations_with_replacement(possible, d):
                    P = difference(marks, a, q, lags)
                    K = difference(folded, a, q, lags)
                    require(native_forcing(K, a, q) == [c * z for z in P], "commutation")
                    M = sum(z != 0 for z in P)
                    L = 0
                    while 3**L <= 3**d * max(folded):
                        L += 1
                    require(M and any(K) and max(map(abs, K)) < 3**L, "nonzero and norm")
                    occupied = sum(z != 0 for z in K)
                    require(occupied <= L * M, "integer zero runs")
                    require(q < 16 * d * L * M or
                            (18 * d * L * M)**d * ((1 << sum(word)) - 3**p) >= 3**p,
                            "finite alternative")
                    multisheet += q < p
                    nonunits += any(z and z % 3 == 0 for z in P)
                    zero_states += occupied < p
                    cases += 1
    return cases, multisheet, nonunits, zero_states


def interval_control(q, sheets, a, lags):
    # Prescribe sparse filtered states; invert the commuting factors exactly.
    # This tests the projection/amplification when there is a long zero interval,
    # independent of whether the resulting forcing comes from an ordinary orbit.
    p = q * sheets
    K = [Fraction(i + 1) if i % q == 0 else Fraction(0) for i in range(p)]
    F = K
    for lag in lags:
        h = lag * a % q
        length = p // gcd(lag, p)
        gain = (1 << (length * h // q)) - 1
        out = [Fraction(0)] * p
        for t in range(length):
            for i, y in enumerate(shift(F, a, q, lag, t)):
                out[i] += y
        F = [y / gain for y in out]
    require(difference(F, a, q, lags) == K and min(F) > 0, "sparse inverse")
    ranks = [i * a % q for i in range(p)]
    G = q - 1
    S = (G - 1) // len(lags)
    powers = [max(1, S // (k * a % q)) for k in lags]
    require(any(t > 1 for t in powers), "actual amplification")
    amplified = difference(F, a, q, lags, powers)
    for i, r in enumerate(ranks):
        if r == 1:
            require(amplified[i] == 0, "amplified difference on every sheet")
    return powers


def main():
    print("Native filters, noncoprime, nonunit forcing, zero filtered states:",
          *native_controls())
    for params in [(47, 2, 48, (1, 48, 17)), (43, 3, 44, (1, 87, 26)),
                   (31, 5, 32, (32, 64, 128))]:
        print("All-sheet interval control", params, interval_control(*params))


if __name__ == "__main__":
    main()
