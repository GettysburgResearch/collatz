"""Exact numerator transitions, grade masks and Walsh checks on binary octaves."""
import argparse
from fractions import Fraction


def odd(x):
    return x // (x & -x)


def shortcut(x):
    return (3*x+1)//2 if x & 1 else x//2


def landing(m, d):
    y = odd(m)
    h = 3**d
    for _ in range(d):
        h //= 3
        y = odd(y+h)
    return y


def rational_steps(m, d, n):
    """Keep the displayed trit depth down to zero, even on nonunits."""
    q = 0
    first = None
    h = 3**d
    for _ in range(n):
        if h == 1:
            q += m & 1
            m = shortcut(m)
        elif m & 1:
            h //= 3
            m = (m+h)//2
            q += 1
            if h == 1:
                first = odd(m)
        else:
            m //= 2
    return q, first


def transform(row):
    out = list(row)
    h = 1
    while h < len(row):
        for i in range(0, len(row), 2*h):
            for j in range(i, i+h):
                out[j], out[j+h] = out[j]+out[j+h], out[j]-out[j+h]
        h *= 2
    return out


def exact(n, row):
    """Check all one- and two-toggle correlations and power moments."""
    m = 1 << n
    energy = [z*z for z in transform(row)]
    assert sum(energy) == m*sum(v*v for v in row)
    mass = transform(energy)
    if n <= 13:
        for k in range(m):
            if k.bit_count() <= 2:
                assert mass[k] == m*sum(v*row[i ^ k] for i, v in enumerate(row))
    for r in (1, 2):
        if r == 1:
            total = sum(mass[1 << i] for i in range(n))
        else:
            total = sum(mass[(1 << i) ^ (1 << j)]
                        for i in range(n) for j in range(n))
        assert total == sum((n-2*k.bit_count())**r * v
                            for k, v in enumerate(energy))
    return Fraction(sum(v for k, v in enumerate(energy)
                        if 0 < k.bit_count() <= n//4), m*m)


def run(d):
    n = 2*d
    count = 1 << n
    grade, miss, control = [], [], []
    power = 3**d
    inverse = pow(power, -1, count)
    cutoff_defect = 0
    for x in range(count, 2*count):
        y = landing(x, d)
        q, first = rational_steps(x, d, n)
        assert (q >= d) == (first is not None)
        assert first is None or first == y
        z = (x*inverse) % count
        t = 0
        for _ in range(n):
            t += z & 1
            z = shortcut(z)
        assert t == q
        grade.append(int(q >= d))
        # The relation F_d(3m)=F_{d-1}(m) needs an invariant mark.
        if x % 3 == 0:
            prior = landing(x//3, d-1)
            assert y == odd(3*prior+1)
            cutoff_defect += (prior > 5) != (y > 5)
        control.append(int(y > 5))
        for _ in range(n):
            if y == 1:
                break
            y = shortcut(y)
        miss.append(int(y != 1))

    from math import comb
    assert sum(grade) == (count+comb(n, d))//2
    quarter = exact(n, grade)
    exact(n, miss)
    exact(n, control)
    print(f"{d:2} {n:3}  {float(quarter):.6f}   "
          f"{sum(miss):6}/{count:<6}    {cutoff_defect:6}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--depth", type=int, default=6)
    args = parser.parse_args()
    print(" d   n   W quarter    finite misses   Y>5 defects")
    for d in range(1, args.depth+1):
        run(d)


if __name__ == "__main__":
    main()
