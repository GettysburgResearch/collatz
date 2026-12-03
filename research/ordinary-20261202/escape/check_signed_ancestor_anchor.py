"""Exact rational-anchor elimination for signed Collatz ancestors above w=23."""
from bisect import bisect_left
from fractions import Fraction
import sys

SHIFTS = ((0, 0), (1, 0), (-1, 0), (-1, 1))

def arrival(m, max_odd):
    ticks = odd = 0
    while True:
        evens = (m & -m).bit_length() - 1
        ticks += evens
        m >>= evens
        if m == 5:
            return ticks, odd
        if odd >= max_odd or m in (1, 17):
            return None
        odd += 1
        m = 3 * m - 1

def run(depth):
    precision = 3**depth
    powers = [1]
    while powers[-1] <= 8 * precision:
        powers.append(3 * powers[-1])
    # A pair of integer powers represents the exact bounds on (9/8)^r.
    powers_98 = [(8, 9), (1, 1)]
    total_roots = total_traces = total_grades = 0
    for grade in range(1, precision.bit_length()):
        grade_two = 1 << grade
        big = 8 * grade_two
        for valuation in range(max(1, bisect_left(powers, (grade_two + 2) // 3)),len(powers)):
            power = powers[valuation]
            if power >= big:
                break
            for unit in range(1, (big-1)//power+1, 2):
                if unit % 3 == 0:
                    continue
                anchor = big - unit*power
                if 16*anchor > 9*grade_two:
                    continue
                # (2/3)(9/8)^r <= 2^L/(3 q0) <= (3/2)(9/8)^r.
                # Equivalently 2*2^L/(9q0) <= (9/8)^r <= 2^L/(2q0).
                while powers_98[-1][0] * 2 * anchor <= powers_98[-1][1] * grade_two:
                    n, d = powers_98[-1]
                    powers_98.append((9*n, 8*d))
                total_grades += 1
                for idx, (num, den) in enumerate(powers_98):
                    r = idx-1
                    if 9*anchor*num < 2*grade_two*den:
                        continue
                    if 2*anchor*num > grade_two*den:
                        break
                    for odd in range(3+2*r):
                        primitive = 2+2*r-odd
                        centered = anchor*3**primitive
                        for shift, valuation_two in SHIFTS:
                            m = (centered << valuation_two) + shift
                            ticks = grade+valuation_two-1+3*r
                            if m < 5 or ticks < odd:
                                continue
                            total_roots += 1
                            if arrival(m,odd) != (ticks,odd):
                                continue
                            total_traces += 1
                            k = min(depth,valuation+1)
                            if grade_two > 3**k:
                                continue
                            # Equality is impossible for L >= 1, but retain its exact test.
                            if grade_two == 3**k and m-shift <= 2**valuation_two*3**(primitive-1+k):
                                continue
                            raise AssertionError(('actual witness',depth,m,r,shift,ticks,odd,valuation,grade))
    print(f'depth={depth} max_L={precision.bit_length()-1} traces={total_traces} distinct_unwound_grades={total_grades} roots_tested={total_roots} max_r_checked={len(powers_98)-2}')
if __name__ == '__main__':
    run(int(sys.argv[1]))
