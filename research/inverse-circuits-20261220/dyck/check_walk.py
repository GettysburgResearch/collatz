"""Exact small checks for Meander, using the simple fair random walk."""
from collections import defaultdict
from fractions import Fraction as F
from math import comb


def p(n, d):
    if abs(d) > n or (n-d) & 1:
        return F()
    return F(comb(n, (n+d)//2), 1 << n)


def killed(n, a, b):
    assert a >= 1 and b >= 1
    return p(n, b-a) - p(n, b+a)


def test(n, h):
    counts = {h: 1}
    for t in range(1, n+1):
        nxt = defaultdict(int)
        for a, mass in counts.items():
            nxt[a+1] += mass
            nxt[a-1] += mass
        assert F(nxt.pop(0, 0), 1 << t) == h * p(t, h) / t
        assert sum(x*v for x, v in nxt.items()) == h*(1 << t)
        for x, v in nxt.items():
            assert killed(t, h, x) == F(v, 1 << t)
        counts = nxt
    for k in range(1, n):
        assert sum(b*p(k, b)/k*killed(n-k, h, b)
                   for b in range(1, k+1)) == h*p(n, h)/n


def check_stop(start, probes, threshold):
    """Stop at a high dyadic distance or at the final probe. Check (8).
    Check (10) after the gap and the mass of prefixes lost in the gap."""
    law = {start: F(1)}
    t = 0
    scored = F()
    expected = F()
    positive = F()
    returned = F()
    for i, probe in enumerate(probes):
        live = defaultdict(F)
        for x, weight in law.items():
            for b in range(1, x+probe-t+1):
                value = weight*killed(probe-t, x, b)
                if not value:
                    continue
                if b*b < threshold**2*probe and i+1 < len(probes):
                    live[b] += value
                    continue
                scored += value*b
                gap = 128*probe
                # The reflected positive-end contribution for a gap hit
                # is exactly the absolute negative contribution.
                excess = sum(a*p(gap, a+b) for a in range(1, gap-b+1))
                returned += value*excess
                expected += value*sum(a*p(gap, a-b)
                                      for a in range(b-gap, b+gap+1, 2))
                positive += value*sum(a*p(gap, a-b)
                                      for a in range(1, gap+b+1))
        law = live
        t = probe
    assert not law and scored == expected == start
    assert returned == positive-start


if __name__ == "__main__":
    for h in range(1, 16):
        test(40, h)
    for h in (1, 3, 6):
        check_stop(h, [1, 2, 4], 2)
    print("reflection, end segment, stopped distance and hidden gap checks passed")
