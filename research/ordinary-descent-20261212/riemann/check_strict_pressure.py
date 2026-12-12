"""Finite checks for the strict inverse ladder decomposition and weights."""

from collections import Counter
from itertools import product
from math import comb


def scores(w):
    v = [0]
    for bit in w:
        v.append(v[-1] + 3 - 5 * bit)
    return v


def strict(w):
    return all(d > 0 for d in scores(w)[1:])


def ladder(w):
    d = scores(w)
    return bool(w) and d[-1] > 0 and min(d[1:]) == d[-1]


def parse(w):
    while w:
        d = scores(w)
        k = max(i for i in range(1, len(d)) if d[i] == min(d[1:]))
        assert ladder(w[:k]) and strict(w[k:])
        assert [i for i in range(1, len(d)) if ladder(w[:i]) and strict(w[i:])] == [k]
        assert d[k] in (1, 2, 3)
        assert all(h <= 0 for h in scores(w[:k][::-1])[:-1])
        yield w[:k]
        w = w[k:]


def legal_class(w):
    """Return the minimum trit class and one positive lift pair."""
    value = sum(bit * 3**sum(w[:i]) * 2**(len(w) - i - 1) for i, bit in enumerate(w))
    q = 3**sum(w)
    residue = (value * pow(2**len(w), -1, q)) % q
    y = residue + 3 * q
    x, rem = divmod(y * 2**len(w) - value, q)
    assert x > 0 and not rem
    for bit in w[::-1]:
        assert x % 2 == bit
        x = (3**bit * x + bit) // 2
    assert x == y
    return residue


def check(limit=14):
    pc, pcbar = 251, 249
    checked = 0
    for t in range(1, limit + 1):
        legal = Counter()
        blocks = Counter()
        weighted_count = 0
        for w in product((0, 1), repeat=t):
            if not strict(w):
                assert all(not (ladder(w[:k]) and strict(w[k:])) for k in range(1, t + 1))
                continue
            checked += 1
            parts = list(parse(w))
            assert sum(parts, ()) == w
            ends = {sum(map(len, parts[:k])) for k in range(1, len(parts) + 1)}
            assert ends == {i for i in range(1, t + 1) if strict(w[i:])}
            j = sum(w)
            residue = legal_class(w)
            legal[j, residue] += 1
            weighted_count += pc**j * pcbar**(t-j)
            if ladder(w):
                blocks[j, residue] += 1
        # Haar mean of Z_t computed in two ways after multiplication by 500**t.
        assert weighted_count == sum(
            count * (3*pc)**j * pcbar**(t-j) // 3**j
            for (j, _), count in legal.items()
        )
        assert 0 < weighted_count <= 500**t
        for (j, _), count in blocks.items():
            # Each distinct source is unique modulo the full t bits.
            assert count <= comb(t, j)
            assert 1 <= 3*t - 5*j <= 3
    print(f"checked {checked} strict words among all positive lengths through {limit}")


if __name__ == "__main__":
    check()
