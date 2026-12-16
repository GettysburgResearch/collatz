#!/usr/bin/env python3
"""Finite exact checks of the signed construction in ARRIVALS §5.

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


if __name__ == "__main__":
    main()
