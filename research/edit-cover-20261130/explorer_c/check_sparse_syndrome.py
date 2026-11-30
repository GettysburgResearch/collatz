"""Independent finite checks of the modular ordinary edit construction."""

from check_grade_projection import distances_to_words, inverse_levels, make_trie
from itertools import product

from sparse_syndrome import EDITS, half_routes, native_path, residue_tables, search_native


def carry_of(bits):
    carry = grade = 0
    for i, bit in enumerate(bits):
        if bit:
            carry = 3 * carry + (1 << i)
            grade += 1
    return carry, grade


def prescribed_scripts():
    checked = 0
    exercised = set()
    for n in range(5):
        for x in range(1, 2 ** n + 1):
            states = native_path(x, n)
            w = tuple(v % 2 for v in states[:-1])
            grades = [0]
            for bit in w:
                grades.append(grades[-1] + bit)
            for t in range(3):
                for types in product(EDITS, repeat=t):
                    m = n + sum(edit.length_shift for edit in types)
                    k = grades[-1] + sum(edit.grade_shift for edit in types)
                    if not (0 <= k <= m):
                        continue
                    modulus = 3 ** k
                    tables = residue_tables(states, grades, types, m, k, modulus)
                    for amount, _, cuts in half_routes(tables, modulus):
                        v = []
                        cursor = 0
                        for cut, edit in zip(cuts, types):
                            v.extend(w[cursor:cut])
                            if edit.output is not None:
                                v.append(edit.output)
                            cursor = cut + edit.consumes
                        v.extend(w[cursor:])
                        carry, actual_grade = carry_of(v)
                        # Equality modulo the full power is tested before
                        # selecting a target, hence covers every target class.
                        if (actual_grade != k or len(v) != m or
                            (amount + carry - (1 << m) * states[-1]) % modulus):
                            raise RuntimeError((w, cuts, types, v, modulus))
                        exercised.update(edit.name for edit in types)
                        checked += 1
    print(f'{checked} prescribed ordered scripts checked against independent carry arithmetic')
    print(f'prescribed edit types exercised: {sorted(exercised)}')


def long_witnesses():
    for n in (100, 300, 1000):
        ancestor = 1
        reversed_bits = []
        for i in range(n):
            odd = (2 * ancestor - 1) // 3
            if i >= 4 and ancestor % 3 == 2 and odd % 3:
                ancestor = odd
                reversed_bits.append(1)
            else:
                ancestor *= 2
                reversed_bits.append(0)
        w = list(reversed(reversed_bits))
        for i in (n // 3, 2 * n // 3):
            w[i] ^= 1
        carry, grade = carry_of(w)
        x = (-carry * pow(3, -grade, 1 << n)) % (1 << n) or (1 << n)
        ans = search_native(x, n, 2, 1)
        if ans is None or len(ans.edits) != 2 or ans.comparator_source != ancestor:
            raise RuntimeError((n, ans))
        states = native_path(x, n)
        if states[-1] == max(states):
            raise RuntimeError('expected a nonrecord example')
        print(f'N={n}, native source {x.bit_length()} bits, comparator {ancestor.bit_length()} bits, exact {ans.edits}')


def main():
    count = 0
    witnesses = 0
    exclusions = 0
    edit_types = set()
    for n in range(7):
        for b in (1, 2, 3, 5, 11):
            tree = make_trie(inverse_levels(b, 2 * n)[-1])
            for x in range(1, 2 ** n + 1):
                states = native_path(x, n)
                word = ''.join(str(i % 2) for i in states[:-1])
                truth = distances_to_words(word, tree)
                for budget in sorted({min(truth, 3), max(0, min(3, truth - 1))}):
                    witness = search_native(x, n, budget, b)
                    actual = None if witness is None else len(witness.edits)
                    if actual != (truth if truth <= budget else None):
                        raise RuntimeError((x, n, b, truth, budget, witness))
                    count += 1
                    if witness is None:
                        exclusions += 1
                    else:
                        witnesses += 1
                        edit_types.update(t for _, t in witness.edits)
    print(f'{count} budgeted decisions: {witnesses} witnesses and {exclusions} exclusions')
    print(f'optimal witness types used: {sorted(edit_types)}')
    # More input bits than the word length; the initial ordinary heights in
    # the syndrome are physical states rather than canonical residues.
    x = (1 << 300) + 27
    for n in (6, 24, 70):
        states = native_path(x, n)
        actual_target = states[-1]
        if search_native(x, n, 0, actual_target) is None:
            raise RuntimeError('exact huge-source replay missing')
        # Changing the target by a multiple of 3^grade also realizes the same
        # word from a different positive initial state.
        modulus = 3 ** sum(v % 2 for v in states[:-1])
        shifted = search_native(x, n, 0, actual_target + modulus)
        if shifted is None or shifted.comparator_source != x + 2 ** n:
            raise RuntimeError('shifted huge-source replay missing')
    print('six large ordinary-source and shifted-target exact cases passed')
    prescribed_scripts()
    long_witnesses()


if __name__ == '__main__':
    main()
