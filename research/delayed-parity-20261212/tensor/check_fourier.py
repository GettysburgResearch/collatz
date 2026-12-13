"""Compile the moment controls and verify their exact scalar margins.

Python 3.11+ standard library and a C++17 compiler with 128-bit integers.
"""

from fractions import Fraction as Q
from pathlib import Path
from itertools import product
from random import Random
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
    print("FOURTH upper rate in billionths",
          -(-rate.numerator*10**9//rate.denominator))

    r6 = Q("1.0106")
    t20 = (Q(".04908") + Q(50*20*27, 2**29))**4
    p20 = (1+(2*p-1)**2)**20
    require(15*t20*p20**4 < (r6-1)*r6**19, "sixth moment of differences")
    a = logs(1/(1-p))[1] + logs(r6)[1]/12
    cap = Q(".03335")
    pivot = alpha*(1+cap)
    require(Q(".64") < pivot < Q(".66"), "binomial slope")
    h_upper = logs(1/(1-pivot))[1] - pivot*logs(pivot/(1-pivot))[0]
    rate = (-Q(2, 5) + Q(11, 10)*e3 + Q(3, 10)*a
            - d*alpha*(Q(7, 5)-eps) + (cap+eps)/24 + Q(3, 2)*eps)
    require(max(rate, h_upper) < Q(".93230"), "SIXTH barrier rate")
    print("SIXTH upper rates in billionths",
          *(-(-v.numerator*10**9//v.denominator) for v in (h_upper, rate)))

    # Refined multiplicity of even-sized sets of odd frequencies (TEN).
    gamma_lo, gamma_hi = logs(Q(3))
    d_upper = min(logs(p/(1-p))[1], logs(r/(1-r))[1] - logs(r3)[0]/4)
    charges = []
    for j, q, bound, rate6, rebate in (
            (6379509, p, Q(".04908"), Q("1.00859"), Q(0)),
            (3118929, Q(".611460"), Q(".04104"), Q("1.00168"), Q(5, 84)),
            (1858065, Q(".601054"), Q(".03606"), Q("1.00054"), Q(25, 252))):
        require(Q(j, 2**40) < bound**4, "tilted binary moment")
        t = (bound + Q(27000, 2**29))**4
        bias = (2*q-1)**2
        coeff = (1+bias)**76 * (15 + 15*bias**2 + bias**4)
        require(t*coeff < (rate6-1)*rate6**19, "tilted sixth moment")
        lo_s, hi_s = d - rebate*gamma_hi, d_upper - rebate*gamma_lo
        require(0 < lo_s <= hi_s < logs(q/(1-q))[0], "slope comparison")
        fixed = logs(1/(1-q))[1] + logs(rate6)[1]/12
        charges.append((fixed-lo_s*alpha, fixed, lo_s, hi_s, q, rate6))
    c0, ci, cz = charges
    ci_lower = logs(1/(1-ci[4]))[0] + logs(ci[5])[0]/12 - ci[3]/gamma_lo
    require(ci_lower > c0[0], "interior price")
    cost = e3-alpha*d+sum(c[0] for c in charges)/7-Q(3, 7)+5*eps
    require(cost < Q(".92978"), "TEN barrier rate")
    print("TEN upper rate in billionths",
          -(-cost.numerator*10**9//cost.denominator))


def check_windows():
    def verify(f, s):
        end = len(f)-1
        rises = {t: f[t] - min(f[t-s:t+1]) for t in range(s, end+1)}
        a = min(rises.values())
        t = max(k for k, v in rises.items() if v == a)
        b = min(v for k, v in rises.items() if abs(k-t) >= s)
        y = end
        while y > t:
            previous = min(range(y-s, y+1), key=f.__getitem__)
            require(previous < y, "step to a minimum")
            y = previous
        drop = f[t-s] - f[y]
        require(t-s <= y <= t, "crossing in first window")
        require(a == (f[y]-min(f[t-s:y+1])) + f[t]-min(f[y:t+1]),
                "additive rises")
        require(9*a <= f[end] and 7*b+a <= f[end]+drop, "two minima")
        require(21*(a+b) <= 5*f[end]+3*drop, "pair charge")

    for f in product(range(3), repeat=10):
        verify(f, 1)
    rng = Random(710)
    for _ in range(5000):
        s = rng.randint(2, 8)
        end = 9*s + rng.randrange(7)
        verify([rng.randrange(1000) for _ in range(end+1)], s)
    print("Disjoint window checks", 3**10+5000)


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
    check_windows()
