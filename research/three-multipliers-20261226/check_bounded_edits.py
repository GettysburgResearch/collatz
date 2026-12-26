"""Finite pilot of the bounded-correction construction. Standard library only.

The finite schedule uses the accurate pair 3^665, 2^1054 and an explicit
switch, rather than the large tower and universal-machine simulation.
The rounding and the ordinary transitions are tested by exact arithmetic.
"""

from collections import Counter


def check(ok, label):
    if not ok:
        raise AssertionError(label)


def T(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def round_residue(numer, shift, residue):
    # Round numer / 2^shift to the closest integer congruent to residue mod 12.
    scale = 1 << shift
    q, r = divmod(numer - residue * scale, 12 * scale)
    return 12 * (q + int(r > 6 * scale)) + residue


def trial():
    B, R, Q, H = 4, 10, 665, 1054
    a = 2 * Q - H - B + R
    s = H + B - R - Q
    check((a, s) == (282, 383), "pilot dates")
    check((a+s, a+2*s) == (Q, H+B-R), "powers")
    check(abs((3**Q << R) - (1 << (H+R))) * 8 < 1 << H, "terminal error")
    starts, pairs, tests = {}, {}, []

    # The extra computation tracks include the exact coincidence
    # 2^4 (3/2)^a (3/4)^2 = 2^2 (3/2)^(a+2).
    for b in (2, 4, 6, 8):
        for t in range(max(16, 1 << b), a + s + 1):
            is_switch = b == B and t == a
            x = round_residue(3**t << b, t, 5 if is_switch else 11)
            starts[(b, t)] = x

    for r in range(1, s):
        starts[(0, r)] = round_residue(3**(a+r) << B, a+2*r, 1)
    starts[(0, s)] = 1 << R
    check(len(starts) == len(set(starts.values())), "unique starts")
    for label, x in starts.items():
        b, t = label
        if label == (B, a):
            dest, k = (0, 1), 2
        elif b == 0 and t < s:
            dest, k = (0, t+1), 2
        elif b and t < a + s:
            dest, k = (b, t+1), 1
        else:
            continue
        y = starts[dest]
        partner, rem = divmod((y << k) - 1, 3)
        check(not rem and partner > 0 and x % 4 == partner % 4, "partner")
        check(abs(x - partner) <= 12, "bounded displacement")
        check(x not in pairs and partner not in pairs, "disjoint pairs")
        pairs[x], pairs[partner] = partner, x
        tests.append((x, k, y))

    def W(x):
        return T(pairs.get(x, x))

    corrections = Counter()
    for x, partner in pairs.items():
        check(pairs[partner] == x, "involution")
        check(x & 1 and W(x) % 3 == 2, "ordinary odd image")
        delta = W(x) - T(x)
        check(delta in range(-18, 19, 6), "allowed correction")
        corrections[delta] += 1
    for x, k, y in tests:
        for _ in range(k):
            x = W(x)
        check(x == y, "realized edge")

    x = starts[(B, 16)]
    tau = a - 16 + 2 * s + R
    for _ in range(tau):
        check(x != 1, "no early arrival")
        x = W(x)
    check(x == 1 and W(W(x)) == 1, "first visit and cycle")
    print(f"{len(tests)} prescribed edges, {len(pairs)} paired or fixed arguments")
    print(f"first arrival at 1 after {tau} steps")
    print("corrections", sorted(corrections.items()))


if __name__ == "__main__":
    trial()
