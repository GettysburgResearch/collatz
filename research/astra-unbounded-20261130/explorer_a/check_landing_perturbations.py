"""Exact controls for the ternary lift, finite suffix, and counted recoupling."""

from collections import Counter
import json


def check(ok):
    if not ok:
        raise ArithmeticError("landing perturbation control failed")


def advance(x, ticks):
    grade = 0
    for _ in range(ticks):
        bit = x % 2
        grade += bit
        x = (3 * x + 1) // 2 if bit else x // 2
    return x, grade


def native_odd_landing(n, cutoff):
    for i in range(200):
        if n % 2 and n <= cutoff:
            return i, n
        n = advance(n, 1)[0]
    raise ArithmeticError("finite source escaped selected cutoff window")


def main():
    counts = Counter()
    G, H = 2, 10
    for x in range(101, 380, 2):
        rho = x % 3**G
        u = (x - rho) // 3**G
        for g in range(-G, G + 1):
            plus, minus = 3 ** max(g, 0), 3 ** max(-g, 0)
            for d in range(-H, H + 1):
                z, rem = divmod(plus * x + d, minus)
                c, rem2 = divmod(plus * rho + d, minus)
                check(rem == rem2)
                if rem:
                    continue
                check(z == 3 ** (G + g) * u + c)
                check(abs(c) <= 3 ** (2 * G) + H)
                counts["integral_affine_replacements"] += 1
                a, b = z, x
                grades = [g, 0]
                for t in range(40):
                    if a == b and grades[0] == grades[1]:
                        az, qz = advance(z, 40)
                        ax, qx = advance(x, 40)
                        check(az == ax and qz + g == qx)
                        counts["physical_counted_recouplings"] += 1
                        break
                    grades[0] += a % 2
                    grades[1] += b % 2
                    a = advance(a, 1)[0]
                    b = advance(b, 1)[0]

    # Freeze a genuine low prefix, its ternary residue, and the parity of the
    # landed state. Across a full period in the unexposed bits all next
    # binary classes in the allowed parity coset occur once.
    for n in range(201, 325, 2):
        t, y = native_odd_landing(n, 200)
        if t > 15:
            continue
        q = advance(n, t)[1]
        rho = y % 3**G
        shift = (1 << (t + 1)) * 3**G
        for h in range(1, 6):
            found = set()
            for i in range(1 << (h - 1)):
                z, grade = advance(n + i * shift, t)
                check(grade == q and z == y + 2 * 3 ** (G + q) * i)
                check(z % 3**G == rho)
                found.add(((z - rho) // 3**G) % (1 << h))
            want = {v for v in range(1 << h) if v % 2 == ((y - rho) // 3**G) % 2}
            check(found == want)
            counts["full_binary_suffix_cosets"] += 1
    print(json.dumps(dict(sorted(counts.items())), indent=2))


if __name__ == "__main__":
    main()
