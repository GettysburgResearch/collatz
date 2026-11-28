"""Exact finite checks for signed root offsets and their ordinary lifts."""

from fractions import Fraction


def step(x):
    return (3 * x + 1) / 2 if x.numerator & 1 else x / 2


def integer_landing(r):
    t = 0
    while r.denominator > 1:
        r = step(r)
        t += 1
    return t, r.numerator


def advance(x, t):
    x = Fraction(x)
    for _ in range(t):
        x = step(x)
    return x


def require(condition, message):
    if not condition:
        raise ValueError(message)


def main():
    offsets = lifts = 0
    for j in range(1, 9):
        denominator = 3 ** j
        predicted = {-denominator + 2 ** j, -denominator + 2 ** (j - 1)}
        found = set()
        for p in range(1 - denominator, 0):
            if p % 3 == 0:
                continue
            _, b = integer_landing(Fraction(p, denominator))
            if b == 0:
                found.add(p)
            offsets += 1
        require(found == predicted, (j, found, predicted))

    for j in range(1, 5):
        denominator = 3 ** j
        period = 2 * 3 ** (j - 1)
        for p in range(-denominator, denominator + 1):
            if p % 3 == 0:
                continue
            t, b = integer_landing(Fraction(p, denominator))
            for n in (1, 2, 5, 7, 10, 13):
                start = max(t + 3, 8)
                choices = [m for m in range(start, start + period)
                           if ((1 << m) * n + p) % denominator == 0]
                require(len(choices) == 1, (j, p, n, choices))
                for m in (choices[0], choices[0] + period):
                    x = ((1 << m) * n + p) // denominator
                    require(advance(x, t) == (1 << (m - t)) * n + b,
                            (j, p, m, n, t, x, b))
                    lifts += 1
    print(f'{offsets} primitive offsets and {lifts} exact ordinary lifts checked')


if __name__ == '__main__':
    main()
