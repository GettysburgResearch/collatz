"""Finite exact control for the even-residue selector's next-mark formula."""


def valuation_two(n):
    assert n > 0
    return (n & -n).bit_length() - 1


def predicted(n):
    if n % 3 == 0:
        exponent = valuation_two(n)
        return exponent + valuation_two((n >> exponent) + 1)
    if n % 2:
        return valuation_two(n + 1)
    if n % 3 == 2:
        return 0
    return 1 + valuation_two(n // 2 + 1)


def actual(n):
    count = 0
    while not (n % 2 == 0 and n % 3 == 2):
        n = (3 * n + 1) // 2 if n % 2 else n // 2
        count += 1
    return count


if __name__ == "__main__":
    for n in range(1, 100001):
        assert predicted(n) == actual(n), n
        if predicted(n):
            image = (3 * n + 1) // 2 if n % 2 else n // 2
            assert predicted(n) == 1 + predicted(image), n
    print("100000 next-mark formulas and all unmarked one-step recurrences checked")
