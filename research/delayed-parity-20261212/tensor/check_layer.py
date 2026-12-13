"""Integer depth-26 power sums, with sorting restricted to valuation classes."""

from fractions import Fraction as Q
from pathlib import Path
import subprocess
import tempfile

from check_deep import precision as check_seed
from check_fourier import log_bounds, require


def precision():
    check_seed()  # Includes the circle constant at 55 fractional bits.
    r, b, s = 26, 2**62, 2**45
    n = 2**r
    u = Q(263, 10**12)
    require(Q(18*n, b)+Q(2, s) < u, "root error")
    v = r*(2*u+Q(4, s))
    require(v < Q(137, 10**10), "first transform")
    require((1+Q(244, 1000)**2)**r < 6 and 6*n < 20100**2, "Parseval")
    err = (2*v*20100+n*(v**2+Q(3, s)))*(1+u)**r + 6*((1+u)**r-1)
    require(err < Q(69, 10**5), "second transform")


def certificate(rows, k, rate, horizon, target):
    total = 0
    sizes = [0]*26
    previous, left, right = -1, 0, 0
    for row in rows:
        layer, b, a, count = map(int, row.split())
        require(0 <= layer < 26 and count > 0 and min(a, b) >= 70, "row")
        if layer != previous:
            require(layer == previous+1, "layer order")
        else:
            require(b >= left and a >= right, "sort within layer")
        previous, left, right = layer, b, a
        sizes[layer] += count
        total += count*((b+a)**k + (b-a)**k - 2*b**k)
    require(sizes == [2**i for i in reversed(range(25))]+[1], "layer sizes")
    coefficient = Q(total, 2**26*100000**k)
    require(coefficient < (rate-1)*rate**25, "moment increment")

    d = log_bounds(Q(622, 378))[0]/log_bounds(Q(3))[1]
    rho = Q(2*k, k+1)
    require(log_bounds(Q(622, 378))[1] < log_bounds(Q(3))[0], "slope below one")
    require(d*(1-rho/horizon) > Q(k-1, 2*k), "selected drops")
    cost = (log_bounds(Q(1000, 378))[1]+log_bounds(rate)[1]/(2*k)
            )/log_bounds(Q(2))[0]-d
    saving = rho*(1-cost)-Q(2, 10**7)
    require(saving > target, "saving")
    print("Power", k, "upper coefficient and lower saving in billionths",
          -(-coefficient.numerator*10**9//coefficient.denominator),
          saving.numerator*10**9//saving.denominator)


def calculate():
    src = Path(__file__).with_name("check_sorted.cpp")
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / "layer"
        subprocess.run(["c++", "-std=c++17", "-O3", "-Wall", "-Wextra",
                        "-Werror", "-DLAYER_MOMENT", str(src), "-o", str(exe)],
                       check=True)
        return subprocess.check_output([str(exe)]).splitlines()


if __name__ == "__main__":
    precision()
    histogram = calculate()
    certificate(histogram, 10, Q("1.00821"), 300, Q("0.08947"))
