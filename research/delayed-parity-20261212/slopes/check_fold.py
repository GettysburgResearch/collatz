"""Exact scalar certificate and finite separated checks for FOLD and SEPARATED."""

from fractions import Fraction as Q
from itertools import product
from check_bias import log_bounds, ln_bounds, ceiling, require


def scalar():
    # gamma,alpha enclosed; h(t) and B_t are decreasing/increasing on [1/2,1).
    ga, gb = log_bounds(Q(3))
    a, b = 1 / gb, 1 / ga
    require(Q(".63") < a < b < Q(".64") and gb < Q("1.6"), "alpha")
    ba = log_bounds(a / (1 - a))[0]
    bb = log_bounds(b / (1 - b))[1]
    h_upper = log_bounds(1 / (1 - a))[1] - a * ba
    A = Q("1.03")
    j = Q(".608")
    eps = Q("1e-7")
    zmax = Q(".06")
    for w in (Q(1), Q(4, 5)):
        lam = loD = hiD = loK = hiK = 0
        for weight, bias, norm in ((w, Q(".18795"), Q(".85745")),
                                  (1 - w, Q(".159"), Q(".875"))):
            lam += weight * norm
            l, h = log_bounds((1 + bias) / (1 - bias))
            v, u = log_bounds(1 / (1 - bias))
            loD += weight * a * l
            hiD += weight * b * h
            loK += weight * (2 - 2 * norm + v - b * h)
            hiK += weight * (2 - 2 * norm + u - a * l)
        c, C = loK / 4, hiK / 4
        d = loK / 2 + loD - lam * b * bb
        D = hiK / 2 + hiD - lam * a * ba
        F = lam * h_upper + hiK / 2
        require(hiD + 9 * (1 - lam) < 2, "multiplicity")
        require(lam * b * bb < 1, "clipping")
        require(lam * a**2 > 2 * ln_bounds(Q(2))[1] * j * (1 - j) * A,
                "quadratic entropy bound")
        require(lam * (ba - log_bounds(j / (1 - j))[1]) > zmax * gb,
                "derivative at left endpoint")
        require(0 < c <= C < zmax and 0 < d <= D < zmax, "ranges")
        if w == 1:
            require(D < c, "outside price")
            s = Q(".0005")
            z = C / 3 + s
            require(z < zmax and (C*C - (c / 3 + s)**2) < 8 * A * s,
                    "inside price")
            upper = F + 3 * eps + (C*C + z*z) / (8 * A)
        else:
            require(d > C / 2, "second case")
            upper = F + 3 * eps + D*D / (4 * A)
        require(upper < Q(".93462"), "rate")
        print("Upper log rate in billionths", w, ceiling(upper * 10**9))


def pieces():
    num = 0
    # Exact joint residual identity for two outside pieces against the middle.
    for L in range(3, 10):
        for x in range(1, (1 << L) + 1):
            y = x
            grades = [0]
            bits = []
            for _ in range(L):
                b = y & 1
                bits.append(b)
                y = (3**b * y + b) // 2
                grades.append(grades[-1] + b)
            for a, c in product(range(1, L), repeat=2):
                if c <= a:
                    continue
                V, A = [], []
                for s, end in ((0, a), (a, c), (c, L)):
                    r = grades[end]
                    n = 1 << (L - s)
                    D = sum(bits[i] * (1 << (i - s)) * 3**(r - grades[i + 1])
                            for i in range(s, end))
                    v = (-D * pow(3**r, -1, n)) % n
                    V.append(v << s)
                    t, rem = divmod(v * 3**r + D, n)
                    require(rem == 0, "lift")
                    A.append(t * 3**(grades[-1] - r))
                k, rem = divmod(x - V[0] - V[2] - V[1], 1 << L)
                require(rem == 0 and y == A[0] + A[2] + A[1] + k * 3**grades[-1],
                        "group sum")
                num += 1
    print("Separated group identities", num)


if __name__ == "__main__":
    scalar()
    pieces()
