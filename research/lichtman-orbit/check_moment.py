"""Exact checks for the biased parity difference moment and scalar exponent."""
from fractions import Fraction as Q
from math import isqrt, prod
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory

PRIMES = (1107296257, 1224736769, 1711276033, 1811939329, 2013265921,
          2113929217, 2130706433)
DEPTH = 24
N = 1 << DEPTH
K = 10
RATE = Q(1006965, 10**6)


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def log_interval(x):
    x = Q(x)
    require(x >= 1, "log argument")
    t = (x-1)/(x+1)
    lower = 2*sum(t**j/j for j in range(1, 151, 2))
    return lower, lower+2*t**151/(151*(1-t*t))


def check_constants():
    require(len(set(PRIMES)) == 7, "prime count")
    for p in PRIMES:
        require(all(p % j for j in range(2, isqrt(p)+1)), "prime")
        require((p-1) % N == 0 and p < 1 << 31, "root and product bounds")
    m = prod(PRIMES)
    require(7*m < (1 << 64)*N*8**(2*DEPTH), "lower residue size")
    require(21**(2*DEPTH) < m, "upper residue size")
    require(N*m < 218513996*21**(2*DEPTH), "scaling")
    ln2 = log_interval(2)[0]
    ln3 = log_interval(3)[1]
    d = log_interval(Q(13, 8))[0]/ln3
    b = (log_interval(Q(21, 8))[1]+log_interval(RATE)[1]/(2*K))/ln2-d
    require(b < Q(95088985, 10**8), "price")
    require(Q(2*K, K+1)*(1-b) > Q(89291, 10**6), "saving")


def check_rows(rows):
    count = total = 0
    prev_b = prev_d = 0
    for row in rows:
        b, d, n = map(int, row.split())
        require(0 < b and 0 < d and 0 < n, "positive histogram")
        require(b >= prev_b and d >= prev_d, "ordered rows")
        prev_b, prev_d = b, d
        count += n
        total += n*((b+d)**K + (b-d)**K - 2*b**K)
    require(2*count == N, "histogram size")
    c = Q(total, N * (10**6)**K)
    require(c <= Q(8164855, 10**9) < (RATE-1)*RATE**(DEPTH-1), "rounded coefficient")
    require(c < (RATE-1)*RATE**(DEPTH-1), "power increment")
    print("Matched pairs of sorted values", count)
    print("Upper increment coefficient, rounded up in billionths", -(-c.numerator*10**9//c.denominator))
    print("Moment rate", RATE)
    print("Critical exponent < 0.910709")


def main():
    check_constants()
    with TemporaryDirectory() as tmp:
        binary = Path(tmp) / 'moment'
        src = Path(__file__).with_name("moment.cpp")
        run(["c++", "-std=c++17", "-O3", "-Wall", "-Wextra", str(src), "-o", str(binary)], check=True)
        with (Path(tmp) / 'rows').open('w+') as f:
            run([str(binary)], check=True, stdout=f)
            f.seek(0)
            check_rows(f)


if __name__ == "__main__":
    main()
