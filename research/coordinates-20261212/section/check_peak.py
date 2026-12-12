"""Reproduce the two rational inequalities in RUNNER_UP.md."""
from fractions import Fraction
from pathlib import Path
from subprocess import check_output, run
from tempfile import TemporaryDirectory


def first_arrivals():
    with TemporaryDirectory() as d:
        exe = Path(d) / 'peak'
        src = Path(__file__).with_name('peak_count.cpp')
        run(['g++', '-O3', '-std=c++17', str(src), '-o', str(exe)], check=True)
        rows = check_output([str(exe)], text=True).splitlines()
    assert len(rows) == 49
    counts = []
    total = 0
    for j, line in enumerate(rows):
        k, count, numer = map(int, line.split())
        assert k == j
        counts.append(count)
        total += count << (48 - j)
        assert total == numer
    assert total == 411580971845982
    # Independent forward check for a smaller budget, including zero steps.
    budget = 14
    freq = [0] * (budget + 1)
    for m in range(1, 1 << budget, 2):
        k, x = 0, m
        while x != 1 and k <= budget:
            if x % 2:
                x = (3*x - 1) // 2
            else:
                k += 1
                x //= 2
        if x == 1 and k <= budget:
            freq[k] += 1
    assert counts[:budget + 1] == freq
    lower = Fraction(total, 1 << 48)
    upper = (lower + Fraction(1, 1 << 11)
             + 2 * Fraction(5, 6)**38 + Fraction(2, 3)**38)
    assert Fraction(14622, 10000) < lower < upper < Fraction(1465, 1000)
    print('C lower, upper:', float(lower), float(upper))


def lower_mass(n=12, s=9, cutoff=23):
    a = [1]
    for _ in range(n):
        q = len(a)
        b = [0] * (3*q)
        for z in range(0, 3*q, 3):
            for v, start in ((z+2, 0), (z+1, 1)):
                u = ((v << (1 + start)) - 1) // 3 % q
                mass = 0
                for e in range(start, cutoff+1, 2):
                    mass += a[u] << (cutoff-e)
                    u = (4*u + 1) % q
                b[v] = mass
        a = b
    v = (3**s * pow(2, -s-1, len(a)) - 1) % len(a)
    value = Fraction(a[v], 1 << (cutoff*n))
    assert value > Fraction(1099, 1000)
    print('P lower at residue', v, 'mod', len(a), ':', float(value))


if __name__ == '__main__':
    first_arrivals()
    lower_mass()
