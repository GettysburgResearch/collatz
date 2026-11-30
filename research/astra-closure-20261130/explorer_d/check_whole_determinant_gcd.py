"""Exact finite replay for the whole-determinant gcd manuscript."""

from collections import Counter
from fractions import Fraction
from itertools import combinations
import json
from math import comb, gcd, isqrt


def check(condition, message):
    if not condition:
        raise ArithmeticError(message)


def divisors(n):
    small = [d for d in range(1, isqrt(n) + 1) if n % d == 0]
    return small + [n // d for d in reversed(small) if d * d != n]


def compose(first, second, modulus):
    a, b = first
    c, e = second
    return (a * c % modulus, (a * e + b) % modulus)


def verify_translations(limit):
    words = 0
    max_length = 0
    for d in range(2, limit + 1):
        if gcd(d, 6) != 1:
            continue
        half = pow(2, -1, d)
        branches = {'A': (half, 0), 'a': (2, 0), 'F': (3 * half, half),
                    'f': (2 * pow(3, -1, d), -pow(3, -1, d))}
        for h in range(d):
            word = ''
            for digit in bin((4 * h) % d)[2:]:
                word = 'a' + word + 'A'
                if digit == '1':
                    word += 'FAfa'
            check(word.count('A') == word.count('a') and
                  word.count('F') == word.count('f'), 'unbalanced word')
            check(len(word) <= 6 * (d - 1).bit_length(), 'translation too long')
            action = (1, 0)
            for letter in word:
                action = compose(action, branches[letter], d)
            check(action == (1, h), 'translation action')
            words += 1
            max_length = max(max_length, len(word))
    return {'modulus_upper_bound': limit, 'balanced_translation_words': words,
            'maximum_observed_word_length': max_length}


def word_minimum(s, k, odd_positions, determinant):
    mask = sum(1 << j for j in odd_positions)
    beta = sum((1 << j) * 3 ** (k - 1 - i) for i, j in enumerate(odd_positions))
    initial = beta
    minimum = beta
    phase = 0
    for i in range(s):
        odd = (mask >> i) & 1
        check(beta % 2 == odd, 'rational parity')
        beta = ((3 * beta + determinant) if odd else beta) // 2
        if beta < minimum:
            minimum, phase = beta, i + 1
    check(beta == initial, 'cycle does not close')
    rotated = (mask >> phase) | ((mask % (1 << phase)) << (s - phase))
    return initial, minimum, rotated


def check_row(s, k):
    determinant = (1 << s) - 3 ** k
    divs = divisors(determinant)
    frequencies = Counter()
    injections = {d: {} for d in divs if d > s + 1}
    seen_minima = set()
    prefix_cases = 0
    for positions in combinations(range(s), k):
        beta, minimum, rotated = word_minimum(s, k, positions, determinant)
        common = gcd(beta, determinant)
        check(gcd(minimum, determinant) == common, 'rotation gcd')
        frequencies[common] += 1
        if rotated in seen_minima:
            continue
        seen_minima.add(rotated)
        for j in range(1, s + 1):
            weight = (rotated % (1 << j)).bit_count()
            check(3 ** weight * (1 << s) >= (1 << j) * 3 ** k, 'minimum slope')
        for d in injections:
            if common % d:
                continue
            q, b = determinant // d, minimum // d
            bound = k * (1 << s)
            check(3 * d * b <= bound, 'physical minimum height')
            j = ((bound + 3 * d - 1) // (3 * d)).bit_length()
            check(j <= s and b < 1 << j, 'invalid binary precision')
            mask = rotated % (1 << j)
            state = b
            for i in range(j):
                odd = (mask >> i) & 1
                check((state & 1) == odd, 'wrong prefix at unreduced denominator')
                state = ((3 * state + q) if odd else state) // 2
            check(injections[d].setdefault(mask, rotated) == rotated,
                  'minimum-prefix collision')
            prefix_cases += 1
    total = comb(s, k)
    check(sum(frequencies.values()) == total, 'incomplete word row')
    model = {d: determinant // d for d in divs}
    for d in reversed(divs):
        model[d] -= sum(model[m] for m in divs if m > d and m % d == 0)
    check(sum(model.values()) == determinant, 'uniform model size')
    if determinant <= 4096:
        truth = Counter(gcd(i, determinant) for i in range(determinant))
        check(model == truth, 'uniform model distribution')
    divisibility_counts = {d: sum(frequencies[m] for m in divs if m % d == 0)
                           for d in divs}
    tv_twice = sum(abs(Fraction(frequencies[d], total) - Fraction(model[d], determinant))
                   for d in divs)
    atoms = divisibility_counts.copy()
    for d in reversed(divs):
        atoms[d] -= sum(atoms[m] for m in divs if m > d and m % d == 0)
    check(atoms == {d: frequencies[d] for d in divs}, 'divisor inversion')
    return {'length': s, 'weight': k, 'determinant': determinant, 'words': total,
            'minimum_phases': len(seen_minima), 'minimum_prefix_injections': prefix_cases,
            'total_variation': str(tv_twice / 2)}


def main():
    rows = [check_row(s, k) for s in range(2, 18) for k in range(1, s)
            if 3 ** k < 1 << s <= (s + 1) * 3 ** k]
    print(json.dumps({'translation_actions': verify_translations(257), 'length_limit': 17,
                      'row_condition': '3^k < 2^s <= (s+1)3^k', 'rows': len(rows),
                      'words': sum(row['words'] for row in rows),
                      'minimum_phases': sum(row['minimum_phases'] for row in rows),
                      'minimum_prefix_injections': sum(row['minimum_prefix_injections'] for row in rows),
                      'largest_sample_row': max(rows, key=lambda row: row['words'])},
                     indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
