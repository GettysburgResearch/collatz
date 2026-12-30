"""A finite example for ThreeEdges.md. No external libraries."""
from array import array

S, Q, A = 547963, 569467, 599931
T = 7
N = 600000
INF = 2**32 - 1


def ordinary(x):
    return (3*x + 1)//2 if x % 2 else x//2


swaps = {S: ordinary(Q), Q: ordinary(A), A: ordinary(S)}


def edited(x):
    return swaps[x] if x in swaps else ordinary(x)


def path(step, x, t):
    values = [x]
    for _ in range(t):
        values.append(step(values[-1]))
    return values


def census(step):
    # First launch that sees each target is its global least source.
    owners = {}
    h = array('I', [0]) * (N+1)
    for x in range(1, N+1):
        y = x
        k = 0
        while y not in owners:
            owners[y] = x
            y = step(y)
            k += 1
            assert k <= 100000  # fail rather than certify an unfinished trace
        h[x] = k if owners[y] < x else INF
    return owners, h


def main():
    assert len({x % (2**(T+1)) for x in swaps}) == 1
    assert all(x % 2 and edited(x) > x and
               (edited(x)-ordinary(x)) % (3*2**T) == 0 for x in swaps)
    assert set(swaps.values()) == {ordinary(x) for x in swaps}
    v = path(ordinary, A, T+1)
    w = path(ordinary, Q, T+1)
    assert v[-2:] == [2*Q, Q] and w[-1] < S
    assert min(w[1:-1]) > Q
    loop = path(edited, Q, T+1)
    assert loop == [Q] + v[1:] and len(set(loop)) == T+1
    old, h = census(ordinary)
    new, g = census(edited)
    assert old[2*Q] == A and old[ordinary(S)] < S
    assert all(old[y] == Q or old[y] < S for y in w)
    j = h[Q]
    assert 1 <= j <= T+1
    assert [h[x] for x in swaps] == [1, j, T+1]
    assert [g[x] for x in swaps] == [j, INF, 1]
    assert all(h[x] == g[x] or x in swaps for x in range(1, N+1))
    assert all((h[x] > 0) == (g[x] > 0) for x in range(1, N+1))
    assert old.keys() == new.keys()
    expected = {y: S for y in w[1:j]}
    expected.update({y: Q for y in v[1:-1]})
    assert {y: new[y] for y in old if new[y] != old[y]} == expected
    print('cycle', loop)
    print('ordinary H', [h[x] for x in swaps])
    print('edited H', [g[S], 'infinite', g[A]])
    print('launches checked', N, 'visited sites', len(old))


if __name__ == '__main__':
    main()
