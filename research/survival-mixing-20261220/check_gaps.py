"""Exact finite checks of GAPS and RELATIVE.

The small scan thresholds deliberately differ from the asymptotic proof.
They exercise overlapping skips. No simulated frequency estimate is used.
"""
from itertools import product
from math import prod
from random import Random


def gap_product(code):
    """Multiplicative version of the gap cost using base 2 per nonzero."""
    cost, gap = 2, 0
    for z in code:
        if z:
            cost *= 2*(1+gap)
            gap = 0
        else:
            gap += 1
    return cost*(1+gap)


def test_cost():
    # Three adjacent windows. Every one must contain a nonzero entry.
    total = 0
    windows = [w for w in product((0, 1), repeat=5) if any(w)]
    for a, b, c in product(windows, repeat=3):
        assert prod(map(gap_product, (a, b, c))) <= gap_product(a+b+c)**2
        total += 1
    return total


def scan(steps):
    """1 designates an R carry and 2 an F carry, 0 a zero."""
    n = len(steps)
    # Independent forward labels for all zero steps.
    labels = [None]*n
    start = None
    for i, s in enumerate(steps):
        if s:
            start = i
        else:
            labels[i] = start

    hidden = set()
    parts = {}
    t, marked = n, 0
    while t:
        i = t-1
        while i >= 0 and steps[i] == 0:
            i -= 1
        if i < 0:
            break
        length = t-1-i
        assert all(labels[j] == i for j in range(i+1, t))
        if steps[i] == 1:
            assert i not in parts
            parts[i] = length
        if steps[i] == 1 and length >= 2:
            # Amplify H at these small sizes to hit nontrivial overlap.
            H = 1 + length.bit_length()
            new = max(0, i+1-H)
            assert not hidden.intersection(range(new, i))
            hidden.update(range(new, i))
            marked += 1
            t = new
        else:
            t = i
    overlap = 0
    for i, s in enumerate(steps):
        if s != 1:
            continue
        skipped = sum(labels[j] == i for j in hidden)
        length = labels.count(i)
        assert length == skipped + parts.get(i, 0)
        assert i not in hidden or i not in parts
        assert 1+length <= (1+parts.get(i, 0)) * 2**skipped
        overlap += bool(skipped and parts.get(i, 0))
    return marked, overlap


def test_scan():
    marks = overlap = 0
    for steps in product(range(3), repeat=11):
        a, b = scan(steps)
        marks += a
        overlap += b
    assert marks and overlap
    return 3**11, marks, overlap


def center(h, mod):
    return (h + mod//2) % mod - mod//2


def backward(g, b, pairs):
    for count in pairs:
        b -= count
        m = 3**b
        u = center(g*pow(4, -1, m), m)
        z, rem = divmod(g-4*u, m)
        assert rem == 0 and abs(z) <= 6
        if z % 4:
            assert g % 4
        elif z:
            assert 9*abs(g) >= 2*3**(b+count)
        yield z
        g = u


def test_count():
    # Manufacture full zero runs of length d, with a fixed terminal
    # count B. The preceding H transitions are independent of Q. We
    # deliberately vary H freely, as permitted by the arithmetic step.
    rng = Random(252)
    tests = collisions = 0
    for d in [23, 57, 96]:
        B = 5*d+32
        for H in range(2, 8):
            block = [rng.randrange(3) for _ in range(H)]
            for G in (-53, -6, 1, 2, 7, 18):
                g = G * 4**d
                assert ((abs(g) & -abs(g)).bit_length()-1)//2 == d
                seen = {}
                for Q in range(2*d+1):
                    pairs = [2]*(Q//2) + [1]*(Q%2)
                    pairs += [0]*(d-len(pairs))
                    rng.shuffle(pairs)
                    code = tuple(backward(g, B, pairs+block))
                    assert not any(code[:d]) and code[d] % 4
                    key = code[d:]
                    if key in seen:
                        diff = Q-seen[key]
                        assert diff % 2**(2*H-3) == 0
                        if G % 2:
                            assert diff % 2**(2*H-2) == 0
                        collisions += 1
                    seen[key] = Q
                    tests += 1
    assert collisions
    return tests, collisions


if __name__ == "__main__":
    print("window triples", test_cost())
    print("strings, marked scans, split R runs", test_scan())
    print("reverse histories, matching lists", test_count())
