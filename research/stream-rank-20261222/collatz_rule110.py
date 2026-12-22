"""Exact checker for two streamed Rule 110 generations in ordinary shortcut Collatz.

Run with Python 3.10+ and no dependencies. Use python collatz_rule110.py 0011010011
to print a positive launch and its two rows. Without arguments run all checks.
All large-integer operations are exact. This is a finite certificate plus tests,
not a P-hardness proof. See the accompanying research note for the induction.
"""
from itertools import product
from random import Random
import sys

STATES = ("00", "01", "02", "11", "12", "20", "22")
# (slot length, odd count, first-row date, second-row date, offsets, A, B)
ORDERED = (49, 26, 4, 8, (0, -18, -15, 2159, 2173, 2171, 2174),
           (463870501968277, 390223750879638), (2094496270184, 1761961983513))
REVERSED = (48, 27, 14, 1, (0, 5, 6, 437, 435, 446, 444),
            (152618288242449, 61673812221726), (4134668198885, 1670840060963))


def check(condition, message):
    if not condition:
        raise AssertionError(message)


def rule(a, b, c):
    return (110 >> (4*a + 2*b + c)) & 1


def row(bits):
    return tuple(rule(*t) for t in zip(bits, bits[1:], bits[2:]))


def advance(state, c):
    x, y = map(int, state)
    u = (c, 1, 1-c)[x]
    v = (u, 1, 1-u)[y]
    return str(c*(1+(x != 0))) + str(u*(1+(y != 0))), u, v


def run(n, k):
    """Literal positive-integer iteration, with no masks or changes to n."""
    check(n > 0, "expected a positive start")
    trace = []
    for _ in range(k):
        b = n & 1
        trace.append(b)
        n = (3*n+1)//2 if b else n//2
    return n, trace


def launch(bits, block=ORDERED, h=0, tail=0):
    """An affine residue in the raw bits. No call to Rule 110 or to advance."""
    k, q, _, _, _, A, B = block
    if h < 0 or not 0 <= tail < 1 << h:
        raise ValueError("tail must fit in h bits")
    # Read the next block backwards, using only the raw input.
    mod = 1 << h
    z = tail
    inv = pow(3**q, -1, 1 << (h + k*len(bits)))
    for c in reversed(bits):
        z = A[c] + (((z-B[c])*inv % mod) << k)
        mod <<= k
    return z % mod or mod


def simulate(bits, block=ORDERED, h=0, tail=0):
    k, q, i, j, p, A, B = block
    start = launch(bits, block, h, tail)
    end, trace = run(start, k*len(bits))
    first = tuple(trace[i::k][2:])
    second = tuple(trace[j::k][4:])
    check(first == row(bits), "first generation")
    check(second == row(row(bits)), "second generation")
    check(sum(trace) == q*len(bits), "total odd count")
    state = "00"
    for pos, c in enumerate(bits):
        state, u, v = advance(state, c)
        base = k*pos
        check((trace[base+i], trace[base+j]) == (u, v), "including warmup")
        check(sum(trace[base:base+k]) == q, "slot count")
    check((end-tail-p[STATES.index(state)]) % (1 << h) == 0, "continuation")
    return start, first, second


def certificate(block):
    k, q, i, j, p, A, B = block
    # Verify directly against the Wolfram rule on all triples.
    for a, b, c in product(range(2), repeat=3):
        check((c, 1, 1-c)[b*(1+a)] == rule(a, b, c), "truth table")
    for state, offset in zip(STATES, p):
        for c in (0, 1):
            target, u, v = advance(state, c)
            end, trace = run(A[c]+offset, k)
            check((sum(trace), trace[i], trace[j], end) ==
                  (q, u, v, B[c]+p[STATES.index(target)]), "local identity")


def state_check():
    # Verify all seven states can occur at the same cut after warmup.
    states = {"00"}
    for _ in range(8):
        states = {advance(s, c)[0] for s in states for c in (0, 1)}
    check(states == set(STATES), "reachability")
    def output(s, bits):
        vs = []
        for c in bits:
            s, _, v = advance(s, c)
            vs.append(v)
        return tuple(vs)
    for d in range(1, 8):
        signatures = {tuple(output(s, w) for w in product(range(2), repeat=d))
                      for s in states}
        if len(signatures) == 7:
            return d
    raise AssertionError("state distinction")


