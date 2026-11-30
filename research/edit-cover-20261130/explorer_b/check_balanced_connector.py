"""Finite arithmetic and alignment checks for UNIFORM_STRICT_HALF_EDIT_COVER."""
from collections import Counter
from fractions import Fraction
from itertools import product
import json
import random


def require(ok, message):
    if not ok:
        raise ArithmeticError(message)


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def walk(n, length):
    bits = []
    for _ in range(length):
        bits.append(n % 2)
        n = step(n)
    return tuple(bits), n


def inverse(n, bits):
    for bit in reversed(bits):
        if bit:
            if n % 3 != 2:
                return None
            n = (2 * n - 1) // 3
        else:
            n *= 2
        require(n > 0, "inverse positivity")
    return n


def check_payloads():
    count = 0
    negatives = 0
    marked = 0
    for h in range(1, 9):
        # Enumerate one positive CRT witness per payload, with native origin 1 mod 3.
        examples = {}
        for z in range(1, 3 * (1 << (h + 3)) + 1, 3):
            v, target = walk(z, h + 2)
            if v[0] == v[-1] == target % 2 == 1:
                examples[v[1:-1]] = (v, z, target)
        require(len(examples) == 1 << h, "CRT payload coverage")
        for v, z, target in examples.values():
            a = sum(v)
            require(target % 3 == 2, "terminal unit")
            marked += 1
            for direction in (-1, 0, 1):
                # Move the reference pair up first so a strictly negative lift is feasible.
                k = h + 3
                lift = 2 * 3 ** k
                z_ref = z + 2 ** (h + 2) * lift // 3 ** a
                t_ref = target + lift
                new_target = t_ref + direction * lift
                new_z = z_ref + 2 ** (h + 2) * (new_target - t_ref) // 3 ** a
                require(inverse(new_target, v) == new_z, "payload lift")
                require(new_z % 6 == 1 and walk(new_z, h + 2) == (v, new_target),
                        "positive marked replay")
                negatives += direction < 0
                count += 1
    return {"payloads": marked, "signed_lift_replays": count, "negative_lifts": negatives}


def balanced_inverse_blocks(target, half):
    """Enumerate actual fixed-grade blocks, far state an odd positive unit."""
    stack = [(target, (), 0)]
    while stack:
        y, reverse_bits, grade = stack.pop()
        remaining = 2 * half - len(reverse_bits)
        if not remaining:
            if grade == half and y % 2 and y % 3:
                yield y, reverse_bits[::-1]
            continue
        if grade + remaining > half:
            stack.append((2 * y, reverse_bits + (0,), grade))
        if grade < half and y % 3 == 2:
            n = (2 * y - 1) // 3
            if n % 3:
                stack.append((n, reverse_bits + (1,), grade + 1))


def check_actual_blocks():
    total = 0
    with_both_branches = 0
    counts = Counter()
    for b in (1, 5, 7, 11, 17, 23, 101):
        for half in range(1, 13):
            for z, connector in balanced_inverse_blocks(b, half):
                require(walk(z, 2 * half) == (connector, b), "unwind connector")
                require(sum(connector) == half, "connector grade")
                total += 1
                for h in range(1, 5):
                    for u in product((0, 1), repeat=h):
                        v = (1,) + u + (1,)
                        source = inverse(z, v)
                        if source is None or source % 3 != 1:
                            continue
                        require(walk(source, len(v + connector)) == (v + connector, b),
                                "complete tagged ordinary path")
                        counts[b] += 1
                        with_both_branches += 1
    require(with_both_branches > 0, "actual payload check vacuous")
    return {"balanced_connectors": total, "two_part_paths": with_both_branches,
            "two_part_paths_by_target": dict(counts)}


def check_shift_windows():
    cases = 0
    means = 0
    rng = random.Random(224)
    for length in (2, 4, 6, 8):
        for shifts in (1, 2, 3, 4):
            width = length + shifts - 1
            texts = list(product((0, 1), repeat=width))
            connectors = [c for c in product((0, 1), repeat=length) if sum(c) * 2 == length]
            for w in rng.sample(texts, min(60, len(texts))):
                for c in connectors:
                    errors = [sum(a != b for a, b in zip(c, w[k:k + length]))
                              for k in range(shifts)]
                    hist = [sum(w[j:j + shifts]) for j in range(length)]
                    require(sum(errors) == sum((shifts - v if bit else v) for bit, v in zip(c, hist)),
                            "transposed window costs")
                    for p in (Fraction(0), Fraction(1, 3), Fraction(sum(w), len(w)), Fraction(1)):
                        bound = Fraction(length, 2) + sum(abs(Fraction(v, shifts) - p)
                                                          for v in hist)
                        require(Fraction(sum(errors), shifts) <= bound and min(errors) <= bound,
                                "balanced average")
                        means += 1
                    cases += 1
    return {"windows": cases, "rational_centers": means}


def cell_means(bits, size):
    return [Fraction(sum(bits[j:j+size]), size)
            for j in range(0, len(bits), size) for _ in range(size)]


def check_energy():
    rng = random.Random(20261130)
    cases = 0
    for bits in ([j % 2 for j in range(256)], [int(j >= 128) for j in range(256)],
                 [j.bit_count() % 2 for j in range(256)],
                 [int((j // 9) % 3 > 0) for j in range(256)],
                 *[[rng.randrange(2) for _ in range(256)] for _ in range(12)]):
        levels = [cell_means(bits, 2 ** k) for k in range(9)]
        energy = sum(sum((a-b)**2 for a, b in zip(cells, parents))
                     for cells, parents in zip(levels, levels[1:]))
        require(energy == sum(a*a for a in levels[0])-sum(b*b for b in levels[-1]),
                "telescoping energy")
        for coarse in (8, 16, 32):
            for fine in (1, 2, 4):
                f = cell_means(bits, fine)
                for start in range(0, 256, coarse):
                    p = Fraction(sum(bits[start:start + coarse]), coarse)
                    for h in (1, 2, 3, 5):
                        j_range = range(start, start + coarse - h + 1)
                        loss = sum(abs(Fraction(sum(bits[j:j+h]), h)-p) for j in j_range)
                        bound = Fraction(2*fine*len(j_range), h) + sum(
                            abs(v-p) for v in f[start:start+coarse])
                        require(loss <= bound, "fine cells to sliding means")
                        cases += 1
    return {"nested_texts": 16, "fine_cell_windows": cases}


if __name__ == "__main__":
    print(json.dumps({"payloads": check_payloads(), "arithmetic_blocks": check_actual_blocks(),
                      "shift_lemma": check_shift_windows(), "energy": check_energy()},
                     sort_keys=True, indent=2))
