"""Exact finite identities for Rounding.md. All indices count departures."""
from fractions import Fraction


def check(start, length, terminal_d):
    states = [start]
    for _ in range(length):
        x = states[-1]
        states.append((3 * x + 1) // 2 if x % 2 else x // 2)
    p = [None] * length + [Fraction(states[-1] + terminal_d)]
    for i in reversed(range(length)):
        p[i] = 2 * p[i + 1] / 3 ** (states[i] % 2)
    u = [x / height for x, height in zip(states, p)]
    odd = [i for i in range(length) if states[i] % 2]
    for i in range(length):
        assert p[i] - states[i] >= 1
        assert u[i + 1] - u[i] == (states[i] % 2) / (3 * p[i])
        assert 1 - u[i + 1] >= 2 * (1 - u[i]) / 3
    for i, j in zip(odd, odd[1:]):
        assert p[i] / p[j] == Fraction(2 ** (j - i), 3)

    for k in (1, 3, 8):
        mass = [v**k / h for h, v in zip(p, u)]
        v = sum(mass[:-1])
        o = sum((mass[i] for i in odd), Fraction())
        plus = sum((u[i + 1]**k / p[i] for i in odd), Fraction())
        assert v == 2 * o - 2 * plus / 3 + mass[-1] - mass[0]
        integral = (u[-1]**(k + 1) - u[0]**(k + 1)) / (k + 1)
        assert o / 3 <= integral <= plus / 3
    return len(odd)


if __name__ == "__main__":
    count = sum(check(start, 37, d)
                for start in range(1, 513) for d in (1, 19))
    print(f"1024 finite paths, {count} odd departures, 3072 moment checks")
