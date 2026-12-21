"""Exact multiplicative checks for COVERS. No logarithm rounding is used."""
from fractions import Fraction as F

# Each row records b, b**lambda, floor(lambda) and the critical arc endpoint
# in mantissa coordinates.
ROWS = {
    "odd": (F(2), F(3), 1, F(4, 3)),
    "all": (F(3), F(1, 2), -1, F(2)),
    "even": (F(3, 2), F(1, 2), -2, F(4, 3)),
}


def norm(y, b):
    while y >= b:
        y /= b
    while y < 1:
        y *= b
    return y


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def advance(row, z):
    if row == "all":
        bit = z % 2
        return step(z), -bit, F(3*z+bit, 3*z)
    if row == "odd":
        assert z % 2 == 1
        x = step(z)
        g = 1
        while x % 2 == 0:
            x //= 2
            g += 1
        return x, g, F(3*z+1, 3*z)
    assert row == "even" and z % 2 == 1 and z > 1
    x = step(z-1)
    t = 0
    while x % 2:
        x = step(x)
        t += 1
    assert 2**(t+1) <= z+1
    return x+1, -t, F(z+1, z)


def check(row, depth=10, limit=2048):
    b, ratio, floor_lambda, cut = ROWS[row]
    theta = ratio / b**floor_lambda
    assert 1 < theta < b and b/theta == cut
    seen = {}
    steps, sensitive, misses = 0, 0, 0
    for x in range(1, limit+1):
        if (row == "odd" and x % 2 == 0) or (row == "even" and x % 2):
            continue
        z0 = x + int(row == "even")
        for beta in (F(1), F(13, 11), F(z0)/cut):
            z, prefix = z0, ()
            start = norm(F(z0)/beta, b)
            ideal, drift = start, F(1)
            total_labels = 0
            for r in range(1, depth+1):
                nxt, g, correction = advance(row, z)
                assert correction >= 1
                prefix += (g,)
                residue = z0 % (2**r)
                assert seen.setdefault(prefix, residue) == residue

                y = norm(F(z)/beta, b)
                assert y == norm(ideal*drift, b)
                permitted = int(y < cut)
                u = floor_lambda + 1 - permitted
                short, extra = max(0, u-g), max(0, g-u)
                assert F(nxt, z) == ratio * b**(-u+short-extra)*correction
                if row in ("odd", "all"):
                    is_pair_or_odd = (g == 1 if row == "odd" else g == -1)
                    assert short == int(is_pair_or_odd and not permitted)
                else:
                    assert short == max(0, -g-1-permitted)

                a = int(ideal < cut)
                sensitive += int(a != permitted)
                misses += short
                total_labels += a
                ideal = norm(ideal*theta, b)
                assert ideal/start == theta**r * b**(total_labels-r)
                drift *= correction
                z = nxt
                steps += 1
    assert sensitive and misses
    print(row, "steps", steps, "changed labels", sensitive,
          "total shortfall", misses)


if __name__ == "__main__":
    for name in ROWS:
        check(name)

