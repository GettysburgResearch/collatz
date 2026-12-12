"""Check the dyadic discrepancies after release from a signed cycle."""

from check_resonance import centered, step, check
from random import Random


def test():
    rng = Random(71825)
    cases = dates = gaps = 0
    signs = set()
    for d, start in ((1,-1), (1,-5), (1,-17), (9,-9), (5,-25)):
        cycle = [start]
        while step(cycle[-1], d) != start:
            cycle.append(step(cycle[-1], d))
            check(len(cycle) < 80)
        q = sum(a % 2 for a in cycle)
        check(3**q > 2**len(cycle))
        for b in (9,12,32,64,127,256):
            m = 1 << b
            check(max(map(abs, cycle)) < m//2)
            width = min(1 << (b-1), 512)
            for k in range(width):
                # The quotient above b is odd, forcing the exit.
                v = 2*(k if b == 9 else rng.randrange(m)) + 1
                # Choose x mod 2^(2b), then take a positive representative.
                x = (start + m*v)*pow(d, -1, m*m) % (m*m)
                check(x > 0 and centered(d*x, m) == start)
                s, count = 0, 0
                for j in range(b+1):
                    r = centered(d*x, m)
                    a = cycle[j % len(cycle)]
                    delta = r-a
                    if j:
                        check(abs(delta) <= m)
                        check((abs(delta) & -abs(delta)) == 1 << (b-j))
                        if (1 << (b-j)) > 2*max(map(abs, cycle)):
                            check(r not in cycle)
                    dates += 1
                    if j == b:
                        check(3**count <= (1 << j))
                        break
                    check(x % 2 == a % 2)
                    y = step(x, 1)
                    z = centered(d*y, m)
                    num = 2*(step(r, d)-z)
                    check(num % m == 0)
                    carry = num//m
                    if j == 0:
                        check(carry == -1)
                        signs.add(carry)
                    if carry:
                        check(max(8*abs(r),8*abs(z)) >= m)
                        check(3**count <= (1 << j))
                        gaps += 1
                        s, count = j+1, 0
                    else:
                        check(s >= 1)
                        count += int(x % 2)
                    x = y
                cases += 1
    check(signs == {-1})
    print("release cases", cases, "dates", dates, "crossings", gaps)


if __name__ == "__main__":
    test()
