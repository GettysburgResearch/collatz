"""Exact finite tests for CROSSING, LEVEL, RISING and FIXED. No limit testing."""

from fractions import Fraction as Q
from math import comb


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def log_bounds(x):
    a = (Q(x)-1)/(Q(x)+1)
    value = 2*sum((a**(2*i+1))/(2*i+1) for i in range(18))
    error = 2*a**37/(37*(1-a*a))
    return value, value + error


def check_margins():
    log2 = log_bounds(2)[1]
    log3 = log_bounds(3)[0]
    d = log_bounds(Q(4, 3))[0]
    assert d > Q(".28768") and log2 < Q(".69315") and log3 > Q("1.09861")
    assert 65*d-log2 > 18
    assert Q(".18") > 4*(log2-Q(".59")*log3)
    u = Q(1, 15)
    assert 5 + 10*u + 10*u**2 + 5*u**3 + u**4 < 6


def test_score(v, bit):
    after = v * (Q(3, 2) if bit else Q(1, 2))
    net = int(v > 1) - int(after > 1)
    score = 3*net - int(bit and Q(2, 3) < v <= Q(32, 27))
    if Q(2, 3) < v <= 1:
        expected = -4 if bit else 0
    elif 1 < v <= Q(32, 27):
        expected = -1 if bit else 3
    elif Q(32, 27) < v <= 2:
        expected = 0 if bit else 3
    else:
        expected = 0
    assert score == expected
    return score


def check_scores():
    for j in range(1, 200):
        for bit in (False, True):
            test_score(Q(j, 54), bit)
    r = Q(3, 4)
    for u in [1, Q(1, 17), Q(1, 10000), r, r**2, r**25]:
        w = u/r**65
        score = 0
        while 2*w > Q(1, 2):
            score += test_score(2*w, False) + test_score(w, True)
            w *= r
        assert score == 1


def check_record_cuts():
    count = 0
    for x in range(1, 1025):
        v, states, counts, record = x, [x], [0], [0]
        for t in range(1, 21):
            counts.append(counts[-1]+(v & 1))
            v = step(v)
            states.append(v)
            p = record[-1]
            if 11*(t-p) <= 20*(counts[t]-counts[p]):
                continue
            state = states[p]
            q = 0
            for j in range(1, t-p+1):
                q += state & 1
                state = step(state)
                assert (11*j > 20*q) == (j == t-p)
            assert state == v and q == counts[t]-counts[p]
            first = Q(x*3**counts[p], 2**p)
            assert first*Q(3**q, 2**(t-p)) == Q(x*3**counts[t], 2**t)
            count += 1
            record.append(t)
    return count


def check_binomial_difference():
    # Compare integers after multiplication by t*2^t.
    def choose(n, k):
        return comb(n, k) if 0 <= k <= n else 0

    for t in range(1, 48):
        for k in range(-2, t+3):
            for e in [0, 1]:
                lhs = t*(2*choose(t-1, k-e)-choose(t, k))
                rhs = (2*e-1)*(2*k-t)*choose(t, k)
                assert lhs == rhs


def check_runs():
    count = 0
    # Use rising linear threshold with slope 3/11, in units of 1/11.
    for word in range(2**11):
        for t0 in range(0, 25, 3):
            val = 0
            entry = None
            for j in range(11):
                level = t0+3*j
                new = val+11*(2*((word >> j) & 1)-1)
                if val <= level and new > level+3:
                    entry = j, val
                if val > level and new <= level+3:
                    i, start = entry
                    assert t0+3*i-8 < start <= t0+3*i
                    assert level < val <= level+14
                    assert val-start <= 11*(j-i)
                    count += 1
                val = new
    return count


if __name__ == "__main__":
    check_margins()
    check_scores()
    check_binomial_difference()
    print("Moving threshold runs verified:", check_runs())
    print("Log margins, threshold scores and standard folds passed")
    print("Previous record cuts verified:", check_record_cuts())
