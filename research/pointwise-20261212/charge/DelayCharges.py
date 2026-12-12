"""Check grouped high-path sums and the first-arrival scalar bounds."""
from fractions import Fraction as Q
from functools import lru_cache
import sys

D = 28_019_077_177_231_758_495
DELAY = 2456


def ceil(a, b):
    return (a+b-1)//b


def upper_decimal(x):
    t = ceil(x.numerator * 10**12, x.denominator)
    return f"{t // 10**12}.{t % 10**12:012d}"


def log_lower(p, q):
    z = Q(p-q, p+q)
    assert 0 < z < 1
    return sum(2 * z**j / j for j in range(1, 22, 2))


@lru_cache(maxsize=None)
def short_series(X, Y):
    n, U = 1024, 1 << 45
    s = sum(ceil(U*Y*Y, (X+(2*j+1)*Y)*(X+(2*j+2)*Y))
            for j in range(n+1))
    return Q(s, U) + Q(Y, 2*(X+(2*n+1)*Y))


def coefficient(a):
    if a > 2**18:
        return 1/a
    if a < Q(1, 2**20):
        return short_series(0, 1)
    return short_series(a.numerator, a.denominator)


def check_high(table):
    d, M, h, L, A, S, count, B = map(int, table.readline().split())
    assert (d, M, h, L, A, S, count, B) == (
        10, 3**10, 512, 800, 2**31-1, 2**20, 192686, 359651328)
    gains = list(map(int, table.readline().split()))
    assert gains == sorted(set(gains)) and len(gains) == 28 and min(gains) == S
    t = []
    for m in range(1, L+1):
        j, total, *row = map(int, table.readline().split())
        assert j == m and len(row) == len(gains) and sum(row) == total
        assert min(row) > 0 and total < 2**128
        if t:
            assert all(a <= b for a, b in zip(row, t[-1]))
        t.append(row)
    assert table.read().strip() == "" and sum(t[0]) == 52569590712880240512
    assert (Q(27, 10) / Q(31, 16))**100 < Q(17, 10)**63
    K, eta = 1 + Q(B, S), Q(1, 2**36)
    result = {}
    for F in (D+1, 2**71, 2**73):
        assert L*K/(3*F) < eta < Q(1, S)
        main_term = sum(coefficient(Q(F*g, M*S*2**m)) * row[j]
                        for m, row in enumerate(t, 1)
                        for j, g in enumerate(gains)) / (6*M*S*A)
        err = eta*L/2 + (2*M+L+2)*K/F + 130*K*Q(31, 32)**L
        result[F] = main_term + err
        print("floor", F, "R", upper_decimal(result[F]),
              "R/3", upper_decimal(result[F]/3))
    assert result[2**71]/3 < Q(12724, 10**6)
    assert result[2**73]/3 < Q(11611, 10**6)
    return result[D+1]


def check_end(table, high):
    N, S = map(int, table.readline().split())
    assert (N, S) == (2**26, 2**40)
    all_costs = tuple(map(int, table.readline().split()))
    unit_costs = tuple(map(int, table.readline().split()))
    assert table.read().strip() == ""
    assert all_costs == (248109333429, 758512894070, 759655311346)
    assert unit_costs == (247977521093, 758117290127, 759259707352)
    boost = high + Q(DELAY, N)
    early = (boost/3, boost, boost * Q(2*N, 2*N-1))
    costs = [max(Q(a, S), Q(u, S)+b)
             for a, u, b in zip(all_costs, unit_costs, early)]
    print("log rho, R, log Pi", *(upper_decimal(x) for x in costs))
    assert costs[0] < log_lower(51, 40)
    assert costs[1] < Q(741, 1000)
    assert costs[2] < log_lower(21, 10)


if __name__ == "__main__":
    if not __debug__ or len(sys.argv) != 3:
        raise ValueError("Run python3 DelayCharges.py HIGH_TABLE END_TABLE")
    with open(sys.argv[1]) as inputs:
        high_bound = check_high(inputs)
    with open(sys.argv[2]) as inputs:
        check_end(inputs, high_bound)
