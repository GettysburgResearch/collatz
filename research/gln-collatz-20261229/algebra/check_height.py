"""Bounded integer checks for Height.md, standard library only."""

from fractions import Fraction


def lift(x):
    assert x > 0
    return 3*x + (x & -x)


def partial(x, j):
    for _ in range(j):
        x = lift(x)
    return Fraction(x, 4**j)


def step(q, b, digit):
    d = b + digit*3**q
    return q+d%2, (d+(2*d+1)*(d%2))//2


def exact(n):
    x, s = n, 1
    for _ in range(500):
        if x & (x-1) == 0:
            return Fraction(x, s << n.bit_length())
        x, s = lift(x), 4*s
    raise ValueError("bounded trajectory check exhausted")


def approximation(n, grade_cap, odd_steps):
    q = b = 0
    while n:
        q, b = step(q, b, n % 2)
        if q >= grade_cap:
            return Fraction(0)
        n >>= 1
    return partial(b, odd_steps) / 4**q


def test_error(bound=16383):
    items = [(n, exact(n)) for n in range(1, bound+1)]
    for denominator in (2, 4, 8, 16, 32):
        r = j = 0
        while 3**r*denominator > 4**r:
            r += 1
        while 5**j*denominator > 6**j:
            j += 1
        err, n = max((abs(approximation(n, r, j)-v), n)
                     for n, v in items)
        assert err*denominator <= 1
        print("through", bound, "accuracy 1/"+str(denominator),
              "r", r, "j", j, "max error", err, "at", n)


def test_distinctions(q):
    # Record a prefix of length t and value c at every unit state.
    mod = 3**q
    paths = {}
    b = mod-1
    t, c = q, (1 << q)-1
    while b not in paths:
        assert 0 < b < mod and b % 3 != 0
        paths[b] = t, c
        digit = b % 2
        c += digit << t
        t += 1
        same, b = step(q, b, digit)
        assert same == q
    assert len(paths) == 2*(mod//3)
    for b, (t, c) in paths.items():
        x, odds = c, 0
        for _ in range(t):
            odds += x % 2
            x = (x+(2*x+1)*(x % 2))//2
        assert (odds, x) == (q, b)
    longest = pairs = 0
    for b in sorted(paths):
        ell = 0
        while (1 << ell) <= 128*3*mod or (1 << ell) % (3*mod) != 3*b+1:
            ell += 1
        w = ((1 << ell)-1)//3
        u = (w-b)//mod
        assert u*mod+b == w and lift(w) == 1 << ell
        h = u.bit_length()
        first = Fraction(1 << ell, 4)
        for b2 in paths:
            if b2 > b:
                # partial(w+d,4) is an upper bound independent of convergence.
                second = partial(mod*u+b2, 4)
                assert 2*second < first
                assert (first-second)*16 > 3*3**q*(1 << h)
                longest = max(longest, h)
                pairs += 1
    print("q", q, "states", len(paths), "distinct pairs", pairs,
          "longest test suffix", longest)


if __name__ == "__main__":
    test_error()
    for grade in range(1, 7):
        test_distinctions(grade)
