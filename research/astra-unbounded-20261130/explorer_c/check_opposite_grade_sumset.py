"""Exact two-arm sumset counts for a repeated positive-growth parity block."""

from collections import Counter


def grade(value, duration):
    total = 0
    for _ in range(duration):
        bit = value % 2
        total += bit
        value = (3 * value + 1) // 2 if bit else value // 2
    return total


def main():
    duration = 11
    modulus = 2 ** duration
    grades = [grade(value, duration) for value in range(modulus)]
    by_grade = [[value for value in range(modulus) if grades[value] == count]
                for count in range(7, duration + 1)]
    counts = [0] * modulus
    for row in by_grade:
        for first in row:
            for second in row:
                counts[(first + second) % modulus] += 1
    # Independent direct-coordinate reconstruction of every residue count.
    for residue, found in enumerate(counts):
        literal = sum(first_grade >= 7 and
                      first_grade == grades[(residue - first) % modulus]
                      for first, first_grade in enumerate(grades))
        if found != literal or found < 10:
            raise ArithmeticError((residue, found, literal))
    print(f'{modulus} residue sums, ordered splits with equal grade >=7 in {duration} raw steps.')
    print(f'Smallest count {min(counts)}, largest {max(counts)}, total {sum(counts)}.')
    smallest = [i for i, count in enumerate(counts) if count == min(counts)]
    print(f'Residues attaining the minimum: {smallest}.')
    print(f'Individual grade frequencies: {dict(sorted(Counter(grades).items()))}.')


if __name__ == '__main__':
    main()
