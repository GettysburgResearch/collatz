"""Independent integer replay of the gate and an interval proof of the sieve margin."""
from collections import defaultdict
from fractions import Fraction as F


def trajectory(n, s):
    numerator, grade = 0, 0
    for i in range(s):
        if n % 2:
            numerator = 3*numerator+2**i
            grade += 1
            n = (3*n+1)//2
        else:
            n //= 2
    return grade, numerator, n


def rows(s, low, high, odds):
    step = 2**s
    groups = defaultdict(set)
    for c in range(int(odds), step, 2 if odds else 1):
        a, numerator, _ = trajectory(c, s)
        z, B = divmod(numerator, 3**a)
        assert z not in groups[a, B]
        groups[a, B].add(z)
    result = []
    for (a, B), offsets in groups.items():
        q = 3**a
        y0 = (B*pow(step, -1, q)) % q if q > 1 else 0
        b = (step*y0-B)//q
        for z in offsets:
            # Solve the original source interval on j before summing the row.
            for j in range((low-b+z)//step+1, (high-b+z)//step+1):
                n, y = b+step*j-z, y0+q*j
                assert step*y == q*n+B+q*z
                result.append((n, a, y))
    return sorted(result)


def check_rows():
    total = 0
    progressions = 0
    for s in range(1, 10):
        for odds in (False, True):
            for low, high in ((279, 693), (1001, 1357)):
                ledger = rows(s, low, high, odds)
                direct = []
                for n in range(low+1, high+1):
                    if odds and n % 2 == 0:
                        continue
                    a, _, y = trajectory(n, s)
                    direct.append((n, a, y))
                assert direct == ledger
                total += len(direct)
                for d in (3, 5, 9, 15):
                    for r in range(d):
                        assert sum((y%17)-8 for n, _, y in ledger if n%d == r) == sum(
                            (trajectory(n, s)[2]%17)-8 for n in range(low+1, high+1)
                            if n%d==r and (not odds or n%2)
                        )
                        progressions += 1
    return total, progressions


def log_interval(x, terms=10):
    u = (x-1)/(x+1)
    assert 0 <= u < 1
    value = 2*sum(u**(2*j+1)/F(2*j+1) for j in range(terms))
    tail = 2*u**(2*terms+1)/((2*terms+1)*(1-u*u))
    return value, value+tail


def check_margin():
    a, b, theta = F(1,5), F(1,3), F(49,100)
    lo1, _ = log_interval(theta/a-1)
    _, hi2 = log_interval(b/a)
    lo3, _ = log_interval((theta-a)/(theta-b))
    assert 1/theta-1/b < 0
    lower = lo1/(theta/a)-F(101,100)*a*(hi2/theta+(1/theta-1/b)*lo3)
    assert lower > F(3,50)
    return lower*10**8//1


if __name__ == '__main__':
    print('native sources / progression readouts:', check_rows())
    print('certified lower bound for 10^8 * normalized sieve margin:', check_margin())
