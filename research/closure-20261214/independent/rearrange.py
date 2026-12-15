"""Exact checks of the two-type rearrangement in REARRANGE.md."""
from itertools import product
from collections import defaultdict
from math import gcd


def summary(word):
    p, q, c = 1, 1, 0
    for bit in word:
        p, q, c = (3 if bit else 1)*p, 2*q, (3 if bit else 1)*c+bit*q
    return p, q, c


def switch_test(word, c):
    changes = [j for j in range(len(word)-1) if word[j:j+2] == (0, 1)]
    for mask in range(1 << len(changes)):
        w = list(word)
        decrease = 0
        for i, j in enumerate(changes):
            if mask >> i & 1:
                w[j:j+2] = (1, 0)
                decrease += 2**j*3**sum(word[j+2:])
        assert c-summary(w)[2] == decrease
    return 1 << len(changes)


def check():
    classes = defaultdict(list)
    cases = switches = states = integral = 0
    for t in range(1, 7):
        for w in product(range(2), repeat=t):
            if sum(w):
                c = summary(w)[2]
                classes[t, sum(w)].append((w, c))
                switches += switch_test(w, c)
    for (t, k), (u, l) in product(classes, repeat=2):
        P, Q, a = 3**k, 2**t, 3**k-2**k
        R, S, b = 3**l, 2**u, 3**l-2**l
        for tail in ((1,), (0, 1), (1, 0), (1, 1), (1, 0, 1), (1, 1, 0)):
            order = (0,) + tail
            A, B, DQ, DP = 0, 0, 1, 1
            for i in order:
                x, y = (P, Q) if i == 0 else (R, S)
                A, B = x*A + (i == 0)*DQ, x*B + (i == 1)*DQ
                DP, DQ = x*DP, y*DQ
            D = DQ-DP
            assert D == A*(Q-P) + B*(S-R)
            if D < 0:
                continue
            d = D//gcd(A, B)
            target = A*a*2**(t-k) + B*b
            found = False
            for (w, c), (v, h) in product(classes[t, k], classes[u, l]):
                cases += 1
                start = A*c+B*h
                comm = c*(S-R)-h*(Q-P)
                if start % D == 0:
                    integral += 1
                    z = start//D
                    assert comm % d == 0
                    for i in order:
                        for bit in (v if i else w):
                            assert z % 2 == bit
                            z = (3*z+1)//2 if bit else z//2
                    assert z == start//D
                # Track the state numerator over D*den through the first type.
                num, den = start, 1
                for j in range(len(w)+1):
                    states += 1
                    lhs = num*2**(t-k)-target*den
                    assert lhs >= 0
                    equality = (w[:j] == (1,)*(j-(t-k))+(0,)*(t-k)
                                and w[j:] == (1,)*(t-j)
                                and v == (1,)*l+(0,)*(u-l)
                                and (u == l or j == t-k))
                    assert (lhs == 0) == equality
                    found |= equality
                    if j < len(w):
                        num, den = (3*num+D*den if w[j] else num), den*2
            assert found
    for r in range(1, 51):
        for e in (1, 2):
            p, q, c = summary((1,)*r+(0,)*e)
            x, y, h = summary((1,)*(r+1)+(0,)*e)
            assert abs(c*(y-x)-h*(q-p)) == (2**e-1)*6**r
    print(cases, "arrangements,", states, "phases,", integral, "integral and",
          switches, "switch tests")


if __name__ == "__main__":
    check()
