"""Exhaustive finite checks on the multi-date shortcut sieve data."""
from itertools import combinations
from math import gcd

from check_prime_ray import step, word_data


def main():
    pair_count = congruence_count = tuple_count = 0
    primes = (5, 7, 11, 13)
    for length in range(1, 10):
        for residue in range(1 << length):
            states = [residue]
            grades = [0]
            bits = 0
            for date in range(length):
                bit = states[-1] % 2
                bits |= bit << date
                grades.append(grades[-1] + bit)
                states.append(step(states[-1]))
            dates = [i for i in range(length) if states[i] % 2] + [length]
            slopes = {i: (1 << (length-i))*3**grades[i] for i in dates}
            for i in dates:
                assert gcd(slopes[i], states[i]) == 1
            for i, j in combinations(dates, 2):
                segment = (bits >> i) % (1 << (j-i))
                grade, intercept = word_data(segment, j-i)
                assert 0 < intercept < 3**(j-i)
                assert grade == grades[j]-grades[i]
                determinant = slopes[i]*states[j]-slopes[j]*states[i]
                assert determinant == (1 << (length-j))*3**grades[i]*intercept
                pair_count += 1
                for p in primes:
                    ix = (-states[i]*pow(slopes[i], -1, p)) % p
                    jx = (-states[j]*pow(slopes[j], -1, p)) % p
                    assert (ix == jx) == (intercept % p == 0)
                    congruence_count += 1
            for subset in combinations(dates, 3):
                for p in primes:
                    roots = {(-states[i]*pow(slopes[i], -1, p)) % p for i in subset}
                    collisions = any(
                        (slopes[i]*states[j]-slopes[j]*states[i]) % p == 0
                        for i, j in combinations(subset, 2)
                    )
                    assert (len(roots) < 3) == collisions
                    tuple_count += 1
    print('positive two-date determinants', pair_count)
    print('local coincidence equivalences', congruence_count)
    print('three-date local sieve profiles', tuple_count)


if __name__ == '__main__':
    main()
