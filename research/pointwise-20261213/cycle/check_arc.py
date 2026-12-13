"""Short exact comparisons for ARC.md. The long clock is a separate input."""
from fractions import Fraction as F
from math import gcd
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "energy"))
from lists import G, U


def main():
    p, q = 85137581, 53715833
    assert gcd(p, q) == 1
    err = F(501, 10**11)
    limit = 44_000_000
    assert max(abs(q*G-p), abs(q*U-p)) < err
    assert (1 - limit*err)/q > F(144, 10**10)
    tol = F(8, 10**9)
    assert 2 * 94**10 > 100**10 and F(3, 5)*F(144, 10**10) > tol
    z0 = 65536
    assert 37-z0//2 < -32000
    assert 1 + F(69_000_037+3)/G < limit
    gap = F(1, 2**32000)
    rel = (F(1, 2**25)+8*gap)/(4-4*gap)
    assert (1+rel)*(1+F(limit, 2**(z0+1))) < 1+tol
    assert 2**(270-176) * 3**272 * 2 < 2**540
    assert limit < 2**26 and 18*(543 + 5*26) < 31*400
    assert 13*119_000_000 + 31*400 < 31*50_000_000
    assert 31*(32 + 2*400) < (31-26)*z0
    print("Short mesh, arc, record and clock join comparisons passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O")
    main()
