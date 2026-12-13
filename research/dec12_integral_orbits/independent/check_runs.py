"""Finite checks for RUNS. The asymptotic separation is a written input."""

from itertools import product
from math import log2

from check_binary import numerator


def select(mask, length, J, gamma):
    """Least weighted mismatch against at most J active runs."""
    inf = length*(1+gamma)+1
    on, off = [inf]*(J+1), [0]+[inf]*J
    for i in range(length):
        a = mask >> i & 1
        newoff = [min(x, y)+a for x, y in zip(off, on)]
        newon = [inf]+[min(off[j-1], on[j])+gamma*(1-a)
                       for j in range(1, J+1)]
        off, on = newoff, newon
    return min(min(on), min(off))


def cut_check():
    gamma, rho, p = log2(3), .52, .8
    tau = gamma*(1-p*(1-rho))
    n, J = 7, 2
    allowed = [v for v in range(2**n)
               if (v & ~(v << 1)).bit_count() <= J]
    for a in range(2**n):
        count = [(a % 2**i).bit_count() for i in range(n+1)]
        E = max(x-p*i for i, x in enumerate(count))
        M = max(x-gamma*(i-(1-rho)*x) for i, x in enumerate(count))
        assert M <= max(0, p-tau)*n+(1+gamma*(1-rho))*E+1e-12
        ref = min((a & ~v).bit_count()+gamma*(v & ~a).bit_count()
                  for v in allowed)
        assert abs(ref-select(a, n, J, gamma)) < 1e-12

    for widths in product(range(4), repeat=4):
        for increments in product(range(3), repeat=4):
            e = [sum(widths[:j])-sum(increments[:j]) for j in range(5)]
            M = max(e)
            v = [max(0, sum(widths[:j])-M) for j in range(5)]
            for j in range(4):
                assert 0 <= v[j+1]-v[j] <= widths[j]
                assert v[j+1] <= sum(increments[:j+1])
            assert v[4] == sum(widths)-M


def piece_sum(bits, lengths):
    """The ordinary piece contributions, before taking any residues."""
    total, grade = numerator(bits, sum(lengths))
    parts, grades = [], []
    s, r = 0, 0
    for length in lengths:
        d, q = numerator((bits >> s) % 2**length, length)
        r += q
        parts.append(2**s*3**(grade-r)*d)
        grades.append(q)
        s += length
    assert sum(parts) == total and r == grade
    return parts, tuple(grades)


def decode_blocks():
    """Remove known contributions from the right, including summed inputs."""
    lengths = [2, 1, 3, 2]
    groups = {}
    for w in range(2**sum(lengths)):
        values, grades = piece_sum(w, lengths)
        groups.setdefault(grades, []).append(values)
    for grades, rows in groups.items():
        for left, right in product(rows, repeat=2):
            values = [a+b for a, b in zip(left, right)]
            obs = sum(values) % 3**sum(grades)
            for j in range(len(grades)-1, -1, -1):
                power = 3**sum(grades[j+1:])
                assert (obs-values[j]) % (power*3**grades[j]) == 0
                obs -= values[j]


def main():
    cut_check()
    decode_blocks()
    print("RUNS finite checks passed")
    for r in (.55, .57, .60, .61, .62):
        p, tau = (1-r)/(1-3**(-r)), r*log2(3)
        print(f"r={r:.3f}  p={p:.6f}  RHS of (2)={min(p,tau)-p*tau:.6f}")


if __name__ == "__main__":
    main()
