"""Exact finite controls for GAPS.md, with integer arithmetic throughout."""

from check_peers import odd_steps

PAIRS = [
    ("1111110110101101010101011010101110",
     "0111111111100111011101010110100010"),
    ("111111011010110101010101101010110110",
     "011111111110011101110101010110001010"),
]
C = 16
D = 4


def defect(word):
    v = 0
    for j, bit in enumerate(word):
        v = 3*v if bit == "1" else v + 2**j
    return v


def check_word(w, partner):
    assert w.startswith("111111") and "00" not in w
    assert set(w + partner) == {"0", "1"}
    assert len(w) == len(partner) and w.count("1") == partner.count("1")
    assert 64*defect(partner) == 49*defect(w)
    a = []
    for bit in w:
        if bit == "1":
            a.append(1)
        else:
            a[-1] += 1
    p = len(a)
    # Q -> (2^a Q + 1)/3 in reverse order.
    numerator, denominator = C, 1
    for e in reversed(a):
        numerator = (numerator << e) + denominator
        denominator *= 3
    assert (C*denominator - numerator) * 2**D >= (C-1)*denominator

    # At depth j there remain j original odd letters, the initial j.
    cost = [sum(a[:j]) for j in range(p+1)]
    cutoff = [D-1 + cost[j] - j for j in range(p+1)]
    # Least integer h with 2^h * 3^j / 2^cost[j] >= 1.
    lower = [cost[j] - (3**j).bit_length() + 1 for j in range(p+1)]
    assert all(h <= 0 for h in lower)
    visited = 0

    def visit(j, h, v):
        nonlocal visited
        visited += 1
        assert h >= lower[j] and v >= 0
        if not j:
            if h in (1, 2):
                assert v == 1
            else:
                assert v <= C*((1 << h)-1)
            return
        # b larger than this range exits above the next cutoff.
        for b in range(1, cutoff[j]-h+2):
            d = h+b-a[j-1]
            scale = b + max(0, -d) - max(0, -h)
            z = (v << scale) + (1 << max(d, 0)) - (1 << max(-d, 0))
            if z % 3 == 0:
                visit(j-1, d, z//3)

    visit(p, 0, 0)
    for h in range(1, cutoff[p]+1):
        bound = 1 if h <= 2 else C*((1 << h)-1)
        for v in range(1, bound+1, 2):
            visit(p, h, v)
    print(f"Length {len(w)}, defect {defect(w)}, "
          f"companion defect {defect(partner)}, {visited} state visits.")


def test():
    for w, partner in PAIRS:
        check_word(w, partner)
    for j in range(1, 17, 2):
        v = j
        for i in range(1, 100):
            v, cost = odd_steps(j, i)
            assert 3**i <= 8 * 2**cost
            if v == 1:
                break
        assert v == 1
    print("Small-anchor gains through the first visit to one pass.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O")
    test()
