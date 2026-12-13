"""Join the bit intervals and, on request, recompute their exact lattice data."""
from fractions import Fraction as F
from pathlib import Path
from math import ceil
from sys import argv
from lists import G, U, height, receipt
from transfer import RATE

HERE = Path(__file__).resolve().parent
DATA = HERE / "shifts.txt"
MID = 65536
END = 1 << 21


def upper(z, a, b, j, t):
    l, h, m = height(z)
    n = 4*l
    r = m[-1]
    assert 0 <= a <= m[1]-h and 0 <= b <= m[2]-h
    assert r+10 <= h < r+19
    # A signed numerator D satisfies |D| <= 4*l*3^l < 2^d.
    d = r+1+(4*l).bit_length()
    assert d+2 < m[0]
    lists = [(2*4*l+1).bit_length()]
    for k in (a, b):
        # |k_line| < 2^(d-h)+4. For each line at most 1+8*2^k points.
        lines = (1 << (max(d-h, 0)+1)) + 9
        lists.append((lines*((8 << k)+1)).bit_length())
    lists.append((1+(1 << (d+1-r))).bit_length())
    return count(n, j, t, lists)


def count(n, j, t, lists):
    assert n % 4 == 0 and 1600 < n < 10**8
    # At most n*2**(-t) marks. Subset and grade cost <= (t+4)*n*2**(-t).
    assert 8 <= t <= 20
    return ((6*(n+15)).bit_length()+1 + F(n*(t+4), 1 << t)
            + F(RATE[j]*n, 4000) + (F(15, 2) if j == 2 else 6)
            + F(sum(lists), 4))


def margin(low, high, a, b, j, t):
    return F(low, 2)-(8 if high <= MID else 16)-upper(high, a, b, j, t)


def plan():
    low = 2048
    while low < END:
        if low < MID:
            top, j, t = MID, 1, 12
            factor = 1001 if low < 2400 else (1006 if low < 4000 else 1022)
        else:
            top, j, t = END, 2, 15
            factor = 1001 if low < 90000 else (1002 if low < 180000 else 1003)
        high = min(top, low*factor//1000)
        while high > low and margin(low, high, 10, 10, j, t) <= 0:
            high -= 1
        assert high > low, (low, margin(low, low+1, 10, 10, j, t))
        yield low, high, j, t
        low = high


def verify(rows):
    todo = list(plan())
    assert len(rows) == len(todo)
    worst = {}
    for (low, high, j, t), (z, a, b) in zip(todo, rows):
        assert z == high
        for grade, cost in [(1, 12)] + ([(2, t)] if j == 2 else []):
            h = margin(low, high, a, b, grade, cost)
            assert h > 0, (low, high, a, b, h)
            if grade not in worst or h < worst[grade][0]:
                worst[grade] = h, low, high
    print(len(rows), "slabs. Smallest margins in bits", worst)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O")
    if argv[1:] == ["--plan"]:
        print(sum(1 for _ in plan()), "ranges")
    elif argv[1:] == ["--generate"]:
        for _, z, _, _ in plan():
            print(*receipt(z), flush=True)
    else:
        data = [tuple(map(int, s.split())) for s in DATA.read_text().splitlines()]
        verify(data)
        if argv[1:] == ["--lattices"]:
            for row in data:
                assert receipt(row[0]) == row
            print("All exact lattice receipts reproduced")
