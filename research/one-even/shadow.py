"""Exact finite graph and shadow checks for Counts.md.

The closure run with --budget 7 can use several hundred MB.
There is no assumption of termination beyond the checked budget.
"""
import argparse
from itertools import product
from math import comb


def ensure(ok):
    if not ok:
        raise ValueError("shadow or graph check failed")


def ordinary(z):
    return 3*z+1 if z % 2 else z//2


def closure(sign, budget):
    sources, seen, cycles = {sign}, set(), {}
    for r in range(budget+1):
        later = set()
        largest = 0
        for z in sources:
            if z in seen:
                continue
            chain = set()
            while z not in seen:
                chain.add(z)
                seen.add(z)
                largest = max(largest, abs(z))
                if z % 2 == 0 and r < budget:
                    later.add(3*z+1)
                z = ordinary(z)
            if z in chain:
                v, a, d, m = z, 0, 0, abs(z)
                while True:
                    m = min(m, abs(v))
                    a += v % 2
                    d += 1-v % 2
                    v = ordinary(v)
                    if v == z:
                        break
                cycles[m] = a, d
        print(sign, r, len(seen), largest, cycles, flush=True)
        expected = {1: (1, 2)} if sign > 0 else dict(
            [(1, (1, 1)), (5, (2, 3)), (17, (7, 11))][:r+1])
        ensure(cycles == expected)
        sources = later


def lift(sign, schedule):
    k = len(schedule)
    x, z, a = 2**k+sign, sign, 0
    for j, slips in enumerate(schedule):
        old = z
        for i in range((old % 2)+2*slips):
            ensure(z % 2 == x % 2)
            x, z, a = 3*x+1, 3*z+1, a+1
        ensure(x % 2 == 0 and z % 2 == 0)
        x, z = x//2, z//2
        ensure(x-z == 3**a * 2**(k-j-1))
        T = ordinary(old) if old % 2 == 0 else ordinary(old)//2
        ensure(z == 9**slips*T+(9**slips-1)//4)
    return x, a, z


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--budget', type=int, default=4)
    args = parser.parse_args()
    for sign in (1, -1):
        for k in range(1, 8):
            counts = [0]*4
            for schedule in product(range(4), repeat=k):
                r = sum(schedule)
                if r <= 3:
                    lift(sign, schedule)
                    counts[r] += 1
            ensure(counts == [comb(k+r-1, r) for r in range(4)])
    print("sign, slips, total states, largest new magnitude, cycle counts")
    closure(1, min(args.budget, 6))
    closure(-1, args.budget)


if __name__ == "__main__":
    main()
