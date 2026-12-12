"""Check growth.c transcript counts and witnesses, plus optional small full tests.

This reads the recorded joins without recomputing their match counts. Use
the C program itself to independently regenerate a full-size transcript.
"""
from io import StringIO
from math import comb
from pathlib import Path
from subprocess import check_output
from sys import argv


def steps(u):
    """Yield the physical length of each successful edge and the new state."""
    assert u > 0
    while True:
        if u % 2 == 0:
            u = 3*u // 2
            yield 1, u
        elif u % 8 == 7:
            u = (9*u+1) // 8
            yield 3, u
        else:
            break


def length(u):
    return sum(w for w, _ in steps(u))


def leaves(k):
    # First reach binary length k with steps 1 or 3.
    a, b, c = 1, 1, 1
    for _ in range(k):
        a, b, c = b, c, c+a
    return c


def check_witness(root, endpoint, P, p, q, target, L, K):
    assert 0 < root < 2**K
    trace = iter(steps(root))
    span = trits = 0
    while span < P:
        w, u = next(trace)
        span += w
        trits += (w+1)//2
    assert (span, trits) == (p, q)
    while span < p + target:
        w, u = next(trace)
        span += w
    for w, u in trace:
        span += w
    assert (span, u) == (L, endpoint)
    # Independent check of the first actual occurrence of 00 or 010.
    x = 4*root - 1
    parity = []
    for _ in range(L+5):
        parity.append(x % 2)
        x = (x if x % 2 == 0 else 3*x+1) // 2
    first = next(j for j in range(L+3) if parity[j] == 0
                 and 0 in parity[j+1:j+3])
    assert first == L+2


def check(f):
    label, K, lbl, P, tag, extra = next(f).split()
    assert (label, lbl, tag) == ("K", "P", "extra")
    K, P, extra = map(int, (K, P, extra))
    assert 12 <= K <= 90 and 5 <= P <= 51 and P+2 < K and -3 <= extra <= 5
    totals = [0] * 5
    best = max_add = frontier = 0
    for p in range(P, P+3):
        for b in range(int(p>P), p//3+1):
            a, q = p-3*b, p-b
            p0, q0, bits, target, n, ends, calls, zeros, total_add, top_add, top, root, out = (
                map(int, next(f).split()))
            assert (p0, q0) == (p, q)
            assert n == comb(a+b-int(p>P), a) <= 45000000
            t = (n-1).bit_length()
            assert target == K-p+max(0,t+extra) <= 61
            assert bits == min(25,t,target-K+p)
            assert ends == leaves(target) and zeros == int(b==0)
            assert 0 <= calls < 2**K and 0 <= top_add <= total_add <= calls*top_add
            assert top <= p+target+2+top_add
            if calls:
                check_witness(root, out, P, p, q, target, top, K)
                assert p+target+top_add <= top
            else:
                assert top == root == out == 0
            totals = [x+y for x,y in zip(totals, [n, ends, calls, zeros, total_add])]
            frontier = max(frontier, p+target+2)
            max_add = max(max_add, top_add)
            if top > best:
                best, winner, last = top, root, out
    tag, *row = next(f).split()
    assert tag == "Total" and next(f, None) is None
    assert totals[0] == leaves(P) and totals[3] == 1
    assert list(map(int,row)) == [frontier, *totals, max_add, best, winner, last]
    assert frontier < best and length(2**K) == K
    return K, best, winner


if __name__ == "__main__":
    for path in sorted(Path(__file__).parent.glob("growth[0-9]*.txt")):
        with path.open() as transcript:
            print(path.name, *check(transcript))
    if len(argv) > 1:
        for k in [16, 18, 20]:
            mx = max(map(length, range(1,2**k+1)))
            for p, extra in [(8, -1), (9, 0), (11, 1)]:
                output = check_output([argv[1], str(k), str(p), str(extra), "1"], text=True)
                assert check(StringIO(output))[:2] == (k, mx)
            print("direct test", k, mx)
