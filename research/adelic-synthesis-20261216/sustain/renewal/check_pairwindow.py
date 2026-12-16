"""Finite arithmetic checks only, not tests of the asymptotic estimates."""
from fractions import Fraction
from math import comb
from random import Random


def odd_clock(x, n):
    v = 0
    for _ in range(n):
        y = 3*x + 1
        a = (y & -y).bit_length() - 1
        v += a
        x = y >> a
    return x, v


def inverse_offsets(v, n):
    # 2^v times the real inverse-word offset, in endpoint-first order
    if n == 0:
        if v == 0:
            yield 0
        return
    for a in range(1, v-n+2):
        for b in inverse_offsets(v-a, n-1):
            yield (1 << (v-a)) + 3*b


def check_residues():
    masks = {}
    cells = offsets = checks = 0
    for n in range(1, 8):
        for v in range(n, 2*n+3):
            T = 2**(v+1)
            Q = 3**n
            occ = [0]*Q
            mask = bytearray(T)
            values = []
            for x in range(1, T, 2):
                z, w = odd_clock(x, n)
                cells += 1
                if w != v:
                    continue
                mask[x-1:x+1] = b'\x01\x01'
                occ[z % Q] += 1
                D = z*(2**v)-Q*x
                assert D >= 3**(n-1)
                values.append(D)
            assert sum(mask) == 2*comb(v-1, n-1)
            masks[n, v] = mask
            inv = list(inverse_offsets(v, n))
            assert len(set(inv)) == len(inv)
            assert sorted(values) == sorted(inv)
            offsets += len(inv)
            occ2 = [0]*Q
            small = {}
            for b in sorted(inv):
                c = (b * pow(2, -v, Q)) % Q
                occ2[c] += 1
                if c in small:
                    assert (b-small[c]) % Q == 0 and b-small[c] >= Q
                small[c] = b
                # The clipping test Z = b/2^v, at every change of the list
                assert occ2[c]*Q <= 4*b
                checks += 1
            assert occ2 == occ
    print('Odd cells, realized offsets and clipping checks:', cells, offsets, checks)
    return masks


def exact_product(left, right, a, b):
    # Integrate P(x) Q(3^a x / 2^b) over a common real period.
    p = 3**a
    q = 2**b
    total = max(len(left), q*len(right))
    prefix = [0]
    for bit in right:
        prefix.append(prefix[-1]+bit)

    def primitive(k):
        # 2^b times the integral of Q over [0, k/2^b]
        turns, tail = divmod(k, q*len(right))
        j, frac = divmod(tail, q)
        return q*(turns*prefix[-1]+prefix[j])+frac*right[j]

    cost = sum(primitive(p*(x+1))-primitive(p*x)
               for x in range(total) if left[x % len(left)])
    return Fraction(cost, p*total)


def check_slopes(masks):
    cases = controls = 0
    for v in range(2, 7):
        for w in range(2, 7):
            left, right = masks[2, v], masks[2, w]
            target = Fraction(sum(left)*sum(right), len(left)*len(right))
            for a in (1, 2, 5):
                for b in (v+1, v+2):
                    assert exact_product(left, right, a, b) == target
                    cases += 1
                for b in range(v):
                    controls += exact_product(left, right, a, b) != target
    assert controls > 0
    print('Complete-period product identities and nonproduct controls:', cases, controls)


def check_grades():
    rng = Random(17)
    checks = 0
    for _ in range(100):
        k = h = M = 0
        for _ in range(40):
            n, m = rng.randint(1, 32), rng.randint(1, 32)
            v = sum(1+((z & -z).bit_length()-1)
                    for z in [rng.randrange(1, 2**64) for _ in range(n)])
            w = sum(1+((z & -z).bit_length()-1)
                    for z in [rng.randrange(1, 2**64) for _ in range(m)])
            k += m-n
            h += v-w
            M += (w-2*m)-(v-2*n)
            assert h + 2*k == -M
            checks += 1
    print('Integer grade identities:', checks)


if __name__ == '__main__':
    check_slopes(check_residues())
    check_grades()
