"""Exact finite controls for GREEN. No asymptotic or orbit hypotheses."""

from fractions import Fraction


def require(value):
    if not value:
        raise AssertionError("trit potential identity failed")


def lift(row):
    """L at theta=3/4. Periodic summation over the complete positive gaps."""
    m = len(row)
    n = m * 3
    period = 2 * m
    result = [Fraction(0)] * n
    for x, v in enumerate(row):
        y = 3 * x + 1
        for g in range(1, period + 1):
            y = (y + n * (y & 1)) // 2
            weight = Fraction(9 * 4**(period - g), 4**period - 1)
            result[y] += weight * v
    require(sum(result) == 3 * sum(row))
    return result


def identities():
    count = caps = 0
    for f in ([0, 1, -1], [1, 0, 2]):
        f = list(map(Fraction, f))
        partial = [Fraction(0)] * 3
        word = f
        diff = [a - b for a, b in zip(f * 3, lift(f))]
        corr = [Fraction(0)] * 9
        for _ in range(4):
            partial = [a + b for a, b in zip(partial * 3, word * 3)]
            word = lift(word)
            corr = [a + b for a, b in zip(corr, diff)]
            require(corr == [a - b for a, b in zip(f * (len(word) // 3), word)])
            require(sum(abs(a) for a in corr) <= sum(abs(a) for a in word)
                    + sum(abs(a) for a in f) * (len(word) // len(f)))
            count += len(word)
            if all(a >= 0 for a in f):
                for threshold in (Fraction(1, 7), Fraction(1), Fraction(9), Fraction(27)):
                    capped = sum(min(a, threshold) for a in partial)
                    # H(t) <= mass(f) + E H(t-Z). Truncate the
                    # positive branch sum, bounding its tail by mass times 4^-G.
                    upper = sum(f) * (len(partial) // 3)
                    for g in range(1, 8):
                        b = Fraction(9, 4**g)
                        upper += sum(min(b * a, threshold) for a in partial) / 3
                    upper += sum(partial) / 4**7
                    require(capped <= upper)
                    caps += 1
            if len(word) < 3**5:
                diff = lift(diff)
                corr *= 3
    return count, caps


def trace():
    checks = cycles = 0
    for x in range(1, 251, 2):
        y, u, slope = x, Fraction(1), Fraction(1)
        seen = {}
        for j in range(28):
            require(slope**2 / y**2 == u**2 / x**2)
            if y in seen:
                cycles += 1
                require(u < seen[y])
            seen[y] = u
            checks += 1
            a = 3 * y + 1
            power = a & -a
            u *= Fraction(3 * y, a)
            slope *= Fraction(3, power)
            z = a // power
            require((power * z - 1) // 3 == y and z % 2 == 1)
            y = z
    return checks, cycles


if __name__ == "__main__":
    rows, caps = identities()
    traces, visits = trace()
    print(f"trit potential: {rows} difference entries, {caps} cap tests,"
          f" {traces} trace terms, {visits} repeats")
