"""Small ordinary decisions and interval completion for JOINT.md."""
from cmath import exp, pi
from math import log


def run(y, steps):
    total = 0
    for _ in range(steps):
        total += y & 1
        y = (3*y + 1 if y & 1 else y) >> 1
    return y, total


def pair(z, r, t):
    x = ((1 << t) + z) * (1 << r) - 1
    n = r+t+1
    assert x.bit_length() == n
    y = x
    hit = False
    for _ in range(n):
        y = (3*y + 1 if y & 1 else y) >> 1
        hit |= y < x
    v = 3**r*((1 << t)+z)-1
    assert run(x, r) == (v, r)
    assert run(v, t+1)[0] == y
    return y & 1, hit, 2*run(v, t)[1] < t


def tally():
    for t in [6, 9, 12, 15, 18]:
        r = round(t*(log(2)-log(3)/2)/log(1.5))
        table = [0]*4
        errors = 0
        counts = [0]*(1 << t)
        for z in range(1, 1 << t, 2):
            parity, decision, approx = pair(z, r, t)
            table[2*parity+decision] += 1
            errors += decision != approx
            if t <= 9:
                for u in range(1, 1 << t, 2):
                    counts[z*u % (1 << t)] += 1
        if t <= 9:
            assert set(counts[1::2]) == {1 << (t-1)}
        print("t, r", t, r, "joint counts", table, "threshold errors", errors)


def check_completion():
    # Complex arithmetic below serves only to compare two finite sums.
    for t in range(4, 9):
        r = 3
        for s in range(2, t+1):
            k = (s+1)//2
            m = t-k
            size = 1 << (m+2)
            roots = [exp(2j*pi*i/size) for i in range(size)]
            kernel = [sum(roots[j*v % size] for v in range(1 << m))/(1 << m)
                      for j in range(size)]
            chars = (1 << (s-k))
            # On the principal-unit subgroup the conditional phase has
            # the form e(c*u^{-1}*v/2^(s-k)). Use c=1, and c=0 to
            # separately test an incomplete sum without modulation.
            for alpha, beta in [(1, 0), (0, 1), (1, 1)]:
                data = [(run(i, m+1)[0] & 1, run(i, m)[1]) for i in range(size)]
                for q in range(k+1):
                    d = [(-1)**(alpha*p + beta*(2*(q+count) < t))
                         for p, count in data]
                    spectrum = [sum(v * roots[-i*l % size] for i, v in enumerate(d))/size
                                for l in range(size)]
                    assert abs(sum(abs(z)**2 for z in spectrum)-1) < 1e-9
                    if alpha:
                        assert max(abs(v) for v in spectrum[::2]) < 1e-9
                    slope = 3**(q+r)
                    inverse = pow(slope, -1, size)
                    for u in range(1, 1 << k, 2):
                        y, true_q = run(3**r*((1 << t)+u)-1, k)
                        if q != true_q:
                            continue
                        for c in (0, 1):
                            phase = c*pow(u, -1, chars)*(size//chars)
                            total = 0j
                            for v in range(1 << m):
                                p, _, approx = pair(u+(v << k), r, t)
                                sign = (-1)**(alpha*p + beta*approx)
                                assert d[(y+slope*v) % size] == sign
                                total += sign*roots[phase*v % size]
                            transformed = 0j
                            for j in range(size):
                                l = (j-phase)*inverse % size
                                transformed += spectrum[l]*roots[y*l % size]*kernel[j]
                            assert abs(total/(1 << m)-transformed) < 1e-9
        assert len({pow(3, -q, 1 << (t-t//2+2))
                    for q in range(t//2+1)}) == t//2+1
    print("All small incomplete Fourier sums passed")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    check_completion()
    tally()
