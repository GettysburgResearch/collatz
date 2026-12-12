"""Independent finite checks of the mask and dyadic readout mechanisms."""
from fractions import Fraction as F
from itertools import product


def check_rates():
    assert 3**12 > 2**19 and 5**28 > 2**65
    d = F(951, 1000)
    gamma0 = F(19, 12)
    assert (4 - d - gamma0) * gamma0 < F(65, 28)
    assert 2 * gamma0 > 4 - d
    assert F(332, 1000) * F(3005, 1000) < 1
    assert 1 / F(331, 1000) < 1 + F(81, 40)
    assert d * (F(41, 40) + 2 * F(13, 1000)) == F(999501, 1000000)
    assert 77 * F(13, 1000) > 1 and 81 * 77 < 6300


def dot(u, v):
    return sum(x * y for x, y in zip(u, v, strict=True))


def classes(z, width, height):
    """All balanced forms of bounded l1 height for a small test dimension."""
    forms = [
        w
        for w in product(range(-height, height + 1), repeat=len(z))
        if sum(w) == 0
        and sum(map(abs, w)) <= height
        and abs(dot(z, w)) <= width
    ]
    invisible = [
        u
        for u in product((0, 1), repeat=len(z))
        if not any(dot(w, u) % 2 for w in forms)
    ]
    keys = list(zip(*invisible, strict=True))
    return forms, {tuple(i for i, key in enumerate(keys) if key == k) for k in keys}


def check_nested():
    visible, hidden = 0, 0
    for z in [(10, 11, 13, 21), (10, 11, 30, 31), (10, 20, 30, 40)]:
        chain = []
        indices = tuple(range(len(z)))
        for _ in range(3):
            forms, partition = classes(tuple(z[i] for i in indices), 2, 4)
            chain.append((indices, forms))
            pick = max(partition, key=lambda group: (len(group), group))
            indices = tuple(indices[i] for i in pick)
        for grades in product(range(4), repeat=len(z)):
            for subset, forms in chain:
                m = min(grades[i] for i in subset)
                mask = tuple(int(grades[i] == m) for i in subset)
                w = next((w for w in forms if dot(w, mask) % 2), None)
                if w is not None:
                    visible += 1
                    for odd in product((1, 3), repeat=len(subset)):
                        value = dot(w, tuple(x << grades[i]
                                            for x, i in zip(odd, subset, strict=True)))
                        assert value % (2 << m) == 1 << m
                    break
            else:
                hidden += 1
                assert len({grades[i] for i in indices}) == 1
    assert visible and hidden
    print(f"{visible} visible, {hidden} with equal final grades")


if __name__ == "__main__":
    check_rates()
    check_nested()
