"""Check the suffix cut, folded spacing and Fourier multiplier in APERTURE and CORNER."""
from cmath import exp
from itertools import product
from math import pi, sin


def cuts(word):
    records = [0]
    score = best = 0
    for i, odd in enumerate(word, 1):
        score += 11 - 20 * odd
        if score > best:
            records.append(i)
            best = score
    return records


def check_cut(n):
    tape = list(product((0, 1), repeat=n))
    for gap in range(1, n + 1):
        limit = gap // 3
        for word in tape:
            records = cuts(word)
            candidates = []
            for i in records:
                if i > n - gap:
                    continue
                suffix = cuts(word[i:])
                if n - i - suffix[-1] > limit:
                    continue
                if len(suffix) > 1 and suffix[1] > n - i - gap:
                    candidates.append(i)
            if n - records[-1] <= limit:
                assert candidates == [max(i for i in records if i <= n - gap)]
            else:
                assert not candidates


def check_adaptive(n):
    for word in product((0, 1), repeat=n):
        records = cuts(word)
        for scale in range(1, n + 1):
            def crossed(i):
                return 3**sum(word[i:]) * 2**scale <= 2**(n - i)

            index = next((i for i in reversed(records) if crossed(i)), None)
            possible = []
            for i in records:
                suffix = cuts(word[i:])
                if not crossed(i):
                    continue
                if len(suffix) > 1:
                    h = suffix[1]
                    if crossed(i + h):
                        continue
                    assert 2**(n - i) <= 2**(scale + h) * 3**sum(word[i:])
                possible.append(i)
            assert possible == ([] if index is None else [index])
            if index is None:
                assert not crossed(0)


def check_spacing(n):
    for q in range(n + 1):
        mod = 3**q
        inverse = pow(2**n, -1, mod)
        seen = set()
        for word in product((0, 1), repeat=n):
            if sum(word) != q:
                continue
            intercept = 0
            for i, bit in enumerate(word):
                intercept = (1 + 2 * bit) * intercept + bit * 2**i
            for h in range(-8, 9, 2):
                z = (intercept * inverse - h) % mod
                offset = intercept - h * 2**n
                assert (offset - z * 2**n) % mod == 0
                assert offset not in seen
                seen.add(offset)


def check_multiplier():
    def box(t):
        return exp(1j * pi * t) * sin(pi * t) / (pi * t)

    for width in range(1, 8):
        for frequency in (-5 / 16, 1 / 8, 3 / 16):
            avg = sum(exp(2j * pi * frequency * i) for i in range(width)) / width
            for shift in range(-4, 5):
                u = frequency + shift
                assert abs(box(width * u) - avg * box(u)) < 1e-12


if __name__ == "__main__":
    for length in range(1, 10):
        check_cut(length)
        check_adaptive(length)
        check_spacing(length)
    check_multiplier()
    print("Aperture suffix cuts and spacing through n=9, box multipliers checked.")
