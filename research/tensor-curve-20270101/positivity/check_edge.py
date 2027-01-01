"""Bounded integer checks of the identities used in Edge.md."""

from fractions import Fraction as F
from itertools import combinations
from math import comb
from random import Random


def launch(bits):
    s = len(bits)
    assert bits[0] == 1
    m = 2**(s+1)
    total = 2**s
    r = 0
    for j, b in enumerate(bits):
        r += b
        total -= b * 2**j * pow(3, -r, m)
    return total % m


def verify_word(bits):
    x = launch(bits)
    assert x % 2
    for b in bits:
        assert x % 2 == b
        x = (3**b*x+b)//2
    assert x % 2


def launch_checks():
    words, orientations = 0, 0
    for s in range(1, 14):
        modulus = 2**(s+1)
        for n in range(1, s+1):
            seen = set()
            for ones in combinations(range(1, s), n-1):
                bits = [1]+[0]*(s-1)
                for i in ones:
                    bits[i] = 1
                x = launch(bits)
                seen.add(x)
                verify_word(bits)
                words += 1
                for j in range(1, s-1, 2):
                    if bits[j:j+2] != [1, 0]:
                        continue
                    other = bits.copy()
                    other[j:j+2] = [0, 1]
                    # The phases of the two orientations differ by the
                    # claimed character, so their mean has cosine modulus.
                    exponent = sum(bits[:j])+1
                    assert (x-launch(other)) % modulus == (
                        2**j * pow(3, -exponent, modulus) % modulus
                    )
                    orientations += 1
            assert len(seen) == comb(s-1, n-1)
    return words, orientations


def centered(x):
    return (x+F(1, 2)) % 1 - F(1, 2)


def jump_checks():
    rng = Random(831695)
    count, reconstructions = 0, 0
    for reverse in (False, True):
        for _ in range(200):
            s, prefix, pairs = 100, 8, 29
            p = rng.choice([F(1, 2), F(5, 8), F(2, 3)])
            bits = [1]+[int(rng.randrange(p.denominator) < p.numerator)
                        for _ in range(s-1)]
            mod = 2**(s+1)
            h = rng.randrange(1, mod)
            a, r, u, jumps = [], [], [], []
            for j in range(pairs+1):
                i = prefix+2*j
                if reverse:
                    i = s-i
                q = sum(bits[:i])
                phase = centered(F(-2**i*h*pow(3, -q, mod), mod))
                coeff = F(3**q, 2**i)*phase
                assert (2**i * (coeff+F(h, mod))).denominator == 1
                if j:
                    g = abs(q-r[-1])
                    if reverse:
                        k = 4*phase-3**g*prev
                        ell = k/3**g
                    else:
                        k = 3**g*phase-4*prev
                        ell = k/4
                    assert k.denominator == 1 and abs(k) <= 6
                    assert coeff-a[-1] == ell * F(3**r[-1], 2**u[-1])
                    if k:
                        assert max(abs(phase), abs(prev)) > F(1, 20)
                        jumps.append((j-1, ell))
                        count += 1
                a.append(coeff)
                r.append(q)
                u.append(i)
                prev = phase
            for i, (t0, _) in enumerate(jumps):
                total = 0
                for t, ell in jumps[i:]:
                    total += ell * F(3)**(r[t]-r[t0]) * F(2)**(u[t0]-u[t])
                    assert a[t+1] == a[t0]+total * F(3**r[t0], 2**u[t0])
                    reconstructions += 1
    # The geometric coding sum is less than one, by an integral bound.
    assert 108*F(1, 2**10)*(1+F(1, 8)) < 1
    return count, reconstructions


if __name__ == "__main__":
    words, pairs = launch_checks()
    changes, codes = jump_checks()
    print(f"Words {words}, mixed orientations {pairs}")
    print(f"Nonzero jumps {changes}, reconstructed segments {codes}")
