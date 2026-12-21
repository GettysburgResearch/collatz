"""Exact finite identities in SURGERY and SITES, with no asymptotic claim."""

from fractions import Fraction
from itertools import product


def affine(word):
    """Return q,D for the formal map x -> (3^q x + D)/2^length."""
    q = offset = 0
    for t, bit in enumerate(word):
        if bit:
            q += 1
            offset = 3 * offset + (1 << t)
    return q, offset


def phase(word, t):
    t %= len(word)
    q, offset = affine(word[t:] + word[:t])
    return Fraction(offset, (1 << len(word)) - 3**q)


def check_affine(word):
    length = len(word)
    q, offset = affine(word)
    assert 0 <= offset <= 3**length - 2**length
    shifted = sum(
        (1 << t) * 3 ** sum(word[t + 1 :])
        for t in range(length)
        if not word[t]
    )
    assert shifted == offset + (1 << length) - 3**q
    for start in range(length):
        size = 2 * length - start
        q0, offset0 = affine((word * 3)[start : start + size])
        assert (
            3**q0 * phase(word, start) + offset0
            == (1 << size) * phase(word, start + size)
        )


def firsts(word, size):
    index = {}
    for start in range(len(word) - size + 1):
        index.setdefault(word[start : start + size], start)
    return set(index.values())


def check_copies(word):
    length = len(word)
    for size in range(1, length + 1):
        big = firsts(word, size)
        if len(big) == length - size + 1:
            continue
        start = next(i for i in range(length - size + 1) if i not in big)
        for piece in range(1, size + 1):
            small = firsts(word, piece)
            image = {
                i if i < start else i - (size - piece)
                for i in small
            }
            assert len(image) == len(small) and image <= big
            # Charge uncovered bits and full blocks with no earlier occurrence.
            literal_cost = sum(
                length - piece * sum(
                    i not in small for i in range(r, length - piece + 1, piece)
                )
                for r in range(piece)
            )
            assert literal_cost == piece * (len(small) + piece - 1)


def check_inheritance(word):
    """Use a faster moving cutoff than SITES to exercise both rounding cases."""
    length = len(word)
    front = (length + 4) // 5
    old_front = (length - 1 + 4) // 5
    for size in range(1, length):
        current = {
            i for i in range(front, length - size + 1)
            if any(
                word[i : i + size] == word[j : j + size]
                for j in range(i + 1, length - size + 1)
            )
        }
        old = word[1:]
        inherited = {
            i + 1 for i in range(old_front, len(old) - size + 1)
            if any(
                old[i : i + size] == old[j : j + size]
                for j in range(i + 1, len(old) - size + 1)
            )
        }
        assert inherited <= current and current - inherited <= {front}


def check_double_matches():
    """Count independent bit constraints for two pairs in two clusters."""
    # Components under equality are checked by direct merging of sets.
    checked = 0
    for size in range(1, 15):
        for a, b in product(range(-size - 1, size + 2), repeat=2):
            if a == b == 0:
                continue
            groups = {}
            rank = 0
            for start, other in ((0, 0), (a, b)):
                for i in range(size):
                    left = (0, start + i)
                    right = (1, other + i)
                    group_left = groups.get(left, {left})
                    group_right = groups.get(right, {right})
                    if group_left == group_right:
                        continue
                    rank += 1
                    new_group = group_left | group_right
                    for vertex in new_group:
                        groups[vertex] = new_group
            if a == b and abs(a) <= size:
                # The later pair requires a mismatch at these two positions.
                before = max(0, a) - 1
                assert (1, before) in groups[(0, before)]
            else:
                assert rank == 2 * size
            checked += 1
    return checked


def main():
    checked = 0
    for length in range(1, 12):
        for word in product((0, 1), repeat=length):
            check_affine(word)
            check_copies(word)
            check_inheritance(word)
            checked += 1
    print(f"Passed affine, period, copy and inheritance checks on {checked} words.")
    print(f"Passed {check_double_matches()} double-match overlap checks.")


if __name__ == "__main__":
    main()
