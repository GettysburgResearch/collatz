#!/usr/bin/env python3
"""Finite exact checks of the signed construction in ARRIVALS §§5–6.

No distributional assumptions or asymptotic estimates are tested here.
"""
from fractions import Fraction


def require(test, message):
    if not test:
        raise ArithmeticError(message)


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def word(x, n, floor=0):
    grade = 0
    tape = 0
    for i in range(n):
        require(x > floor, "earlier state at or below floor")
        grade += x % 2
        tape += (x % 2) << i
        x = step(x)
    return x, grade, tape


def check_packet(k, t, source, l):
    u, q, _ = word(source - 1, t)
    c = (u << t) - 3**q * source
    require(c % 2 and c % 3, "signed numerator not a unit")
    p = 3*t + 10
    eta = Fraction(c, 1 << (t+p))
    packets = []
    for j in range(k+1):
        uj, qj, tape = word(3**j * source - 1, t)
        require((uj, qj) == (u, q-j), "input does not merge")
        require(uj * 2**t - 3**qj * (3**j * source) == c, "shift failure")
        power, length = 3**qj, t+p
        while power << 5 < 1 << length:
            power *= 3
            length += 1
        a = Fraction(power, 1 << length)
        require(Fraction(1, 32) <= a < Fraction(3, 64), "recovery slope")
        gap = length - t - p
        packets.append((qj + gap, gap, a, tape))
    require(len({p[3] for p in packets}) == k+1, "prefix compatibility")
    m = max(r[0] for r in packets) + 1
    z0 = c * pow(2, -t-p, 3**m) % 3**m
    e = l + 4
    y = (1 + 3*z0) * pow(2, -e, 3**(m+1)) % 3**(m+1)
    if y % 2 == 0:
        y += 3**(m+1)
    require(y % 2 and y % 3, "root")
    z = (y * 2**e - 1) // 3
    require(word(z, e, y) == (y, 1, 1), "final gap")
    b = (z << (t+p)) - c
    require(b % 3**m == 0, "lifting")
    for j, (r, gap, a, tape) in enumerate(packets):
        v = (b << gap) // 3**r - 1
        require(v % 2 and v % 3, "incoming target")
        end, count, pattern = word(v, t+p+gap, z)
        require((end, count) == (z, r), "grade or target")
        require(pattern == (tape << gap) + (1 << gap) - 1, "prescribed bits")
        require(a * v + eta + a == z, "signed intercept")
        require(0 <= eta + a < Fraction(1, 16), "intercept")
        require(Fraction(1 + 3*(eta + 2*a), 1 << e) <= Fraction(1, 1 << l),
                "allowance for incoming correction")
    return m, y.bit_length(), len(packets)


def check_excess(j, l, a, v0):
    sj = (3**j).bit_length() + 4 if j else 0
    e = l + 4
    den = 2**sj
    power = 3**j
    g = Fraction(power, den)
    b = g * (1 - Fraction(2, 3)**j)
    modulus = 3**(a + j + 1)
    rhs = 1 + 3*(b + g*v0)
    y = rhs.numerator * pow(rhs.denominator << e, -1, modulus) % modulus
    if not y % 2:
        y += modulus
    require(y % 3, "nonunit excess class")
    z = ((y << e) - 1) // 3
    v = (z-b)/g
    require(v.denominator == 1, "nonintegral high excess lift")
    v = v.numerator
    require(v % 2 and (v - v0) % 3**a == 0, "incorrect high excess class")
    require(word(v, sj, z) == (z, j, 2**j - 1), "excess run")
    require(word(z, e, y) == (y, 1, 1), "excess final gap")
    require(1 + 3*(b+g) <= 4, "excess allowance")
    require(Fraction(1, 32) < g <= 1, "excess slope")


def main():
    # Short mergers found by searching for an odd centre with common grade.
    examples = [
        (1, 2, 3),
        (3, 8, 147),
        (4, 24, 7349587),
        (6, 89, 569037001011283524753921403),
        (8, 107, 33013899740113874719139503730865),
        (10, 204, 23280318495928215653427824404206019297839773818300799748005973),
        (16, 308, 336945599893996657186434717923053979094508953006062702409223563766961702875531643698937881173),
        (24, 414, 7223750782442199745892257280378847988351156165366346760041822210600672536971703936558146475186288632513994201995064053599139),
    ]
    total = 0
    for k, t, x in examples:
        widths = [0, 7, 51, 256]
        tests = [check_packet(k, t, x, l) for l in widths]
        m = tests[0][0]
        bits = max(test[1] for test in tests)
        total += sum(test[2] for test in tests)
        print(f"K={k:2d}, t={t:3d}, M={m:4d}, largest root bit count={bits:4d}")
    print(f"Replayed {total} signed inverse words at the specified widths {widths}.")


    count = 0
    for j in [0, 1, 2, 7, 51, 100, 500, 1000]:
        for l in widths:
            for a in [1, 7, 32]:
                for v0 in [1, 2, -100, 3**a - 1]:
                    check_excess(j, l, a, v0)
                    count += 1
    print(f"Replayed {count} slope adjustments at J up to 1000.")


if __name__ == "__main__":
    main()
