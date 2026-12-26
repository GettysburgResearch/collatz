"""Finite tests of TwoAffine.md. No simulation of undecidability is asserted."""

from itertools import combinations


def check(ok, label):
    if not ok:
        raise AssertionError(label)


def encode(w):
    return 1 + 4**(len(w)+1) + sum(int(bit) * 4**(j+1) for j, bit in enumerate(w))


def default(x):
    return 2*x+2 if x & 1 else x//2


def release(A, t):
    x = (A << t) - 2
    check(x.bit_length() == A.bit_length() + t, "clock length")
    check(2*x + 2 == (A << (t+1)) - 2, "clock update")
    x //= 2
    check(x == (A << (t-1)) - 1, "halving exit")
    for _ in range(t+3*A.bit_length()+10):
        if x == 1:
            return
        check(x % 16 != 14, "possible accidental switch")
        x = default(x)
    raise AssertionError("no arrival")


def windows():
    samples = 0
    for n in range(4, 9):
        Y = 1 << n
        for size in range(3):
            for edits in combinations(range(2, Y, 2), size):
                vals = set()
                for launch in range(1, Y//2 - 1):
                    x, seen, last = launch, set(), 0
                    while x < Y and x not in seen:
                        seen.add(x)
                        if x in edits:
                            last = x
                            x = 2*x+2
                        else:
                            x = default(x)
                    if x >= Y:
                        vals.add(x)
                        check(Y//2 - 2 <= last < Y, "last exceptional input")
                e = sum(x >= Y//2 for x in edits)
                check(len(vals) <= e+1, "entry count")
                samples += 1
    print(f"{samples} small exception sets and levels passed")


if __name__ == "__main__":
    codes = set()
    for m in range(13):
        for z in range(1 << m):
            w = format(z, f"0{m}b") if m else ""
            A = encode(w)
            check(A not in codes, "duplicate input code")
            codes.add(A)
            for t in (4, 5, 15, 32, 137):
                release(A, t)
    print(f"{len(codes)} codes and {5*len(codes)} release trajectories passed")
    windows()
