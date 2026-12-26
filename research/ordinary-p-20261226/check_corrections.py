"""Finite identities for CriticalCorrections.md. Python 3, stdlib only."""


def shortcut(x):
    return (3*x + 1)//2 if x % 2 else x//2


def direct(launch, n):
    trace = [launch]
    for _ in range(n):
        trace.append(shortcut(trace[-1]))
    return trace


def simulate(launch, n, cap, candidates):
    """Center numerators over 2**t. Generators never see the trajectory."""
    y = launch
    q = 0
    trace = []
    for t in range(n):
        h = 3**q * launch
        for c in candidates(launch, t):
            if abs((y << t) - h - c) <= cap << t:
                r = y - ((h+c) >> t)
                assert abs(r) <= cap + 1
                break
        else:
            return None
        restored = ((h+c) >> t) + r
        assert restored == y
        trace.append(restored)
        q += restored % 2
        y = shortcut(restored)
    return trace + [y]


def zeros(_launch, _t):
    yield 0


def odd_prefixes(_launch, t):
    # Cover the initial run of ones and any number of subsequent zeros.
    # The candidate for length i can be off the actual orbit.
    for i in range(t+1):
        yield 3**i - (1 << i)


def shell(n, cap):
    m = n-1
    total = 1 << m
    failures = stops = accumulated = 0
    for launch in range(total, 2*total):
        trace = direct(launch, n)
        actual = simulate(launch, n, cap, zeros)
        multi = simulate(launch, n, cap, odd_prefixes)
        c = 0
        flagged = False
        for t in range(m+1):
            if c > cap << t:
                flagged = True
                failures += 1
            if flagged or t == m:
                accumulated += c << (m-t)
                stops += t
                break
            if trace[t] % 2:
                c = 3*c + (1 << t)
        assert (actual is None) == flagged
        assert flagged or actual == trace
        assert multi == trace or (flagged and multi is None)
    assert 4*accumulated == stops << m
    assert 4*cap*failures <= total*m
    return failures


def lift(word):
    x = q = 0
    for t, bit in enumerate(word):
        if x % 2 != bit:
            x += 3**q
        x = shortcut(x)
        q += bit
    # Invert the explicit affine relation, using the small lift x above.
    c = 0
    for t, bit in enumerate(word):
        if bit:
            c = 3*c + (1 << t)
    z, rem = divmod((x << len(word))-c, 3**q)
    assert rem == 0 and 0 <= z < 1 << len(word)
    return z + (1 << len(word))


def bursts(lengths):
    word = sum(([1]*h + [0]*h for h in lengths), [])
    launch = lift(word)
    n = len(word)+1
    trace = direct(launch, n)
    assert [y % 2 for y in trace[:-2]] == word

    def centers(x, t):
        # Completed blocks have bounded trailing gain. Guess their small
        # integer correction, using the public schedule only for the rest.
        i = q = 0
        for h in lengths:
            if i + 2*h >= t:
                break
            i += 2*h
            q += h
        a = min(t-i, h)
        for d in range(i+1):
            start = ((3**q * x) >> i) + d
            yield (((start+1)*3**a - (1 << a)) << i) - 3**(q+a)*x

    assert simulate(launch, n, n**2, zeros) is None
    assert simulate(launch, n, 0, centers) == trace
    print(f"burst recovery n={n} blocks={len(lengths)} count={sum(word)}")


if __name__ == "__main__":
    for cap in (8, 16, 64):
        failures = sum(shell(n, cap) for n in range(1, 14))
        print(f"checked 8191 starts with cap={cap} failures={failures}")
    bursts([100])
    bursts([61, 43, 90, 17, 83])
