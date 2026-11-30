"""Exact finite checks for the synchronous positive-pair steering theorem."""

from fractions import Fraction


def check(condition, message):
    if not condition:
        raise AssertionError(message)


def orbit(z, ticks):
    states = [z]
    for _ in range(ticks):
        next_state = (3 * z + 1) / 2 if z.numerator % 2 else z / 2
        states.append(next_state)
        z = next_state
    return states


def verify(u, v, target, date, grade, denominator, previous_ordinary_odds):
    check(u > 0 and v > 0 and u != v, "distinct positive split")
    check((u + v).denominator == 1, "integral total")
    check(u.denominator == v.denominator == denominator, "sharp denominator")
    paths = [orbit(z, date) for z in (u, v)]
    for path in paths:
        check(path[-1] == target and target not in path[:-1], "true first visit")
        odd = [z for z in path[:-1] if z.numerator % 2]
        check(len(odd) == grade, "true grade")
        check(sum(z.denominator == 1 for z in odd) == previous_ordinary_odds,
              "ordinary odd departures")
    return paths


def seed_count():
    total = 0
    for n in range(1, 513):
        for e in range(6, 42):
            if n % 3:
                if (n * 2 ** (e + 5) - 16) % 9:
                    continue
                common = n * 2 ** (e + 4)
                u, v = Fraction(common - 5, 9), Fraction(common - 11, 9)
                verify(u, v, n, e + 4, 2, 3, 1)
            else:
                common = n * 2 ** (e + 2)
                u, v = Fraction(common - 1, 3), Fraction(common - 2, 3)
                verify(u, v, n, e + 2, 1, 3, 0)
            total += 1
    return total


def centered_control(t, date, grade, numerator):
    d = Fraction(numerator, 3 ** grade)
    paths = verify(1 - d, 1 + d, 3, date, grade, 3 ** grade, 0)
    check((d.numerator & -d.numerator) == 2 ** t, "exact binary agreement")
    center = orbit(Fraction(1), t + 1)
    for i in range(t + 1):
        check((paths[0][i] + paths[1][i]) / 2 == center[i], "literal midpoint")
    check(((paths[0][t + 1] + paths[1][t + 1]) / 2).denominator == 2,
          "first half-integral midpoint")
    return d


def main():
    print("512 targets, certified asymmetric seeds:", seed_count())
    for j in range(10):
        centered_control(2 * j + 1, 2 * j + 4, j + 3, 2 ** (2 * j + 1))
    print("10 nearest-lattice positive brackets at center 1, target 3; max precision 19")
    for t, s, k, numerator in [(1, 22, 13, 106), (3, 20, 12, 904),
                                (5, 22, 13, 3616), (7, 22, 13, 23168)]:
        delta = centered_control(t, s, k, numerator)
        print(f"additional exact bracket: t={t}, s={s}, k={k}, delta={delta}")


if __name__ == "__main__":
    main()
