"""Finite exact tests of the simultaneous octave criterion. Python 3."""

from collections import Counter
from itertools import combinations, product
from math import prod


def next_odd(x):
    y = 3 * x + 1
    return y // (y & -y)


def v3(e):
    assert e > 0
    d = 0
    while e % 3 == 0:
        d += 1
        e //= 3
    return d


def gaps(z):
    assert list(z) == sorted(set(z))
    assert 0 < z[-1] < 2 * z[0]
    assert all(v % 2 for v in z)
    return [2 * z[0] - z[-1]] + [y - x for x, y in zip(z, z[1:])]


def criterion(z, m):
    if m == 0:
        return True
    d = [v3(v) for v in gaps(z) if v3(v) < m]
    return 0 in d and len(d) == len(set(d))


def lift(z, first=1):
    e = gaps(z)
    d = list(map(v3, e))
    assert d.count(0) == 1
    cut = d.index(0)
    others = {value - 1 for value in d if value > 0}
    target = next(v for v in range(len(z)) if v not in others)
    # Compute only the necessary residue, even for a very high lift.
    modulus = 3 ** (target + 2)
    power = pow(2, first + int(cut > 0), modulus)
    for base in range(first, first + 2 * 3**len(z)):
        if (power * e[cut] - 1) % modulus == 3 ** (target + 1):
            break
        power = 2 * power % modulus
    else:
        raise AssertionError("required exponent not found")
    exps = [base + int(j < cut) for j in range(len(z))]
    w = [((v << a) - 1) // 3 for v, a in zip(z, exps)]
    assert [next_odd(x) for x in w] == list(z)
    ordered = w[cut:] + w[:cut]
    new = gaps(ordered)
    assert v3(new[0]) == target
    assert Counter(map(v3, new[1:])) == Counter(t - 1 for t in d if t > 0)
    assert 3 ** len(z) * prod(new) * (3 * new[0] + 1) == (
        (1 << sum(exps)) * prod(e) * (3 * new[0])
    )
    return ordered


def direct_step(z):
    # Enumerate individual small halving counts without assuming a cyclic cut.
    options = []
    for y in z:
        options.append([((y << a) - 1) // 3 for a in range(1, 5)
                        if (y << a) % 3 == 1])
    for w in product(*options):
        if max(w) < 2 * min(w):
            yield sorted(w)


def sharp(n, m):
    e = [3 ** min(n - 1, m)] + [2 * 3 ** min(j, m) for j in range(n - 1)]
    z = [sum(e)]
    for extra in e[1:]:
        z.append(z[-1] + extra)
    return z


def run():
    one_steps = samples = witnesses = 0
    for size in range(1, 6):
        for z in combinations(range(1, 52, 2), size):
            if z[-1] >= 2 * z[0]:
                continue
            one_steps += 1
            assert criterion(z, 1) == any(direct_step(z))
            for m in range(1, 6):
                samples += 1
                if not criterion(z, m):
                    continue
                assert z[-1] >= sharp(size, m)[-1]
                y = z
                for _ in range(m):
                    y = lift(y)
                    witnesses += 1
    sharp_steps = 0
    for size in range(1, 8):
        for m in range(1, 9):
            y = sharp(size, m)
            assert criterion(y, m)
            expected = (3 ** size - 2 if size <= m + 1
                        else (3 + 4 * (size - 1 - m)) * 3**m - 2)
            assert y[-1] == expected
            if size > m + 1:
                assert not criterion(y, m + 1)
            for _ in range(2 * m if size <= m + 1 else m):
                y = lift(y, first=4)
                sharp_steps += 1
    print(f'{one_steps} direct one-step tests, {samples} set-depth tests')
    print(f'{witnesses} ordinary inverse steps, {sharp_steps} extremal steps')


if __name__ == "__main__":
    run()
