"""Independent exact-arithmetic replay of the finite turns in ../grid/Turns.md.

Usage: python3 -B replay_turns.py /path/to/slots.bin
Run ../grid/replay.py on that binary first. Standard library, Python 3.10+.
"""

from bisect import bisect_right
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('assertions must be enabled')

# The clocks and remainders at depth i share denominator S*2**i.
# L has denominator T. All box endpoints are integers at these scales.
S = 300000 << 24
T = 100 << 24
C = 99999*(S//100000)
LAST = 125*T//100
EDGE = [(20+i % 20) << (i//20) for i in range(201)]
MAX_GRADE = 5
P = [3**i for i in range(MAX_GRADE+1)]


def admit(mask, low, high, den, q0, q1):
    """Yield all d whose entire grid rectangle is retained.

    [low, high]/den encloses 3**e (w-qL), [q0,q1]/den encloses
    the actual slope 3**e q. Hence v in [d-high/den, d-low/den]
    and u=2v/(3**e q). Use half-open cells even at grid edges.
    """
    first = (high + max((den+15)//16, (q1+63)//64) + den-1)//den
    last = (low + min(32*den, 16*q0) - 1)//den
    for d in range(first, last+1):
        if d % 3 == 0:
            continue
        y = d % 243
        a, b = d*den-high, d*den-low
        i = bisect_right(EDGE, 1280*a//q1)-1
        j = bisect_right(EDGE, 320*a//den)-1
        assert 0 <= i < 200 and 0 <= j < 180
        if not mask[(180*i+j)*243+y]:
            continue
        k = bisect_right(EDGE, 1280*b//q0)-1
        r = bisect_right(EDGE, 320*b//den)-1
        assert i <= k < 200 and j <= r < 180
        if i == k and j == r:
            yield d
        elif mask[(180*k+r)*243+y] and all(
                mask[(180*s+t)*243+y]
                for s in range(i, k+1) for t in range(j, r+1)):
            yield d


def extend(values, v, carry, inc):
    """Compute each legal slot directly at representative n=v.

    For n=v+2j, the output and the new multiple of 243 both
    shift by 243*3**(e+k)*j, leaving the same new offset d.
    Return None for immediate success (slope at most c).
    """
    out = set()
    for e, d in values:
        y = 243*P[e]*v+d
        for k in range(4):
            f = e+k-inc
            if y % 2 == 0 and f <= MAX_GRADE:
                if f == 0:
                    return None
                out.add((f, y//2-243*P[f]*carry))
            y = 3*y+1
    return out


def turn(mask, a, b, lo, hi, target, limit, start=6, seed=()):
    """Prove a single box, returning False if subdivision is needed.

    An empty seed is allowed. Every available pair (e,d) witnesses
    an endpoint of the form 243*3**e*n+d. Here w/den is the
    centered remainder of q(x+1/2+L) after subtracting 243*n.
    """
    visits = 0

    def explore(i, q0, q1, w, values):
        nonlocal visits
        visits += 1
        if visits > limit:
            return False
        den = S << i
        assert 0 < q0 <= q1 and -243*den <= 2*w < 243*den
        if (i and target is not None and w < 0 and
                -w*T >= (target-lo)*q1 and -w*T <= (LAST-hi)*q0):
            return True
        low, high = w*T-q1*hi, w*T-q0*lo
        if i+start >= 6:
            if next(admit(mask, low, high, den*T, q0*T, q1*T), None) is not None:
                return True
        if i == 64:
            return False
        values = set(values)
        if i+start >= 6:
            for e in range(1, MAX_GRADE+1):
                r = P[e]
                for d in admit(mask, low*r, high*r, den*T, q0*T*r, q1*T*r):
                    values.add((e, d))
        for inc, r in enumerate((1, 3)):
            # Intersect the transformed slope interval with [c/3,c].
            low_q = max(q0*r, (C//3) << (i+1))
            high_q = min(q1*r, C << (i+1))
            if low_q > high_q:
                continue
            # Except for the final tier the first step is a departure.
            for v in ((1,) if i == 0 and target is not None else (0, 1)):
                u = w*r+243*den*v
                m = (u+243*den)//(486*den)
                rem = u-486*den*m
                carry = (r-1)*v//2+m
                out = extend(values, v, carry, inc)
                if out is not None and not explore(i+1, low_q, high_q, rem, out):
                    return False
        return True

    return explore(0, a, b, 0, seed)


def cover(mask, a, b, lo, hi, target, depth=0):
    limit = 500 if depth < 6 else 2500 if depth < 16 else 30000
    if turn(mask, a, b, lo, hi, target, limit):
        return 1
    assert depth < 35
    if (b-a)*T >= (hi-lo)*S:
        m = (a+b)//2
        assert a < m < b
        return (cover(mask, a, m, lo, hi, target, depth+1)
                + cover(mask, m, b, lo, hi, target, depth+1))
    m = (lo+hi)//2
    assert lo < m < hi
    return (cover(mask, a, b, lo, m, target, depth+1)
            + cover(mask, a, b, m, hi, target, depth+1))


def starts(mask, x):
    if x == 63:
        # All m>=14, using the signed return to -1 in Clocks.md.
        p = 7*S//10
        assert turn(mask, C//3, p, T//2, T//2, 65*T//100,
                    500000, start=14, seed={(2, -1)})
        assert turn(mask, p, C, T//2, T//2, 65*T//100,
                    500000, start=14, seed={(1, -1)})
    for m in range(2, 14):
        if min(m, 6) != ((x+1) & -(x+1)).bit_length()-1:
            continue
        q = S >> m
        a = 0
        while q*3 <= C:
            a += 1
            q *= 3
        assert C//3 < q <= C
        vals = {(0, -1)}
        for _ in range(m):
            nxt = set()
            for count, z in vals:
                for k in range(4):
                    if z % 2 == 0 and count+k <= a+MAX_GRADE:
                        nxt.add((count+k, z//2))
                    z = 3*z+1
            vals = nxt
        assert all(j > a for j, z in vals)
        seed = {(j-a, z) for j, z in vals}
        assert turn(mask, q, q, T//2, T//2, 53*T//100,
                    500000, start=m, seed=seed), (x, m)


def main():
    table = Path(sys.argv[1]).read_bytes()
    assert len(table) == 200*180*243*8
    for x in reversed(range(64)):
        if x % 8 != 7 and x % 32 != 27:
            continue
        mask = table[x//8::8].translate(bytes((z >> (x % 8)) & 1 for z in range(256)))
        starts(mask, x)
        boxes = []
        for low, high in [(109, None), (84, 109), (65, 84), (53, 65)]:
            target = high*T//100 if high is not None else None
            boxes.append(cover(mask, C//3, C, low*T//100, LAST, target))
        print('Residue', x, 'passed. Boxes by descending tier', boxes, flush=True)
    print('PASS')


if __name__ == '__main__':
    main()
