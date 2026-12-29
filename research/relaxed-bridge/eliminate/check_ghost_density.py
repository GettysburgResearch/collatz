"""Exact bounds for the two ternary laws of Ghost.md."""

from fractions import Fraction

from check_density import D as TRITS, POWER, R as CUTOFF, residual, small_union
from check_ghost import D, M, N, P, R
from check_three_density import UNIT, terminal
from signed_potential import require


def data(p, start):
    result = []
    for e in range(CUTOFF):
        power = 1 << e
        lower = (start - p.bound)*power // D
        upper = (start*power - D - 1) // D
        for h in range(lower, upper+1):
            q = start*power - D*h
            if q % 2:
                mark = p.signature(q)
                if mark is not None and mark[1] == 19*e:
                    # The inverse tree takes 2^e*n minus its second input.
                    result.append((e, -h))
    return result


def estimate(p, start, count, size):
    marks = data(p, start)
    require(len(marks) == count)
    covered = small_union(marks)
    require(sum(covered[TRITS]) == size)
    cost = residual(marks, covered, UNIT, terminal)
    upper = 1 - Fraction(size, POWER[TRITS])
    lower = upper - Fraction(cost, UNIT) - Fraction(p.bound, D*2**CUTOFF)
    require(Fraction(456, 1000) < lower <= upper < Fraction(486, 1000))
    print(start, count, size, f"bounds {float(lower):.9f}, {float(upper):.9f}", flush=True)


if __name__ == "__main__":
    estimate(P, M, 701, 274066)
    estimate(R, N, 736, 273438)
