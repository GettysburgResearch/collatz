"""Partition and check the finite two-branch descent test."""
import argparse
from functools import cache
from collections import Counter
from pathlib import Path
import subprocess

@cache
def suffix(i, j, h):
    if 3**j < 2**i:
        return 0
    if h <= 0:
        return 1
    return suffix(i + 2, j + 1, h - 2) + suffix(i + 3, j + 2, h - 3)

def groups(K, cap, tail=0):
    paths = Counter({(0, 0): 1})
    for i in range(K + 3):
        for j in range(2*i//3 + 1):
            n = paths[i, j]
            if not n or 3**j < 2**i:
                continue
            if 18*(2*i - 3*j) + 5*(2*j - i) >= cap or i >= K:
                q = min(max((n - 1).bit_length() + tail, 0), 30) if i < K else 0
                h = max(K - i, 0) + q
                assert h <= 116 and n < 2**32-1
                yield (K, cap, i, j, q, n), suffix(i, j, h)
            else:
                paths[i + 2, j + 1] += n
                paths[i + 3, j + 2] += n

def arithmetic():
    # Last positive dilation gap suffices at a given denominator.
    mx = 0
    for k in range(1, 401):
        j = 0
        while 3**(j + 1) < 2**k:
            j += 1
        mx = max(mx, k*2**k//(2**k - 3**j))
    assert mx < 2**16
    for x in range(1, 2**16):
        y = x
        for _ in range(4096):
            if y % 4 == 0:
                y = 3*(y//4)
            elif y % 8 == 7:
                y = 9*(y//8) + 8
            else:
                break
        else:
            raise ArithmeticError(x)
    return mx

def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("K", type=int)
    cli.add_argument("cap", type=int)
    cli.add_argument("--tail", type=int, default=0)
    cli.add_argument("--read", type=Path, help="summarize and check counts from saved transcript")
    args = cli.parse_args()
    assert __debug__ and 16 <= args.K <= 204 and 0 < args.cap <= 2000
    mx = arithmetic()
    src = iter(args.read.read_text().splitlines()) if args.read else None
    totals = [0]*5
    longest = 0
    for params, leaves in groups(args.K, args.cap, args.tail):
        if src is None:
            row = subprocess.check_output(["./join", *map(str, params)], text=True).strip()
            print(row, flush=True)
        else:
            row = next(src)
        cols = list(map(int, row.split()))
        assert len(cols) == 12 and tuple(cols[:6]) == params and cols[6] == leaves
        totals = [x + y for x, y in zip(totals, cols[5:10])]
        longest = max(longest, cols[10])
    summary = " ".join(map(str, ["OK", mx, *totals, longest]))
    if src is not None:
        assert summary == next(src) and next(src, None) is None
    print(summary)

if __name__ == "__main__":
    main()
