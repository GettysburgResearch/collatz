"""Exact certificate and checks for LAYERS.md, using Python's standard library."""
from fractions import Fraction as Q
from itertools import accumulate, product


def check_counts():
    # entry t stores F_j(t), t = 0,...,1198.
    last = 1199
    f = [1] * last
    total = f.copy()
    cap = 2
    for j in range(1, last):
        f = [min(x, cap) for x in accumulate([0] + f[:-1])]
        total = [x + y for x, y in zip(total, f)]
        cap *= 3
    finite = sum(Q(total[h-1], 2**h) for h in range(68, last + 1))
    weight = sum(Q(1, a) for a in range(8, 16))
    ratio = Q(99, 100)
    assert 3**3 < 2**5 * ratio**5 and 3**5 < 2**8 * ratio**5
    rem = 2*ratio**1200/(1-ratio)
    assert weight * (finite + rem) < Q(89, 125)
    assert 1 - 4*Q(89, 125)/3 > Q(1, 20)
    print("Selected reciprocal mass above 2^71 is below",
          (weight*(finite+rem)*10**6 // 1 + 1), "/ 1000000")


def check_synthetic():
    count = 0
    for gaps in product(range(1, 5), repeat=7):
        raw = [Q(1)]
        for a in gaps:
            raw.append(raw[-1] * 3 / 2**a)
        c = raw.copy()
        for i in reversed(range(len(gaps))):
            c[i] = min(raw[i], 4*c[i+1]/3)
        for i, a in enumerate(gaps):
            assert c[i] == min(raw[j]*Q(4, 3)**(j-i) for j in range(i, len(raw)))
            assert 3*c[i]/c[i+1] in (2, 4)
            if 3*c[i] == 2*c[i+1]:
                assert c[i] == raw[i] and c[i+1] == raw[i+1] and a == 1
        count += 1
    print("Finite minorants checked", count)


if __name__ == "__main__":
    check_counts()
    check_synthetic()
