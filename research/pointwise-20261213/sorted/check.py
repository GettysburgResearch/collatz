"""Integer checks for four adjacent labels. Python 3.10+, standard library."""

from collections import defaultdict
from functools import cache
from itertools import product
from math import prod


def letter(divisor, multiplier, digits):
    differences = {
        (b - a, c - b, d - c)
        for a, b, c, d in product(digits, repeat=4)
    }
    errors = tuple((y - x, z - y) for x, y, z in differences)
    table = defaultdict(list)
    inv = pow(multiplier, -1, divisor)
    for u, v in errors:
        x, y = -inv * u % divisor, -inv * v % divisor
        table[x, y].append(((multiplier * x + u) // divisor,
                            (multiplier * y + v) // divisor))
    return divisor, multiplier, errors, dict(table)


LETTERS = {
    "R": letter(8, 9, (0, 2, 5)),
    "T": letter(4, 3, (0, 1)),
}
WORDS = {
    "RRTRRT": (16, 614617686729, 8553123016597),
    "RRTRRRT": (19, 97367619483711, 2041420703716803),
    "RRRTRRT": (19, 90760306893945, 1810933218520037),
}


def translate(rows):
    """Remove common translation and permute copies."""
    first, *rest = sorted(rows)
    a, b = first
    return tuple((x - a, y - b) for x, y in rest)


def normal(rows):
    return min(translate(rows), translate((y, x) for x, y in rows))


def step(c, offsets):
    """Each yielded state contributes once. The first offset (0,0) is implicit."""
    b, g, _, table = LETTERS[c]
    for (x, y), first in table.items():
        options = [first]
        for s, t in offsets:
            u, i = divmod(x + s, b)
            v, j = divmod(y + t, b)
            candidates = table.get((i, j))
            if not candidates:
                break
            options.append(tuple((m + g * u, n + g * v) for m, n in candidates))
        else:
            for rows in product(*options):
                yield normal(rows)


@cache
def tail_planes(s, t):
    """Binary planes of the short RT histogram after a translation."""
    q, counts = histogram("RT")
    planes = [0] * max(counts.values()).bit_length()
    for x in range(q):
        for y in range(q):
            n = counts.get(((x + s) % q, (y + t) % q), 0)
            for j in range(n.bit_length()):
                if n >> j & 1:
                    planes[j] |= 1 << (q*x + y)
    return tuple(planes)


def tail_count(offsets):
    """Sum products of translated RT counts via intersections of bit sets."""
    a, b, c = (tail_planes(x, y) for x, y in ((0, 0),) + offsets[:2])
    q, _ = histogram("RT")
    d = tail_planes(*offsets[2]) if len(offsets) == 3 else ((1 << (q*q)) - 1,)
    left = [(s & t, i + j) for i, s in enumerate(a) for j, t in enumerate(b)]
    right = [(s & t, i + j) for i, s in enumerate(c) for j, t in enumerate(d)]
    return sum((s & t).bit_count() << (i + j)
               for s, i in left for t, j in right)


def moment(word, copies):
    states = {((0, 0),) * (copies - 1): 1}
    use_tail = word.endswith("RT")
    prefix = word[:-2] if use_tail else word
    for c in prefix:
        nxt = defaultdict(int)
        for offsets, weight in states.items():
            for target in step(c, offsets):
                nxt[target] += weight
        states = nxt
    if use_tail:
        return sum(weight * tail_count(offsets) for offsets, weight in states.items())
    return sum(states.values())


@cache
def histogram(word):
    """Enumerate whole words on the short control cases."""
    q = prod(LETTERS[c][0] for c in word)
    counts = defaultdict(int)
    for errors in product(*(LETTERS[c][2] for c in word)):
        a = b = 0
        for c, (x, y) in reversed(tuple(zip(word, errors))):
            z, g, _, _ = LETTERS[c]
            u = pow(g, -1, q)
            a = (z * a - x) * u % q
            b = (z * b - y) * u % q
        counts[a, b] += 1
    return q, dict(counts)


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    for c, (_, _, errors, table) in LETTERS.items():
        assert sorted(errors) == sorted((y, x) for x, y in errors)
        assert len(errors) == {"R": 79, "T": 15}[c]
        assert max(map(len, table.values())) == {"R": 3, "T": 2}[c]
    for w in ("R", "T", "RT", "RR", "TR", "TRR", "RRT"):
        _, counts = histogram(w)
        for u in (3, 4):
            assert moment(w, u) == sum(n**u for n in counts.values())
    for word, expected in WORDS.items():
        q = prod(LETTERS[c][0] for c in word)
        third, fourth = (moment(word, u) for u in (3, 4))
        assert (q.bit_length() - 1, third, fourth) == expected
        assert third**2 * fourth**3 < q**13
        print(word, q, third, fourth, flush=True)
    print("All short controls and three interpolation inequalities passed.")


if __name__ == "__main__":
    main()
