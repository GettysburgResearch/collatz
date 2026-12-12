"""Exact finite checks for the affine splitting and forced-noise identities."""

from fractions import Fraction as F
from itertools import product


def parity(x):
    assert x.denominator % 2
    return x.numerator % 2


def path(x, labels):
    x = F(x)
    bits, positions, slopes, corrections = [], [x], [F(1)], [F(0)]
    for A, B in labels:
        e = parity(x)
        bits.append(e)
        slope = A * F(3**e, 2)
        shift = B + A * F(e, 2)
        x = slope * x + shift
        positions.append(x)
        slopes.append(slopes[-1] * slope)
        corrections.append(corrections[-1] + shift / slopes[-1])
        assert x == slopes[-1] * (positions[0] + corrections[-1])
    return tuple(bits), positions, slopes, corrections


def check_affine(max_n=4):
    maps = ((F(1), F(0)), (F(5, 3), F(2, 7)), (F(-3, 5), F(-1, 3)))
    tested = 0
    for n in range(max_n + 1):
        for labels in product(maps, repeat=n):
            words = set()
            for z in range(2**n):
                word, states, gains, corrections = path(z, labels)
                words.add(word)
                x = z + (2**n) * F(-4, 7)
                second_word, second_states, _, _ = path(x, labels)
                assert word == second_word
                assert second_states[-1] == states[-1] + gains[-1] * (x - z)
                for i in range(n + 1):
                    tail = path(states[i], labels[i:])
                    assert tail[0] == word[i:]
                    assert tail[3][-1] == gains[i] * (corrections[-1] - corrections[i])
                tested += 1
            assert len(words) == 2**n
    return tested


def check_noise(max_n=14):
    for n in range(max_n + 1):
        for x in range(30):
            for even, odd in ((0, 1), (2, 7), (4, 3)):
                labels = []
                y = x
                for _ in range(n):
                    t = (3 * y + 1) // 2 if y % 2 else y // 2
                    label = odd if t % 2 else even
                    labels.append((F(1), F(label)))
                    y = t + label
                    assert y % 2 == 0
                v = max(even, odd)
                labels.append((F(1), F(v)))
                word, _, _, cor = path(x, labels)
                assert sum(word) == x % 2
                assert cor[-1] >= F(2**(n+1) * v, 3)


if __name__ == "__main__":
    count = check_affine()
    check_noise()
    print(f"checked {count} rational affine paths and forced noise through m=14")
