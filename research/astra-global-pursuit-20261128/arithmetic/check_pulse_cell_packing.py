"""Check translated image bounds and exact ternary-cell second moments."""

from collections import Counter
from fractions import Fraction
from math import comb


def require(ok, context):
    if not ok:
        raise ValueError(context)


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def path(start, cap):
    sites, seen = [], set()
    while start not in seen and len(sites) < cap:
        seen.add(start)
        sites.append(start)
        start = step(start)
    return sites


def check_translates(sites):
    checked = 0
    for length in (8, 24, 65, 128, 503):
        ticks = length.bit_length() - 1
        for anchor in sites[::7]:
            a = max(1, anchor - length // 2)
            high = 0
            images = set()
            for i in range(max(0, len(sites) - ticks)):
                n = sites[i]
                if not a <= n < a + length:
                    continue
                y = sites[i + ticks]
                require(y not in images, ('distinct image', n, y))
                images.add(y)
                q = sum(x % 2 for x in sites[i:i + ticks])
                if 5 * q > 3 * ticks:
                    high += 1
                    continue
                lower = 3 ** q * a
                upper = 3 ** q * (a + length) + 3 ** ticks
                require(lower <= y * 2 ** ticks <= upper, ('translated image', a, n, y))
            cap = 3 * sum(comb(ticks, q) for q in range(ticks + 1) if 5 * q > 3 * ticks)
            require(high <= cap, ('high-grade occupancy', a, length, high))
            checked += 1
    return checked


def check_cells(sites):
    cells, endpoints = [], Counter()
    for n in sites:
        z = 4 * n + 1
        scale = 1
        while 3 * scale <= z:
            scale *= 3
        left, right = Fraction(z, scale), Fraction(z + 1, scale)
        cells.append((left, right))
        endpoints[left] += 1
        endpoints[right] -= 1

    square = Fraction(0)
    level, last = 0, Fraction(1)
    for cut, change in sorted(endpoints.items()):
        square += (cut - last) * level ** 2
        last, level = cut, level + change
    require(level == 0, 'unclosed multiplicity sweep')

    expansion = sum((r - l for l, r in cells), Fraction(0))
    nested = 0
    for i, (l, r) in enumerate(cells):
        for u, v in cells[:i]:
            overlap = min(r, v) - max(l, u)
            if overlap <= 0:
                continue
            require(overlap == min(r - l, v - u), ('nonlaminar cells', l, r, u, v))
            expansion += 2 * overlap
            nested += 1
    require(square == expansion, 'second moment')
    return nested


def main():
    windows, cells, pairs = 0, 0, 0
    for start in (1, 7, 27, 97, 129, 871, 6171, 77031, 837799, 670617279):
        sites = path(start, 300)
        windows += check_translates(sites)
        pairs += check_cells(sites)
        cells += len(sites)
    print(f'{windows} translated image-window bounds, {cells} native ternary cells, '
          f'and {pairs} proper-overlap terms in 10 exact second moments checked')


if __name__ == '__main__':
    main()
