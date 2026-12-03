"""Replay actual native substitutions, reflected trial margins, and the contact test."""

from fractions import Fraction
from random import Random


def require(ok, name):
    if not ok:
        raise ArithmeticError(name)


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def orbit(n, steps):
    p = 0
    for _ in range(steps):
        p += n % 2
        n = step(n)
    return n, p


class Trial:
    def __init__(self, value, grade, sign):
        self.value = self.native = self.start = value
        self.grade = self.native_grade = self.start_grade = grade
        self.sign = sign
        self.clock = 0
        self.swap_date = None
        self.packet_left = 0
        self.packet_start = None

    @property
    def margin(self):
        return self.sign * (self.grade - self.native_grade)

    def tick(self):
        old, g = self.native, self.native_grade
        self.native_grade += self.native % 2
        self.native = step(self.native)
        if self.margin_before(g) > 0:
            self.grade += self.value % 2
            self.value = step(self.value)
            if self.margin == 0:
                self.value, self.grade, self.swap_date = self.native, self.native_grade, None
            self.clock += 1
            return
        if self.packet_left == 0:
            self.packet_start = (old, g, self.clock)
            self.packet_left = 3
        self.packet_left -= 1
        self.value, self.grade, self.swap_date = self.native, self.native_grade, None
        if self.packet_left == 0:
            value, grade, stamp = self.packet_start
            if value % 8 == (1 if self.sign == 1 else 7):
                self.value, p = orbit(3 * value, 3)
                self.grade, self.swap_date = grade + 1 + p, stamp
                require(self.margin == 1, "signed effective packet gain")
        self.clock += 1

    def margin_before(self, native_grade):
        return self.sign * (self.grade - native_grade)

    def check_displayed(self):
        x = self.start
        g = self.start_grade
        for t in range(self.clock):
            if t == self.swap_date:
                require(x % 2 == 1, "native odd substitution")
                x *= 3
                g += 1
            g += x % 2
            x = step(x)
        require((x, g) == (self.value, self.grade), "one native substitution replay")


def contact(n, horizon):
    a, b = Trial(n, 0, 1), Trial(3 * n + 2, 1, -1)
    for clock in range(horizon + 1):
        h = b.native_grade - a.native_grade
        u, w = a.margin, b.margin
        require(min(u, w) >= 0, "reflected margins")
        require((h + 3)**2 - u*u - w*w >= 0, "contact potential floor")
        if h - u - w <= 0:
            require(abs(a.grade - b.grade) <= 2, "bounded grade gap at crossing")
            a.check_displayed()
            b.check_displayed()
            for s in range(horizon - clock + 1):
                if a.value == b.value:
                    require(a.grade == b.grade, "nonaccidental rescue grade")
                    return clock, s, int(a.swap_date is not None) + int(b.swap_date is not None)
                a.grade += a.value % 2
                b.grade += b.value % 2
                a.value = step(a.value)
                b.value = step(b.value)
            return clock, None, None
        a.tick()
        b.tick()
    return None, None, None


def directed_chart_checks():
    """Find both gain signs directly on legal physical predecessor classes."""
    classes = 0
    for k in range(1, 6):
        for d in range(3):
            modulus = 2**k * 3**d
            for q0 in range(1, modulus, 2):
                x0, y0 = step(q0), step(3*q0)
                require(y0 == 3*x0 - 1 and x0 == (y0 + 1) // 3, "forward and reverse predecessor charts")
                a, pa = orbit(x0, k-1)
                b, pb = orbit(y0, k-1)
                if (a, pa) == (b, pb+1):
                    continue
                signs = set()
                for word in range(2**12):
                    q = q0 + word * modulus
                    x, y = step(q), step(3*q)
                    a, b = orbit(x, k-1), orbit(y, k-1)
                    a, pa = a
                    b, pb = b
                    for _ in range(13):
                        gain = 1 + pb - pa
                        if abs(gain) == 1:
                            signs.add(gain)
                        pa += a % 2
                        pb += b % 2
                        a, b = step(a), step(b)
                    if signs == {-1, 1}:
                        break
                require(signs == {-1, 1}, "both signed gains on prescribed physical predecessor class")
                classes += 1
    return classes


def main():
    print("directed mixed predecessor classes with both signed gains", directed_chart_checks())
    # The bump in the Poisson average has total weight 1/2, uniformly in m.
    for m in range(1, 130):
        weights = [Fraction(m - 1 - j, m) for j in range(m)]
        next_weights = [Fraction(m - j, m + 1) for j in range(m)]
        require(sum(y - x for x, y in zip(weights, next_weights)) == Fraction(1, 2), "moving-window Lipschitz bound")
        for j in range(m):
            effective = (1 if j == 0 else weights[j - 1]) - weights[j]
            require(effective == Fraction(1, m), "Poisson averaging identity")
    for g in range(1, 12):
        for c in range(-9, 10):
            for t in range(8):
                signs = set()
                for x in range(2**(t+1)):
                    xa, _ = orbit(x, t)
                    xb, _ = orbit(3**g * x + c, t)
                    if (3**g * x + c - x) % 2**(t+1) == 2**t:
                        signs.add(xa % 2 - xb % 2)
                require(not signs or signs == {-1, 1}, "both mixed signs at an actual first date")
    rng = Random(20261203)
    records = [0, 0, 0]
    found = 0
    horizon = 96
    for _ in range(1000):
        n = (1 << (3*horizon + 8)) + rng.getrandbits(horizon + 4)
        clock, rescue, swaps = contact(n, horizon)
        if clock is not None:
            found += 1
        if rescue is not None:
            records[swaps] += 1
    print("first grade contacts by 96", found, "true first-rescue mergers by number of native substitutions", records)


if __name__ == "__main__":
    main()
