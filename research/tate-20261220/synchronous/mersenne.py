"""Select the Mersenne family and cross-check finite examples with the raw optimizer."""
from clock import history, run, tree


def choose(m, u=1):
    """Least matching exponent. Scanning below 3*m is unnecessary by the count."""
    assert m >= 3 and u > 0 and u % 24 == 1
    r = 4*m
    v, q = run(u*3**r-1, m)
    for k in range(3*m, r+1):
        if run(u*3**k-1, m) == (v, q+r-k):
            assert k % 2
            return k, v, q+r
    raise AssertionError("initial exponent always matches")


def example(m, inverse=False, optimize=True, u=1):
    k, v, q = choose(m, u)
    t = k+m
    y = u*2**k-1
    b = 4 if y % 9 == 7 else 2
    z = ((y << b)-1)//3
    assert y % 9 in (1, 4, 7) and z > y and z % 2 and z % 3
    assert run(y, t) == (v, q)
    assert t*4 >= 5*k
    state = y
    for _ in range(t):
        state = run(state, 1)[0]
        assert state > y
    expected = [(y << i, q) for i in range(b)]+[(z, q+1)]
    for i, (w, a) in enumerate(expected):
        assert run(w, t+i) == (v, a)
    if optimize:
        actual = [(w, a) for w, a, _ in history(v, t+b)]
        assert actual[t:] == expected
    if inverse:
        # First check ordinary ancestry with no mod-3 restriction.
        layer = [v]
        for i in range(t+1):
            assert min(layer) >= y
            layer = [2*x for x in layer]+[(2*x-1)//3 for x in layer if x % 3 == 2]
        # Then check unit minima using full inverse recursion.
        for i, (w, a) in enumerate(expected):
            assert tree(v, t+i) == (3**a*w, w, a)
        tree.cache_clear()
    return k, y % 9, t, b, v.bit_length()


def three_horizons():
    """A small all-clock example. Prove exclusion by strong induction on z."""
    y = 32767
    goal = run(y, 46)[0]
    assert goal == 95878
    # For each z below y stop only on entry into the trivial cycle or
    # at a smaller z whose entire orbit was already excluded.
    for z in range(1, y):
        x = z
        while x >= z and x != 1:
            assert x != goal
            x = run(x, 1)[0]
    assert goal not in (1, 2)
    # The first smaller-source meeting is at target date 47.
    assert run(y, 47)[0] == run(31959, 1)[0] == 47939
    states = [run(y, t)[0] for t in range(1, 52)]
    assert min(states[:-1]) > y > states[-1]
    expected = [y, 2*y, 4*y, 8*y, (16*y-1)//3]
    for t in (46, 50):
        opt = list(history(states[t-1], t+4))[t:]
        assert [w for w, _, _ in opt] == expected
    assert run(y, 51) == (26966, 32)
    assert run(884612, 51) == (26966, 29)
    assert 884612 % 3 and 884612 < 27*y
    assert run(2047, 14)[0] == run(1819, 17)[0] == 66430
    print("32767: first ordinary loss 47, first raw loss and first descent 51")


if __name__ == "__main__":
    three_horizons()
    a = 10
    seen = set()
    for u in range(1, 2**a, 24):
        k, _, t, _, _ = example(2*a, u=u)
        y = u*2**k-1
        assert y not in seen and y < 2**(9*a) and 10*y.bit_length() <= 9*t
        seen.add(y)
    print("distinct generalized examples", len(seen))
    print("m k y%9 deadline gap endpoint_bits")
    for m in range(3, 65):
        data = example(m, inverse=m <= 6)
        if m in (3, 4, 5, 8, 20, 50, 64):
            print(m, *data, flush=True)
    print("62 optimizer replays and four independent inverse searches passed")
    for m in (100, 200, 500, 1000):
        print("forward", m, *example(m, optimize=False), flush=True)
