"""Integer-only replay of MixedBases.md, importing the digit interval checker."""

from itertools import product

from check_digit_bands import exact_order, maximal_intervals


def check_base(a, b, k, length):
    base = 2**a * 3**b
    radix = base**k
    checks = two = three = ties = 0
    for digits in product(range(radix), repeat=length):
        if not digits[-1]:
            continue
        x = sum(d * radix**j for j, d in enumerate(digits))
        for bound in (1, 2):
            for (lower, upper), periods in maximal_intervals(digits, bound).items():
                for p in periods:
                    if p > upper - lower:
                        continue
                    coefficient = radix**p - 1
                    high = x // radix**upper
                    head = x // radix ** (upper - p) % radix**p
                    z = (coefficient * high + head) * radix**upper
                    assert abs(coefficient * x - z) <= coefficient * radix**lower
                    assert z and z % radix**upper == 0
                    order = exact_order(z, radix)
                    assert upper <= order < upper + p
                    assert upper == length or order == upper
                    u, v = exact_order(z, 2), exact_order(z, 3)
                    assert u >= a * k * upper and v >= b * k * upper
                    use_two = a > 0 and u // (a * k) == order
                    use_three = b > 0 and v // (b * k) == order
                    assert use_two or use_three
                    if use_two:
                        assert u < a * k * (upper + p)
                    if use_three:
                        assert v < b * k * (upper + p)
                    checks += 1
                    two += use_two
                    three += use_three
                    ties += use_two and use_three
    assert checks == two + three - ties
    if a and b:
        assert two > ties and three > ties and ties
    print(base, k, length, checks, two, three, ties)


if __name__ == "__main__":
    print("base power length checks eligible_2 eligible_3 ties")
    for case in (
        (1, 0, 2, 5),
        (0, 1, 2, 4),
        (1, 1, 1, 5),
        (2, 1, 1, 3),
        (1, 2, 1, 3),
        (1, 1, 2, 2),
    ):
        check_base(*case)
