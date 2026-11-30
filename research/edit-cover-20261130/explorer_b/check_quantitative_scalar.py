"""Replay finite normalized deficits, their first crossings, and rounded joins."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "coordinator"))
from normalized_offset import counted_path, inverse_word, optimal_offset


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def compositions(total, length):
    for cuts in combinations(range(1, total), length - 1):
        edges = (0,) + cuts + (total,)
        yield tuple(b - a for a, b in zip(edges, edges[1:]))


def representative(word):
    modulus = 3 ** len(word)
    reward, used = Fraction(0), 0
    for index, exponent in enumerate(word):
        used += exponent
        reward += Fraction(3 ** index, 1 << used)
    residue = reward.numerator * pow(reward.denominator, -1, modulus) % modulus
    return residue if residue % 2 else residue + modulus


def check_near_words():
    thresholds = (0, 1, 2, 5, 17)
    counts = Counter()
    total_words = total_crossings = 0
    for raw in range(1, 15):
        for grade in range(1, min(5, raw) + 1):
            for word in compositions(raw, grade):
                root = representative(word)
                source, actual_raw, beta = inverse_word(root, word)
                require(actual_raw == raw, "native raw clock changed")
                best, winning_word = optimal_offset(root, grade)
                minimum_source, best_raw, _ = inverse_word(root, winning_word)
                deficit = Fraction(1 << raw, 3 ** grade) * (best - beta)
                require(deficit == source - Fraction((1 << raw) * minimum_source, 1 << best_raw),
                        "representative deficit mismatch")
                total_words += 1
                for d in thresholds:
                    if deficit <= d:
                        counts[(raw, grade, root, d)] += 1
                        continue
                    level = root - Fraction(3 ** grade * (source - d), 1 << raw)
                    for j in range(1, grade + 1):
                        middle, clock, score = inverse_word(root, winning_word[:j])
                        if score <= level:
                            continue
                        debt = grade - j
                        require(clock <= raw - 2, "first crossing lost its dyadic margin")
                        rival = middle << (raw - clock)
                        require(rival < 3 ** debt * (source - d), "weak claimed saving")
                        require(not debt or rival % 3, "missing ternary unit")
                        require(counted_path(rival, raw) == (root, grade - debt),
                                "incorrect rival clock")
                        total_crossings += 1
                        break
                    else:
                        raise RuntimeError("strict optimizer did not cross")
    for (_, _, _, d), count in counts.items():
        require(count <= d + 1, "too many near-optimal words in one bucket")
    return {"inverse_words": total_words, "strict_crossings": total_crossings,
            "nonempty_near_buckets": len(counts), "thresholds": thresholds}


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def check_rounded_pairs():
    successes = Counter()
    attempts = Counter()
    for n in range(4096, 8192):
        for raw in (0, 3, 6, 9):
            actual, native_grade = counted_path(n, raw)
            for mode, debt in (("adaptive", native_grade), ("fixed", min(3, raw))):
                numerator = 3 ** debt * n
                high = numerator >> raw
                rival = high - 1
                if debt > 0 and rival % 3 == 0:
                    rival -= 1
                require(rival > 0 and (not debt or rival % 3), "invalid rounded start")
                a, b = actual, rival
                ga, gb = native_grade, debt
                attempts[(raw, mode)] += 1
                for residual in range(65):
                    if (a, ga) == (b, gb):
                        upper_state, upper_grade = counted_path(n, raw + residual)
                        lower_state, lower_grade = counted_path(rival << raw, raw + residual)
                        require(upper_state == lower_state and upper_grade - lower_grade == debt,
                                "recorded join was not the claimed ordinary comparison")
                        require(numerator - (rival << raw) >= (1 << raw), "missing deficit")
                        successes[(raw, mode)] += 1
                        break
                    ga, gb = ga + a % 2, gb + b % 2
                    a, b = step(a), step(b)
    return [{"head": raw, "mode": mode, "pairs": count, "joined_by_residual_64": successes[key]}
            for key, count in sorted(attempts.items()) for raw, mode in (key,)]


if __name__ == "__main__":
    print(json.dumps({"near_words": check_near_words(), "rounded_pairs": check_rounded_pairs()},
                     indent=2, sort_keys=True))
