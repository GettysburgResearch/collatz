"""Finite controls for MIDDLE_BITS.md. Python 3.11, exact arithmetic.

The small experiment fixes its own parameters, separate from the
asymptotic constants in the proof.
"""

from fractions import Fraction as F
from itertools import combinations

L = 18
H = 32
S = 2**L
M_BITS = 11
B_BITS = 2
M = 2**M_BITS
B = 2**B_BITS
DATES = (32, 38, 44, 51, 57, 63)


def path(x):
    out = [x]
    for _ in range(2*H):
        v = 3*x+1
        x = v//(v & -v)
        if x < S:
            return None
        out.append(x)
    return out


def shifted_int(x, n):
    return F(x << n) if n >= 0 else F(x, 1 << (-n))


def aligned(xs):
    g = 0
    product = F(1)
    r, w, bits = [], [], []
    for t, x in enumerate(xs):
        clock = (3**t).bit_length()-1
        v = x.bit_length()-1
        rt = shifted_int(x, g-clock)
        assert rt == F(3**t, 2**clock)*xs[0]*product
        y = shifted_int(x, L-v)
        assert S <= y < 2*S
        assert S <= rt < 5*S
        weight = rt/y
        assert weight in (1, 2, 4)
        probe = (x >> (v-L+M_BITS-B_BITS)) % B
        assert probe == (B*y//M) % B
        r.append(rt)
        w.append(int(weight))
        bits.append(probe)
        v = 3*x+1
        g += (v & -v).bit_length()-1
        product *= F(v, 3*x)
    return r, w, bits


def main():
    assert all(H <= t < 2*H for t in DATES)
    assert all((i-j)**2 >= H for i, j in combinations(DATES, 2))
    paths = {}
    aligned_steps = 0
    for x in range(S+1, 2*S, 2):
        xs = path(x)
        if xs is None:
            continue
        r, w, bits = aligned(xs)
        for t in range(H, 2*H):
            for h in range(1, 2*H-t+1):
                diff = (3**(t+h)).bit_length()-(3**t).bit_length()
                predicted = F(3**h, 2**diff)*r[t]
                assert 0 <= r[t+h]-predicted <= 10*h
                aligned_steps += 1
        paths[x] = r, w, bits
    assert len(paths) == 87
    collisions = 0
    minimum = len(DATES)
    for x, z in combinations(paths, 2):
        rx, wx, bx = paths[x]
        rz, wz, bz = paths[z]
        for t in DATES:
            if bx[t] == bz[t]:
                u = (4//wx[t]*rx[t] - 4//wz[t]*rz[t])/(4*M)
                assert abs(u-round(u)) < F(1, B)
                collisions += 1
        if x % 8 != z % 8 or (2*x < 3*S) != (2*z < 3*S):
            continue
        for u in (1, 2, 4):
            for v in (1, 2, 4):
                assert abs(u*x-v*z) >= 8
        distance = sum(bx[t] != bz[t] for t in DATES)
        minimum = min(minimum, distance)
    assert minimum == 2
    # All launches are still identified after any single erased probe.
    for erased in DATES:
        answers = {
            (x % 8, 2*x < 3*S, *(bits[t] for t in DATES if t != erased))
            for x, (_, _, bits) in paths.items()
        }
        assert len(answers) == len(paths)
    print("launches, aligned steps, equal-bin implications",
          len(paths), aligned_steps, collisions)
    print("dates, total bits, minimum distance given launch bits",
          DATES, 4+B_BITS*len(DATES), minimum)


if __name__ == "__main__":
    main()
