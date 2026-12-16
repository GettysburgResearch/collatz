"""Exact finite checks for PACKETS.md and SHORT.md, and scale constants."""
from fractions import Fraction
from itertools import product
from math import gcd, log


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def itinerary(x, n):
    bits = 0
    for j in range(n):
        bits |= (x % 2) << j
        x = step(x)
    return bits


def waits():
    checked = 0
    for s in range(1, 13):
        for b in (-17, -4, -1, 0, 1, 8, 24):
            for h in range(1, 9):
                size = 2 ** h
                group = gcd(3 ** s - 1, size)
                expected = group if b % group == 0 else 0
                same = sum(itinerary(x, h) == itinerary(3 ** s * x + b, h)
                           for x in range(size))
                assert expected == same
                checked += 1
    return checked


def trajectory(x, d, length):
    y, q, intercept = x, 0, 0
    states = []
    for t in range(length + 1):
        states.append((q + d, y, q, intercept))
        assert 2 ** t * y == 3 ** q * x + intercept
        u = y % 2
        intercept = 3 ** u * intercept + u * 2 ** t
        q += u
        y = step(y)
    return states


def contacts():
    checked = merged = 0
    horizon = 48
    for j0 in range(256):
        x = 10 ** 24 + ((j0 + 1) * 6180339887498948482) % 2 ** 55
        t0 = trajectory(x, 0, horizon)
        for d in range(4, 7):
            far = trajectory(3 ** d * x, d, horizon)
            if far[-1][:2] != t0[-1][:2]:
                continue
            merged += 1
            for j in range((d + 3) // 4, 3 * d // 4 + 1):
                for k in range(3 ** j):
                    e = k - 3 ** j
                    middle = trajectory(3 ** j * x + e, j, horizon)
                    for t, (a, b, c) in enumerate(zip(t0, middle, far)):
                        if b[0] == a[0] or b[0] == c[0]:
                            outer = a if b[0] == a[0] else c
                            assert 2 ** t * (b[1] - outer[1]) == (
                                3 ** b[2] * e + b[3] - outer[3])
                            break
                    else:
                        raise AssertionError("missing first contact")
                    checked += 1
    assert merged and checked
    return merged, checked


def inverse():
    checked = 0
    for y in range(101, 199, 2):
        for letters in product(range(1, 6), repeat=4):
            v, s, r = y, 0, Fraction(0)
            for j, a in enumerate(letters, 1):
                if (2 ** a * v - 1) % 3:
                    break
                v = (2 ** a * v - 1) // 3
                s += a
                r += Fraction(3 ** (j - 1), 2 ** s)
                gain = Fraction(3 ** j, 2 ** s)
                assert 0 < gain <= 3 * r
                assert gain * v == y - r
                assert v >= (y - r) / (3 * r)
                checked += 1
    return checked


def constants():
    drift = log(2) - log(3) / 2
    alpha = 1.001
    crossing = (1 - 1 / alpha) / drift
    assert .0069 < crossing < .007
    assert .0005 < .008 - crossing < .002
    assert (1 / drift - .064) * alpha < 1 / drift - .031
    assert .9 > log(2) + .009 * log(3)


if __name__ == "__main__":
    constants()
    print("Waiting laws", waits())
    print("Outer mergers and intermediate touches", contacts())
    print("Inverse prefix identities", inverse())
