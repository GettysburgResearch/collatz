#!/usr/bin/env python3
"""Exact shifted 12-trit test for THREE.md, based on check_triples.py."""

def moment(u, v):
    words = [(0, 1)]
    q = 1
    for _ in range(12):
        q *= 3
        words = [((i + 3*inv*x) % q, w*p)
                 for i, inv, p in ((0, pow(2, -1, q), u), (1, pow(8, -1, q), v))
                 for x, w in words]
    hist = [0] * q
    for i, (x, w) in enumerate(words):
        hist[0] += w*w
        for y, t in words[:i]:
            hist[x-y] += w*t
    # Add opposite orientations before cubing. Python negative indices wrap.
    total = hist[0]**3 + 2*sum((hist[i]+hist[-i])**3 for i in range(1,q//2+1))
    # 6*(1-0.585/2)=4.245, 6*(0.585/2)=1.755.
    assert total**1000 < (1 << (3141*12)) * u**(4245*12) * v**(1755*12)
    print(u, v, total)

if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    assert 3**200 < 2**317
    assert 4**5 > 2**2 * 3**5
    assert 50**500 < 2**381 * 11**110 * 39**390  # H2(11/50) < .762
    moment(1, 1)
    moment(4, 3)
