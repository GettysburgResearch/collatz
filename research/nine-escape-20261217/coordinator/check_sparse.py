"""Check the positive record decomposition of SPARSE.md with exact tails."""
from fractions import Fraction
from functools import lru_cache
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'nine'))
from check_flux import next_mass
from check_transfer import require


def check(limit=6):
    rows = [[Fraction(1)]]
    for i in range(limit):
        rows.append(next_mass(rows[-1]))

    @lru_cache(None)
    def weak(n, slack, y):
        # The slack in units of 1/4 is 4 times the running gap sum minus 7n.
        require(slack >= 0)
        if slack >= 3 * n:
            return rows[n][y % 3**n]
        cutoff = (3 * n - slack + 3) // 4
        # All gaps > cutoff release every remaining prefix constraint.
        result = rows[n][(y << cutoff) % 3**n] / (1 << cutoff)
        for g in range(1, cutoff + 1):
            v = (y << g) - 1
            t = slack + 4 * g - 7
            if t >= 0 and v % 3 == 0:
                result += Fraction(3, 1 << g) * weak(n-1, t, (v // 3) % 3**(n-1))
        return result

    tested = terms = 0
    for n, row in enumerate(rows):
        modulus = len(row)
        lifted = range(1, 2 * modulus, 2)
        totals = {y: Fraction(0) for y in lifted}
        # Strict record: x < 2^(7n/4) * (2 * 3^n) / 3^n, with
        # the right side increasing as the record length approaches n.
        for x in range(1, 2 << ((7*n + 3)//4), 2):
            y, clock, survival = x, 0, Fraction(1)
            for d in range(n + 1):
                if y < 2 * modulus:
                    require(survival / x == Fraction(3**d, (1 << clock)*y))
                    totals[y] += survival * weak(n-d, 0, x % 3**(n-d)) / x
                    terms += 1
                v = 3*y+1
                a = (v & -v).bit_length()-1
                clock += a
                if 4*clock >= 7*(d+1):
                    break
                survival *= Fraction(3*y, v)
                y = v >> a
        for y in lifted:
            require(totals[y] == row[y % modulus]/y, n, y)
            tested += 1
    return tested, terms


if __name__ == '__main__':
    print('Odd representatives and record terms:', check())
