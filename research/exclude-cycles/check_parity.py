"""Reproduce the finite estimates in Parity.md. Python 3 and g++."""
from fractions import Fraction as F
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory

N = 12
SCALE = 15
PARAMS = [(26, 36), (26, 33), (27, 34), (28, 35), (30, 36), (30, 36)]
UPPER = [204296, 178012, 191221, 202983, 214396, 225584]


def weights(r, s, a, b):
    """Round scaled 2^(e/q) upward, first on the fractional part of e/q."""
    q = 10 * s * 2**r
    # Use 40 bits on [1,2]. Successive values differ by a fixed
    # factor. A binary search using integer powers is deterministic.
    bits = 40
    frac = []
    lo, hi = 1 << bits, 2 << bits
    target = 1 << (q * bits + 1)
    while hi - lo > 1:
        t = (lo + hi) // 2
        if t**q >= target:
            hi = t
        else:
            lo = t
    assert hi**q >= target
    term = 1 << bits
    for j in range(q):
        frac.append(term)
        term = (term * hi + (1 << bits) - 1) >> bits
    for e in range(-b * 2**r, (N * a + b) * 2**r + 1):
        k, j = divmod(e, q)
        q2 = 1 << (bits - SCALE - k)
        yield str((frac[j] + q2 - 1) // q2)


def log_upper(n):
    return F((n**200000).bit_length(), 200000)


def main():
    data = []
    for r, (a, b) in enumerate(PARAMS, 1):
        data.extend(weights(r, 3 if r == 1 else 2, a, b))
    with TemporaryDirectory() as folder:
        exe = str(Path(folder) / "parity_boxes")
        source = Path(__file__).with_name("parity_boxes.cpp")
        run(["g++", "-std=c++17", "-O3", "-Wall", "-Wextra",
             "-pedantic", str(source), "-o", exe], check=True)
        out = run([exe], input="\n".join(data) + "\n", text=True,
                  stdout=-1, check=True).stdout
    assert 2**1584962 < 3**1000000 < 2**1584963
    lo = F(1584962, 10**6)
    hi = F(1584963, 10**6)
    # A geometric tilt u=2263/10000.
    def ratio(d):
        return log_upper(10000) - log_upper(d) + F(1, 200000)
    first = (ratio(7737) + (hi - 1) * ratio(2263) / 2) / lo
    print("singleton", float(first), flush=True)
    assert first < F(62914, 100000)
    row = [F(62914, 100000)]
    assert len(out.splitlines()) == len(PARAMS)
    for r, line in enumerate(out.splitlines(), 1):
        j, mass = map(int, line.split())
        assert r == j and mass > 0
        a, _ = PARAMS[r-1]
        s = 3 if r == 1 else 2
        val = (log_upper(mass) - s * SCALE) / N - a / (10 * hi)
        print(r, mass, float(val), flush=True)
        upper = F(UPPER[r-1], 100000)
        assert val < upper
        row.append(upper)
    total = sum(x*y for x, y in zip(row, [2218, 341, 255, 126, 60, 24, 48])) / 6144
    print("combined", total, float(total))
    assert total < F(49944, 100000)


if __name__ == "__main__":
    main()
