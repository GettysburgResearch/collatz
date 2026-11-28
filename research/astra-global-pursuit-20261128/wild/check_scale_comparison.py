"""Verify symbolic offsets, actual lifts and graded meeting equivalence."""
from fractions import Fraction


def require(condition, context):
    if not condition:
        raise ValueError(context)


def advance(n, clock):
    q = 0
    for _ in range(clock):
        bit = n % 2
        q += bit
        n = (3 * n + 1) // 2 if bit else n // 2
    return n, q


def main():
    lines = 0
    checks = 0
    hits = 0
    for t in range(7):
        for b in range(2**t):
            u, q = advance(b, t)
            B = u - Fraction(3**q * b, 2**t)
            for r in range(t + 2):
                v = 3**r * b // 2**t
                k = abs(q - r)
                c = u - 3**k * v if q >= r else v - 3**k * u
                require(Fraction(abs(c), 3**k) <= 1 + B, (t, b, r, "offset"))
                lines += 1
                for s in (1, 2, 7, 19):
                    n = 2**t * s + b
                    m = 3**r * n // 2**t
                    y = 3**q * s + u
                    require(m == 3**r * s + v and advance(n, t) == (y, q),
                            (t, b, r, s, "lift"))
                    anchor, higher = (m, y) if q >= r else (y, m)
                    require(higher == 3**k * anchor + c, (t, b, r, s, "state"))
                    for J in (0, 3, 12):
                        z, a = advance(n, t + J)
                        w, d = advance(m, J)
                        low_endpoint, low_count = advance(anchor, J)
                        high_endpoint, high_count = advance(higher, J)
                        calibrated = z == w and a == r + d
                        scalar = low_endpoint == high_endpoint and low_count == k + high_count
                        require(calibrated == scalar, (t, b, r, s, J, "grade sign"))
                        hits += calibrated
                        checks += 1
    print(f"{lines} prefix/grade offsets, {checks} physical comparisons, {hits} exact meetings")


if __name__ == "__main__":
    main()
