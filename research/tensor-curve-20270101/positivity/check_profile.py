"""Finite integer checks for the transition estimates of Profile.md."""

from itertools import product
from math import prod
from random import Random


def phase_checks():
    words = identities = 0
    for s in range(1, 13):
        for tail in product((0, 1), repeat=s-1):
            bits = (1,) + tail
            n = sum(bits)
            pos = [i for i, b in enumerate(bits) if b]
            partial = [s-i for i in reversed(pos)]
            assert partial[-1] == s
            numerator = sum(3**j*2**(s-t) for j, t in enumerate(partial))
            words += 1
            for m in (0, 2, 5):
                modulus = 3**(n+m)
                z = sum(3**j*pow(2, -t, modulus) for j, t in enumerate(partial))
                for h in (1, -2, 2**s, 2**(s+5)):
                    assert (h*z-h*pow(2, -s, modulus)*numerator) % modulus == 0
                    tower = 0
                    for r, i in enumerate(pos, 1):
                        local = 3**(m+r)
                        theta = h*pow(2, -s, local) % local
                        tower += 2**i*theta*(modulus//local)
                    assert (tower-h*z) % modulus == 0
                    if h % 2**s == 0:
                        real = h//2**s*sum(
                            2**i*(modulus//3**(m+r)) for r, i in enumerate(pos, 1)
                        )
                        assert real == h//2**s*numerator
                        assert (real-tower) % modulus == 0
                    identities += 1
    return words, identities


def levels_checks():
    identities = 0
    levels = [0, 5, 11]
    for n in range(4, 41):
        for numerator in (1, 2**(n+7), 3**n+2**(2*n)):
            for coefficients in ((-27, 0, 0), (2, 9, 0), (6, -3, 1), (0, -2, -9)):
                j = max(i for i, x in enumerate(coefficients) if x)
                common = 3**(n+levels[-1])
                residue = sum(
                    x*(numerator % 3**(n+m))*3**(levels[-1]-m)
                    for x, m in zip(coefficients, levels)
                ) % common
                multiplier = sum(coefficients[i]*3**(levels[j]-levels[i])
                                 for i in range(j+1))
                reduced = n+levels[j]
                while multiplier % 3 == 0:
                    multiplier //= 3
                    reduced -= 1
                assert coefficients[j] % 3**(n+levels[j]-reduced) == 0
                assert coefficients[j] % 3**(n+levels[j]-reduced+1) != 0
                assert residue == (multiplier*numerator % 3**reduced)*(common//3**reduced)
                identities += 1
    return identities


def center(h, a, q):
    modulus = 3**q
    odd = h*pow(2, -a, modulus) % modulus
    if 2*odd > modulus:
        odd -= modulus
    return 2**a*odd


def trace_checks():
    rng = Random(102938475)
    cuts = middles = interior = rounded = 0
    for trial in range(200):
        pairs = 112
        s = 2*pairs+1+rng.randrange(2)
        bits = [1]+[int(rng.randrange(8) < 4) for _ in range(s-1)]
        m = rng.randrange(12)
        a = [s-1-2*i for i in range(pairs+1)]
        q = [m+sum(bits[:s-aa]) for aa in a]
        h = rng.randrange(1, 3**q[-1])
        if h % 3 == 0:
            h += 1
        if trial % 4 == 0:
            j = rng.randrange(10, 25)
            h = 2**a[j] + 3**q[j+48]
        u = [center(h, aa, qq) for aa, qq in zip(a, q)]
        for i, x in enumerate(u):
            assert x and x % 2**a[i] == 0 and (x-h) % 3**q[i] == 0
            assert 2*abs(x) < 2**a[i]*3**q[i]
            if i:
                z, rem = divmod(x-u[i-1], 2**a[i]*3**q[i-1])
                assert rem == 0 and abs(z) <= 6
        for end in (pairs//2, pairs*3//4, pairs):
            cuts += 1
            last = {x: i for i, x in enumerate(u[:end+1])}
            trace = []
            current = u[0]
            while current != u[end]:
                t = last[current]
                trace.append(t)
                current = u[t+1]
            # floor(1+2*end - (log_2 3)*q[end]), using only integers.
            L = 1+2*end-(3**q[end]).bit_length()
            if L >= 20:
                assert any(L <= 10*t <= 10*end-L for t in trace)
                middles += 1
            if not trace:
                continue
            gaps = [y-x for x, y in zip([0]+trace, trace+[end])]
            d = max(gaps)
            j = gaps.index(d)
            assert d*(len(trace)+1) >= end
            mass = prod(1+x for x in gaps)//(1+d)
            assert mass >= 1+max(min(t, end-t) for t in trace)
            assert mass*(1+d)*(len(trace)+1) >= mass*end
            if 0 < j < len(trace):
                interior += 1
                left, right = trace[j-1]+1, trace[j]
                assert u[left] == u[right]
                scale = 2**max(0, d.bit_length()-4)
                aa = a[left]//scale*scale
                qq = q[right]//scale*scale
                assert 2*abs(u[left]) < 2**aa*3**qq
                assert center(h, aa, qq) == u[left]
                rounded += int(scale > 1)
    assert middles and rounded
    return cuts, middles, interior, rounded


if __name__ == "__main__":
    words, identities = phase_checks()
    cuts, middles, interior, rounded = trace_checks()
    levels = levels_checks()
    print(f"Words {words}, phase identities {identities}")
    print(f"Multi-level reductions {levels}")
    print(f"Cuts {cuts}, forced middle transitions {middles}")
    print(f"Interior longest gaps {interior}, including rounded {rounded}")
