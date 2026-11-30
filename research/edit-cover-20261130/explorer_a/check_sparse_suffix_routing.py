"""Exact small modular covering thresholds and ordinary physical replays."""

from itertools import product
import json


def verify(condition, message):
    if not condition:
        raise RuntimeError(message)


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def inverse_word(word, end):
    for bit in reversed(word):
        if bit == "1":
            if end % 3 != 2:
                return None
            end = (2*end-1)//3
        else:
            end *= 2
    return end


def numerator(word):
    value = 0
    for j, bit in enumerate(word):
        if bit == "1":
            value = 3*value+2**j
    return value


def full_thresholds(a, max_grade):
    # At fixed prefix precision a, row g is reduced modulo 3^(a+g).
    mod = [3**(a+g) for g in range(max_grade+1)]
    rows = [{0}] + [set() for _ in range(max_grade)]
    thresholds = {}
    clock = 0
    while len(thresholds) != max_grade:
        for g in range(max_grade, 0, -1):
            if g in thresholds:
                continue
            term = pow(2, clock, mod[g])
            rows[g].update((3*v+term) % mod[g] for v in rows[g-1])
            if len(rows[g]) == 2*mod[g]//3:
                thresholds[g] = clock+1
        clock += 1
    verify(thresholds[1] == 2*3**a, f'wrong one-letter threshold at grade {a}')
    return [thresholds[g] for g in range(1, max_grade+1)]


def main():
    counts = {"one_substitution_ordinary_replays": 0, "insertion_identities": 0}
    for length in range(8):
        for letters in product("01", repeat=length):
            w = "".join(letters)
            a = w.count("1")
            q = 3**a
            r = (numerator(w)*pow(2**length, -1, q)) % q
            s = 2*q
            logs = {pow(2, m, 3*q): m for m in range(s)}
            verify(len(logs) == s, f'wrong order of two at prefix {w!r}')
            for b in range(1, 22):
                if b % 3 == 0:
                    continue
                for size in (s, s+3):
                    m = logs[(pow(2, size, 3*q)*b-3*r) % (3*q)]
                    z, rem = divmod(2**size*b-2**m, 3)
                    verify(rem == 0 and z >= 1 and z % q == r,
                           f'invalid middle value at {(w, b, size, m)}')
                    y = inverse_word(w, z)
                    verify(y is not None, f'no legal positive inverse at {(w, z)}')
                    for bit in w:
                        verify(y % 2 == int(bit), f'wrong replay parity at {(w, y, bit)}')
                        y = step(y)
                    verify(y == z, f'wrong middle landing at {(w, b, y, z)}')
                    # The length-m even run is followed by exactly the
                    # selected odd departure and the final even run.
                    verify(z % (2**m) == 0 and (z >> m) % 2 == 1,
                           f'wrong initial even run at {(w, b, size, m)}')
                    verify(step(z >> m) == b << (size-m-1),
                           f'wrong final even run at {(w, b, size, m)}')
                    counts["one_substitution_ordinary_replays"] += 1
    for x in range(1, 120):
        states = [x]
        word = ""
        for _ in range(22):
            word += str(states[-1] % 2)
            states.append(step(states[-1]))
        a = word.count("1")
        base = numerator(word)
        for j, value in enumerate(states):
            q = word[:j].count("1")
            candidate = 2*base-3**a*x+2**j*3**(a-q)*(value+1)
            verify(candidate == numerator(word[:j]+"1"+word[j:]),
                   f'wrong insertion numerator at source {x}, position {j}')
            counts["insertion_identities"] += 1
    table = {a: full_thresholds(a, 4) for a in range(1, 7)}
    print(json.dumps({"checks": counts,
                      "all_unit_targets_minimal_suffix_lengths_by_grade": table,
                      "suffix_grades_in_order": [1, 2, 3, 4]}, indent=2))


if __name__ == "__main__":
    main()
