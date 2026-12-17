"""Finite checks for HANKEL.md and PAIRRANK.md, using integer arithmetic."""
from itertools import product
from random import Random


def check(ok, data):
    if not ok:
        raise ArithmeticError(data)


def filtered(p, x, i):
    return sum(a * x[i+j] for j, a in enumerate(p))


def steps(x, n, shortcut):
    states, b, z, powers, offsets = [], [], [], [], []
    a = c = odd = 0
    for i in range(n):
        states.append(x)
        if shortcut:
            e = x % 2
            z.append(3**(i-odd) * x)
            b.append(e * 3**(i+1-odd-e))
            powers.append(2**i * 3**(n-odd))
            offsets.append((4*x+1)*powers[-1])
            x = (3**e * x + e)//2
            odd += e
        else:
            powers.append(2**a)
            offsets.append(c)
            b.append(2**(a-i))
            z.append(b[-1] * x)
            c = 3*c + 2**a
            u = 3*x + 1
            k = (u & -u).bit_length()-1
            a += k
            x = u >> k
    for i in range(n-1):
        check(2*z[i+1] == 3*z[i] + b[i], (i, shortcut))
        if shortcut:
            check(offsets[i+1] == offsets[i]+powers[i], (i, shortcut))
            check(4*2**i*3**n*b[i] == 3**(i+1)*(2*powers[i]-powers[i+1]), i)
        else:
            check(offsets[i+1] == 3*offsets[i]+powers[i], (i, shortcut))
    return states, b, z, powers, offsets


def rank_mod(x, n, m, mod=1000000007):
    # A full-rank residue matrix also proves rational full column rank.
    basis = {}
    for i in range(n):
        v = [t % mod for t in x[i:i+m]]
        check(len(v) == m, (len(x), n, m))
        for j in range(m):
            if v[j] == 0:
                continue
            if j in basis:
                v = [(a - b*v[j]) % mod for a, b in zip(v, basis[j])]
            else:
                a = pow(v[j], -1, mod)
                basis[j] = [(t * a) % mod for t in v]
                break
        if len(basis) == m:
            return m
    return len(basis)


def pigeonhole():
    tested = 0
    for d in range(1, 4):
        D, T = d+4, 4
        L = 14
        for word in product([-1, 0, 1], repeat=d):
            b = [word[i % d] for i in range(L+d)]
            check((T+1)**(D+1) > (1+2*(D+1)*T)**d, d)
            seen = {}
            for p in product(range(T+1), repeat=D+1):
                key = tuple(filtered(p, b, i) for i in range(d))
                if key not in seen:
                    seen[key] = p
                    continue
                r = [x-y for x, y in zip(p, seen[key])]
                check(any(r) and max(map(abs, r)) <= T, r)
                check(all(filtered(r, b, i) == 0 for i in range(L-D+d)), (r, b))
                tested += 1
                break
            else:
                raise ArithmeticError('no collision')
    return tested


def division():
    tested = 0
    for p, q in [(3, 2), (9, 8), (27, 16)]:
        for d in [1, 2, 3]:
            for z0 in product([-2, 0, 1], repeat=d):
                z = [z0[i % d] for i in range(65)]
                b = [q*t-p*s for s, t in zip(z, z[1:])]
                f = [-1]+[0]*(d-1)+[1]
                for _ in range(3):
                    f = [q*a-p*b0 for a, b0 in zip([0]+f, f+[0])]
                for _ in range(3):
                    check(all(filtered(f, b, i) == 0 for i in range(45)), (p, q, f))
                    r = []
                    prev = 0
                    for a in f[:-1]:
                        prev, rem = divmod(q*prev-a, p)
                        check(rem == 0, f)
                        r.append(prev)
                    check(q*prev == f[-1] and max(map(abs, r)) <= max(map(abs, f)), f)
                    check((len(f)*max(map(abs, f))*max(map(abs, b+z))) < q**45, f)
                    f = r
                    check(filtered(r, b, 0) == 0 and filtered(r, z, 0) == 0, f)
                    tested += 1
    return tested


def rank_tests():
    rng = Random(52913)
    samples = wide = 0
    for shortcut in [False, True]:
        for t in range(32):
            x = rng.randrange(2**25, 2**26) | 1
            seq = steps(x, 36, shortcut)
            _, b, _, powers, offsets = seq
            m, L = 6, 22
            rb = rank_mod(b, L, m)
            rp = rank_mod(powers, L+int(shortcut), m)
            ro = rank_mod(offsets, L+1+int(shortcut), m)
            check(rb <= rp <= ro, (x, shortcut, rb, rp, ro))
            samples += 1
        for bits in [256, 384, 512, 768]:
            # Force an all-ones prefix with duration above the required floor.
            x = 2**(bits+1)-1
            m, L = bits//64, 3*bits//2 + 2
            states, b, z, powers, offsets = steps(x, L+m+2, shortcut)
            check(min(states[:bits//8+1]) >= x, x)
            for seq, rows in [(b, L), (powers, L+int(shortcut)), (offsets, L+1+int(shortcut))]:
                check(rank_mod(seq, rows, m) == m, (bits, shortcut, rows))
                wide += 1
    pair = 0
    for _ in range(60):
        digits = [rng.randrange(2) for _ in range(28)]
        n = len(digits)
        c = sum(9**(n-i-1)*8**i*b for i, b in enumerate(digits))
        z = (-c*pow(9**n, -1, 8**n)) % 8**n + 8**n
        states, _, _, _, offsets = steps(2*z-5, 2*n+1, False)
        for i, digit in enumerate(digits):
            check(8*((states[2*i+2]+5)//2) == 9*((states[2*i]+5)//2)+digit, i)
            check(offsets[2*i+2]-9*offsets[2*i] == 8**i*(5+2*digit), i)
        check(rank_mod([5+2*b for b in digits], 20, 6)
              <= rank_mod(offsets[::2], 21, 6), digits)
        pair += 1
    return dict(transfer=samples, wide=wide, pair=pair)


if __name__ == '__main__':
    print(dict(pigeonhole=pigeonhole(), division=division(), **rank_tests()))
