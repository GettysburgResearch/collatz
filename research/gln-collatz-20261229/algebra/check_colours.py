"""Exact identities used in the sparse change argument."""
from random import Random


def v2(x):
    assert x
    return (x & -x).bit_length()-1


def residues(m, s, xi):
    q = 3**m
    k = (xi*pow(2, -s, q)+q//2) % q-q//2
    assert k and k % 3 and abs(k)*2 < q
    return k, abs(k)*100 > q


def one_trial(m, s, xi, b):
    k, white = residues(m, s, xi)
    n, next_white = residues(m-2, s+b, xi)
    r = min(v2(k), b)
    c, rem = divmod((n << b)-k, (1 << r)*3**(m-2))
    assert rem == 0 and abs(c) <= 5+(1 << (b-r))
    if not white:
        cutoff = max(2, v2(k)+1)
        if b < cutoff:
            assert c == 0
        if b == cutoff:
            assert next_white
        if b >= cutoff:
            assert b-r <= b-cutoff+2
    return r, c


def crossing():
    rng = Random(3705)
    trials = coded = 0
    for _ in range(600):
        # Start at a known black colour and cross its valuation.
        length = rng.randrange(25, 70)
        m = 2*length+20
        s = rng.randrange(0, 40)
        v = s+rng.randrange(1, length)
        xi = rng.randrange(1, 1000, 6) << v
        a0 = xi
        b = None
        steps = []
        for _ in range(length):
            gap = rng.randrange(2, 11)
            r, c = one_trial(m, s, xi, gap)
            trials += 1
            old_s = s
            s += gap
            m -= 2
            k, white = residues(m, s, xi)
            if b is None:
                if s <= v:
                    assert (k << s) == a0
                    continue
                b = ((k << s)-a0)//((1 << v)*3**m)
                assert b % 2
            else:
                b = 9*b+(c << (old_s+r-v))
            assert (k << s)-a0 == (1 << v)*3**m*b
            if v2(k) >= 2:
                assert (pow(3, m)*b+(a0 >> v)) % (1 << v2(k)) == 0
                coded += 1
    print(f"Local colour differences checked {trials}")
    print(f"Coded crossing congruences checked {coded}")


if __name__ == "__main__":
    crossing()
