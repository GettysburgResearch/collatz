"""Rational enclosures for the threshold and finite checks of the two codes."""

from fractions import Fraction as Q


def require(ok):
    if not ok:
        raise ArithmeticError("band code check failed")


def log_interval(q):
    """Natural logarithm by the series for 2 atanh((q-1)/(q+1))."""
    z = (q - 1) / (q + 1)
    m = 80
    value = 2 * sum(z**i / i for i in range(1, 2*m, 2))
    tail = 2 * abs(z)**(2*m+1) / ((2*m+1)*(1-z*z))
    return value - tail, value + tail


def radius():
    lo2, hi2 = log_interval(Q(2))
    lo3, hi3 = log_interval(Q(3))
    a, b = Q("0.630929753571457"), Q("0.630929753571458")
    require(a < lo2 / hi3 < hi2 / lo3 < b)
    # F(p) decreases with its first-bin mass once that mass exceeds (1-p)/2.
    lo, hi = Q("0.30576270319290"), Q("0.30576270319293")
    u, v = 1-lo, 1-hi
    lower = b*log_interval(u/b)[0] + (u-b)*log_interval(u/(u-b))[0]
    upper = a*log_interval(v/a)[1] + (v-a)*log_interval(v/(v-a))[1]
    require(lower > lo*hi2 and upper < hi*lo2)
    require(hi < Q("0.305763") < 1 / Q("3.2705"))
    require(Q("3.27051007057") < 1/hi < 1/lo < Q("3.27051007059"))
    print("crossing lies strictly between", float(lo), "and", float(hi))


def orbit(x, steps):
    out = [x]
    for _ in range(steps):
        x = (3*x+1)//2 if x % 2 else x//2
        out.append(x)
    return out


def replay():
    # The mask is selected by the actual high-part equation in this test.
    # Its low entropy under word avoidance is proved only in the note.
    L, b, D = 12, 4, 9
    M = 2**b
    count = 0
    for cell in (1, 7, 10**16):
        records = set()
        for x in range(cell << L, (cell+1) << L):
            row = orbit(x, L)
            high = [(D*y+M//2)//M for y in row]
            mark = [2*high[i+1] != 3**(row[i] % 2)*high[i] for i in range(L)]
            pieces = []
            i = 0
            while i < L:
                j = i+1
                while j < L and mark[j] == mark[i]:
                    j += 1
                q = sum(y % 2 for y in row[i:j])
                k = (2**(j-i))*high[j] - (3**q)*high[i]
                require(abs(k) <= 3 * (2**(j-i)) * 3**q)
                pieces.append((j-i, q, k))
                i = j
            code = (tuple(y % 2 for y in row[:b]), tuple(pieces))
            require(code not in records)
            records.add(code)
            count += 1
    print("record uniqueness and bounds checked on", count, "inputs")


if __name__ == "__main__":
    radius()
    replay()
