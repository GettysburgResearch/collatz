"""Exactly verify a punctured interval of 1,048,577 consecutive starts.

Shortcut map. Python 3, standard library. All starts converge.
The cylinder certificate was found by greedy width reduction with
random tie-breaking. Verification needs no search or random numbers.
"""
from functools import lru_cache

K, H, LENGTH = 19, 46, 511
R = int("6640c6a8f7b10d2687c9cec0fccede7a430ad97370ff363830fdad7606300bb7"
        "e19a2799f7300d30d7caa6125ec1ab719b153e321e865469c689400000000000", 16)
CASES = {
    # free high quotient -> ((center's last odd before 1, first hit time),
    #                        (neighbors' last odd before 1, first hit time))
    18: ((5, 2297), (85, 2796)),
    54: ((85, 2181), (5, 2530)),
    169: ((5, 2633), (85, 2460)),
    1409: ((85, 2742), (5, 2606)),
}


def check(condition):
    if not condition:
        raise AssertionError("cylinder certificate failed")


@lru_cache(maxsize=None)
def power3(a):
    return 3 ** a


def one_step(arm, bit):
    a, c = arm
    val = c + bit * power3(a)
    return (a + 1, (3 * val + 1) // 2) if val & 1 else (a, val // 2)


def certificate():
    check((1 << K) < R < (1 << LENGTH) - (1 << K))
    check(R % (1 << H) == 0 and H < 128)
    # Read H zero bits. Encode (count, signed intercept) in one
    # integer to limit memory. There is no carry from count to intercept.
    radius = 1 << K
    arms = range(-radius << 7, (radius + 1) << 7, 128)
    for _ in range(H):
        arms = {((3 * (v >> 7) + 1) << 6) + (v & 127) + 1
                if v & 128 else ((v >> 8) << 7) + (v & 127)
                for v in arms if v}
    check(len(arms) == 76116)
    arms = {(v & 127, v >> 7) for v in arms}
    center = (0, 0)
    # At every clock h an arm (a,c) represents 3**a * w + c on
    # x = 2**h * w + (R mod 2**h). Equal arms stay equal.
    for h in range(H, LENGTH):
        bit = (R >> h) & 1
        arms = {one_step(t, bit) for t in arms}
        center = one_step(center, bit)
    check(len(arms) == 1)
    neighbor = arms.pop()
    check(center[0] == 234 and neighbor[0] == 280)
    return center, neighbor


def finish(arm, z):
    x = power3(arm[0]) * z + arm[1]
    last_odd = None
    for t in range(LENGTH, 4096):
        if x == 1:
            return last_odd, t
        if x & 1:
            last_odd = x
            x = (3*x + 1) // 2
        else:
            x //= 2
    raise AssertionError("first hit not found")


if __name__ == "__main__":
    pair = certificate()
    print("outer starts:", 2 << K, "clock:", LENGTH,
          "odd counts:", tuple(a for a, _ in pair))
    for z, expected in CASES.items():
        # Up to this clock all starts stay above 1 by halving alone.
        check(((z << LENGTH) + R - (1 << K)) > (1 << LENGTH))
        observed = tuple(finish(arm, z) for arm in pair)
        check(observed == expected)
        print(z, observed)