def wave_check():
    tiles = ("001110", "1110001110")
    for a, b in product(tiles, repeat=2):
        z = tuple(map(int, a+b))
        check(row(row(row(z))) == z[1:-5], "seven-bit window test")
    A, B = tiles
    for m in (1, 2, 4, 8, 10, 16):
        r = (5*m)//16
        seen = set()
        for word in product((A+B, B+A), repeat=r):
            past = A*m + ''.join(word)
            z = tuple(map(int, past + A*m))
            for _ in range(3*m):
                z = row(z)
            # Output position j in a shrinking row is emitted at input j+6m.
            seen.add(z[len(past)-6*m:len(past)-6*m+5*m])
        check(len(seen) == 2**r, "delayed messages")


def barrier_check():
    # Separate family for the proof about equal clocks and counts.
    A, B = "00110001", "1111000100110001"
    def bits(s):
        return tuple(map(int, s))
    for a, b in product((A, B), repeat=2):
        x = bits(a+b)
        check(row(row(row(row(x)))) == x[6:-2], "four-step shift")
    x, y = "0100110", "0111010"
    check((A+A)[6:13] == x and x[:2] == y[:2] and x[-2:] == y[-2:]
          and row(bits(x)) == row(bits(y)) == bits("10111"), "local collision")
    for d in range(1, 41):
        m = (d+3)//4
        for r in range(2):
            w = A+A+(A+A if r else B)+A
            z = bits(w * (4*m+1))
            # Enough input to keep the shrinking row nonempty.
            z = z[:8*m+18]
            shifted = z[6*m:-2*m]
            for _ in range(4*m):
                z = row(z)
            check(z == shifted, "iterated shift")
    # Sample cuts of a small family, distinguishing phases by the next partial tile.
    m, r = 52, 5
    for depth in (4*m-3, 4*m):
        family = [A+A+''.join(v) for v in product((A+A, B), repeat=r)]
        L = len(family[0])
        check(L <= 2*m-6, "period length")
        for phase in (0, 3, 8, 14, 23, 32, L-1):
            labels = set()
            for w in family:
                end = (2*depth//L+1)*L+phase
                past = (w*(end//L+1))[:end]
                states = [0]*depth
                # Build the canonical state from the past using a pipeline.
                for c in bits(past[-2*depth:]):
                    for j, old in enumerate(states):
                        states[j] = c*(1+(old != 0))
                        c = (c, 1, 1-c)[old]
                pos = phase % 16
                is_B = w[(phase//16)*16] == "1"
                context = ("B", pos) if is_B else ("A", pos % 8)
                key = context, tuple(states)
                check(key not in labels, "periodic state separation")
                labels.add(key)


def test():
    rng = Random(110)
    print("Seven states distinguishable with suffix length", state_check())
    wave_check()
    barrier_check()
    print("Traveling-word checks passed")
    for block in (ORDERED, REVERSED):
        certificate(block)
        count = 0
        for w in range(1, 11):
            for bits in product((0, 1), repeat=w):
                simulate(bits, block, 17, rng.randrange(1 << 17))
                count += 1
        for w in (16, 31, 64, 100, 257, 512, 1024):
            bits = tuple(rng.getrandbits(1) for _ in range(w))
            simulate(bits, block, 64, rng.getrandbits(64))
            count += 1
        print(f"{block[0]} steps per bit, 14/14 local cases, {count} complete launches passed")


if __name__ == "__main__":
    if len(sys.argv) == 1:
        test()
    else:
        w = sys.argv[1]
        if not w or set(w)-set('01'):
            raise SystemExit("Supply a nonempty binary word.")
        X, u, v = simulate(tuple(map(int, w)))
        print("Start (hex)", hex(X))
        print("First row ", ''.join(map(str, u)))
        print("Second row", ''.join(map(str, v)))
