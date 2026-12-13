"""Check the depth-24 extension of SORTED, its rounding errors and GAPS prices."""

from fractions import Fraction as Q
from pathlib import Path
import subprocess
import tempfile

from check_fourier import angle_bounds, log_bounds, require


def precision():
    left, right = angle_bounds(Q(1, 5))
    small, large = angle_bounds(Q(1, 239))
    c = 226375608064910088
    require((16*left-4*large)*2**56 > c and
            (16*right-4*small)*2**56 < c+1, "seed angle")
    r, b, s = 24, 2**61, 2**45
    n = 2**r
    root = Q(132, 10**12)
    require(Q(18*n, b) + Q(2, s) < root, "root error")
    v = r*(2*root+Q(4, s))
    require(v < Q(64, 10**10), "first transform")
    require((1+Q(244, 1000)**2)**r < 5 and 5*n < 9300**2, "Parseval")
    e = 2*v*9300+n*(v**2+Q(1, s))
    total = (e+Q(2*n, s))*(1+root)**r + 5*((1+root)**r-1)
    require(total < Q(17, 100000), "second transform")


def certificate():
    src = Path(__file__).with_name("check_sorted.cpp")
    with tempfile.TemporaryDirectory() as work:
        exe = Path(work) / "deep"
        subprocess.run(["c++", "-Wall", "-Wextra", "-Werror", "-std=c++17",
                        "-O3", "-DDEEP_MOMENT", str(src), "-o", str(exe)],
                       check=True)
        out = subprocess.check_output([str(exe)])
    num = size = 0
    u = v = 0
    for row in out.splitlines():
        p, b, a, count = map(int, row.split())
        require(p == 622 and b >= u and a >= v and count > 0, "histogram")
        u, v = b, a
        size += count
        num += count*((b+a)**9 + (b-a)**9 - 2*b**9)
    require(size == 2**23, "number of entries")
    coefficient = Q(num, 2**24 * 100000**9)
    rate = Q("1.00365")
    require(coefficient < Q("0.00395") < (rate-1)*rate**23, "recursion")
    low, high = log_bounds(Q(3))
    d, d_hi = log_bounds(Q(622, 378))
    d, d_hi = d/high, d_hi/low
    length = Q(9, 5)
    require(d_hi < 1 and d*(1-length/100) > Q(4, 9), "slope")
    price = (log_bounds(Q(1000, 378))[1] + log_bounds(rate)[1]/18
             )/log_bounds(Q(2))[0] - d
    saving = length*(1-price)-Q(2, 10**7)
    require(saving > Q("0.08911"), "saving")
    print("Depth 24, upward rounded coefficient in billionths",
          -(-coefficient.numerator*10**9//coefficient.denominator))
    print("Downward rounded saving in billionths",
          saving.numerator*10**9//saving.denominator)


if __name__ == "__main__":
    precision()
    certificate()
