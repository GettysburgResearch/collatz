"""Signed decomposition controls for PIECES.md on finite odd trajectories."""

from fractions import Fraction
from math import prod


if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def segment(word):
    clock, carry = 0, 0
    for a in word:
        carry = 3 * carry + (1 << clock)
        clock += a
    l = len(word)
    assert 0 < carry <= (1 << (clock - l)) * (3**l - 2**l)
    return (1 << clock) - 3**l, carry


def simple(x):
    v, y = [], [x]
    while x != 1:
        z = 3 * x + 1
        a = (z & -z).bit_length() - 1
        v.append(a)
        x = z >> a
        y.append(x)
    assert len(y) == len(set(y))
    return v, y


def pieces(v, d):
    i = 0
    for t in range(len(v) - d):
        if v[t] != v[t + d]:
            yield v[i:t+1]
            i = t + 1
    if i < len(v):
        yield v[i:]


def sample(v, y, d, threshold):
    """Use small thresholds to exercise genuine repeated and literal segments."""
    k, den, labels = 0, [], []
    for w in pieces(v, d):
        k += 1
        assert w[:-d] == w[d:]
        copies = len(w) // d
        if copies >= threshold:
            delta, carry = segment(w[:d])
            c = Fraction(carry, delta)
            den.append(abs(delta))
            labels.append((copies * d, c))
            w = w[copies * d:]
        if w:
            labels.append((len(w), Fraction(0)))

    D = prod(den)
    assert D % 2
    terms, total, pos, before = [], Fraction(0), 0, Fraction(y[0])
    full = [0]
    for a in v:
        full.append(full[-1] + a)

    def term(z, a, b):
        nonlocal total
        if z:
            assert int(z) == z
            total += Fraction(int(z) * 2**a, 3**b)
            terms.append((int(z), a, b))
            assert total

    for length, c in labels:
        end = pos + length
        term(D * (before - c), full[pos], pos)
        assert total == D * (y[pos] - c) * 2**full[pos] / 3**pos
        if not c:
            _, carry = segment(v[pos:end])
            term(D * carry, full[pos], end)
        assert total == D * (y[end] - c) * 2**full[end] / 3**end
        pos, before = end, c
    assert pos == len(v) and 1 <= len(terms) <= 3 * k
    assert total.numerator % (1 << full[-1]) == 0
    assert terms[0][1] == 0
    for (_, a, b), (_, aa, bb) in zip(terms, terms[1:]):
        assert a <= aa and b <= bb
    return len(den), len(labels) - len(den), sum(z < 0 for z, _, _ in terms)


def main():
    count = powers = literals = negative = 0
    for x in list(range(3, 200, 2)) + [837799, 4890328815, (1 << 150) - 1]:
        v, y = simple(x)
        for d in range(1, min(9, len(v) + 1)):
            for threshold in (2, 3, 4, 8):
                p, l, s = sample(v, y, d, threshold)
                powers += p
                literals += l
                negative += s
                count += 1
    assert powers and literals and negative
    assert 18 * 64 + 3 + 2 * 1024 < Fraction(2**16, 20)
    print("Odd paths and parsings", count, "powers", powers,
          "literal segments", literals, "negative terms", negative)


if __name__ == "__main__":
    main()
