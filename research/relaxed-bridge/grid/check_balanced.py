"""Compare the bounded solver against exhaustive digit words."""
from itertools import product
from balanced import capped


def data(digits):
    # Compose directly in 2x+1 coordinates and measure prefix slopes
    # by the least nonnegative binary exponent that bounds each.
    p, c, h = 1, 0, 0
    for j, k in enumerate(digits):
        p *= 3**k
        c = c*3**k + 2**j
        h = max(h, (p-1).bit_length()-j-1)
    return sum(digits), c, h


def test():
    count = cases = 0
    for b in range(7):
        costs = {}
        for digits in product(range(4), repeat=b):
            a, c, h = data(digits)
            costs[a, c] = min(h, costs.get((a, c), h))
            count += 1
        for a, c in costs:
            powers = [3**i for i in range(a+1)]
            for d in (c, c+2):
                h = costs.get((a, d), powers[-1].bit_length())
                for cap in range(max(0, h-1), h+1):
                    out = capped(a, b, d, powers, cap)
                    cases += 1
                    possible = costs.get((a, d), cap+1) <= cap
                    if (out is not None) != possible:
                        raise ValueError((b, a, d, cap, out, possible))
                    if out is not None:
                        actual = data(tuple(map(int, out)))
                        if len(out) != b or actual[:2] != (a, d) or actual[2] > cap:
                            raise ValueError((b, a, d, cap, out, actual))
    print(count, 'words,', cases, 'budget decisions. PASS')


if __name__ == '__main__':
    test()
