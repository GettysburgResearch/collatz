"""Replay finite balanced witnesses and the rational-mesh arithmetic."""

from fractions import Fraction
from math import gcd


def require(condition, detail):
    if not condition:
        raise ValueError(detail)


def trace(n, clock):
    grade = 0
    for _ in range(clock):
        odd = n % 2
        grade += odd
        n = (3 * n + 1) // 2 if odd else n // 2
    return n, grade


def certificates():
    cap = 7000
    states = list(range(cap + 1))
    grades = [0] * (cap + 1)
    witnesses = {}
    for t in range(1, 211):
        largest = {}
        for n in range(1, cap + 1):
            odd = states[n] % 2
            grades[n] += odd
            states[n] = (3 * states[n] + 1) // 2 if odd else states[n] // 2
            largest[states[n], grades[n]] = n
        for n in range(1, 401):
            mate = largest[states[n], grades[n]]
            if n < mate and n not in witnesses:
                witnesses[n] = mate, t
    return witnesses


def check_arcs():
    witnesses = certificates()
    count = 0
    for factors, loss in [((1, 2, 3, 6), 4), ((1, 4, 9), 7), ((2, 3, 8), 10)]:
        width = loss + 2
        for center in range(width + 1, 401 // max(factors)):
            sites = {m * center - d for m in factors for d in range(width + 1)}
            if sites <= witnesses.keys():
                break
        else:
            raise ValueError((factors, loss, "no finite certificate"))
        period = 2 ** max(witnesses[n][1] for n in sites)
        for shift in (0, 1, 7):
            amplitude = Fraction(center + shift * period) + Fraction(1, 3 * max(factors))
            for m in factors:
                right = int(m * amplitude)
                for v in range(right - loss, right + 1):
                    witness_source = v - m * shift * period
                    mate, t = witnesses[witness_source]
                    translated_mate = mate + m * shift * period
                    require(v < translated_mate, v)
                    require(trace(v, t) == trace(translated_mate, t), (v, t))
                    count += 1
    return count


def check_meshes():
    count = 0
    for odd_modulus in (1, 5, 7, 11, 35):
        period = 2
        while pow(3, period, odd_modulus) != 1 % odd_modulus:
            period += 2
        element = 3 ** period
        small_power = (element - 1) & -(element - 1)
        for bits in range(small_power.bit_length(), small_power.bit_length() + 8):
            base = 2 ** bits * odd_modulus
            numerator = 7 if gcd(7, base) == 1 else 5
            if gcd(numerator, base) != 1:
                numerator = 1
            residues = set()
            x = numerator
            while x not in residues:
                residues.add(x)
                x = x * element % base
            target_stride = small_power * odd_modulus
            require(residues == set(range(numerator % target_stride, base, target_stride)), base)
            count += 1
    return count


if __name__ == "__main__":
    print(f"{check_arcs()} translated balanced comparisons, {check_meshes()} rational meshes")

