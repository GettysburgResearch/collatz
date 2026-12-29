"""Independent unskipped simulation of the example in Speeds."""

from collections import Counter
from fractions import Fraction
import math
from random import Random

from experiment import sample, stats


def slow(m, bits, n, speed):
    out = Counter()
    for s in range(m, 2*m):
        x = 2**s + int(bits[:s], 2)
        for _ in range(n+math.floor(speed*(s-m))):
            if x % 2:
                x = 3*x+1
            x //= 2
        out[x] += 1
    return out


if __name__ == "__main__":
    tape = Random(29).randbytes(32)
    bits = ''.join(format(b, '08b') for b in tape)
    cases = 0
    for m in (3, 7, 16, 32, 64, 128):
        for n in (10*m, max(1200, 10*m)):
            for v in (Fraction(0), Fraction(1), Fraction(24, 5)):
                truth = slow(m, bits, n, v)
                observed = sample(m, int(bits, 2), len(bits), n, v)
                assert truth == observed
                kinds, outside, collision, entropy = stats(observed)
                if (m, v) == (64, 0):
                    assert (kinds, outside, collision) == (
                        (6, 4, Fraction(451, 1024)) if n == 640
                        else (2, 0, Fraction(1, 2)))
                assert 0 <= entropy <= math.log2(m) + 1e-12
                cases += 1
    print(f"PASS {cases} prefix experiments checked by direct simulation")
