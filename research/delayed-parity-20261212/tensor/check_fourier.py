"""Compile the fourth-moment control and verify the exact scalar margins.

Python 3.11+ standard library and a C++17 compiler with 128-bit integers.
"""

from fractions import Fraction as Q
from pathlib import Path
import subprocess
import tempfile


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def angle_bounds(u):
    """Machin's formula uses an alternating series at 1/5 and 1/239."""
    s = sum((-1)**j * u**(2*j + 1)/(2*j + 1) for j in range(20))
    return s, s + u**41/41


def log_bounds(x):
    """Natural log for 1 <= x <= 3."""
    require(1 <= x <= 3, "logarithm argument")
    t = (x-1)/(x+1)
    s = 2 * sum(t**(2*j+1)/(2*j+1) for j in range(32))
    return s, s + 2*t**65/(65*(1-t*t))


def check_scalars():
    left, right = angle_bounds(Q(1, 5))
    small, large = angle_bounds(Q(1, 239))
    wanted = 226375608064910088
    require((16*left-4*large)*2**56 > wanted and
            (16*right-4*small)*2**56 < wanted+1, "circle constant")

    r2, r3 = Q("1.000006"), Q("1.00209")
    for z, level, base, size, bound, rate in (
            (6379509, 20, 2, 27, Q(".04908"), r2),
            (2356307649, 18, 3, 127, Q(".21516"), r3)):
        require(Q(z, 2**40) < bound**4, "rounded output")
        require((base-1)*base**(level-1) < size**4, "number of units")
        err = Q(50*level*size, 2**29)
        require((bound+err)**4 < (rate-1)*rate**(level-1), "fourth moment")
    require(Q(369, 1000)**128 < Q(1, 2**50), "warmup")

    lo, hi = log_bounds(Q(2))

    def logs(x):
        u, v = log_bounds(x)
        return u/hi, v/lo

    p, r = Q(".626878"), Q(".627")
    e2 = logs(1/(1-p))[1] + logs(r2)[1]/4
    e3_lo, e3 = logs(1/(1-r))
    require(e3_lo > e2, "price order")
    d2 = logs(p/(1-p))[0]
    d3 = logs(r/(1-r))[0] - logs(r3)[1]/4
    d = min(d2, d3)
    alpha = 1/logs(Q(3))[1]
    eps = Q("1e-7")
    require(d > 0, "odd-bit saving")
    rate = e3 + e2/3 - d*alpha*(Q(4, 3)-eps) - Q(1, 3) + eps*Q(3, 4)
    require(rate < Q(".93382"), "barrier rate")
    print("Upper log rate in billionths", -(-rate.numerator*10**9//rate.denominator))


def run_control():
    src = Path(__file__).with_suffix(".cpp")
    with tempfile.TemporaryDirectory() as work:
        exe = Path(work) / "fourier"
        subprocess.run(["c++", "-std=c++17", "-O3", str(src), "-o", str(exe)],
                       check=True)
        subprocess.run([str(exe)], check=True)


if __name__ == "__main__":
    run_control()
    check_scalars()
