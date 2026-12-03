"""Check local integer exits for the degree-ten fifth difference and fixed losses."""

from itertools import product


STENCIL = (-1, 2, 0, 0, -3, 0, 3, 0, 0, -2, 1)


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def exit_signs(k, upper_even, lower_odd):
    signs = set()
    for cut in range(k, len(STENCIL)):
        at_minimum = sum(
            weight * (1 if i == cut else upper_even[i-cut-1])
            for i, weight in enumerate(STENCIL) if i >= cut
        )
        at_maximum = -sum(
            weight * (1 if i == cut-k else lower_odd[cut-k-i-1])
            for i, weight in enumerate(STENCIL) if i <= cut-k
        )
        for h in range(-3, 4):
            numerator = 9*h + 3*at_minimum + 2*at_maximum
            if numerator % 8 == 0 and abs(numerator) > 24:
                signs.add(1 if numerator > 0 else -1)
    return tuple(sorted(signs))


def main():
    expected = {8: (5, 7, 4, 0), 9: (4, 0, 0, 0), 10: (0, 1, 0, 0)}
    for k, target in expected.items():
        bits = list(product((0, 1), repeat=10-k))
        rows = [exit_signs(k, low, high) for low in bits for high in bits]
        counts = tuple(rows.count(s) for s in ((), (1,), (-1,), (-1, 1)))
        require(counts == target, 'joint fifth-difference seam counts')
        print(k, counts)
    require(160*25000*32**4*20000**5 < 2**120, 'fifth lower-height loss')
    require(160*(32*201)**4 < 2**62, 'localized mass loss')
    require(16*96*100000 < 2**25*5, 'removed temporal starts')
    require(100001*2**25 < 3*2**41, 'small smoothing length')
    print('fifth-order constants verified')


if __name__ == '__main__':
    main()
