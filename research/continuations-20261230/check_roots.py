"""Rational certificate for shortcut and unshortened least-ancestor densities."""
from collections import Counter
from fractions import Fraction as Q


# At t inverse steps and r odd letters the gain is 3^r / 2^t.
J = 25   # Exact union of first-gain-crossing cylinders through this clock.
K = 7    # Condition later candidates on their first K ternary digits.
L = 45   # Stop tracking the digit string at this time.
M = 200  # Final clock. The two remainders use a 3/4-biased walk.


def exclusions():
    """Disjoint cylinders for crossings through J, sorted by odd depth."""
    candidates = {}
    inv = [pow(2, -i, 3**J) for i in range(J + 1)]

    def visit(t, r, x):
        if 3**r > 2**t:
            candidates.setdefault(r, set()).add(x % 3**r)
        elif t < J and 3**(r + J - t) > 2**J:
            visit(t + 1, r, x)
            visit(t + 1, r + 1, x + inv[t + 1] * 3**r)

    visit(0, 0, 0)
    banned = {}
    for r, values in sorted(candidates.items()):
        banned[r] = {
            x for x in values
            if not any(x % 3**s in B for s, B in banned.items())
        }
    return banned


def omitted(banned):
    """Upper bound on additional covered ternary mass after J."""
    assert 3**K < 2**J and J < L < M
    mod = 3**K
    keep = [
        not any(x % 3**s in B for s, B in banned.items() if s <= K)
        for x in range(mod)
    ]
    # Before odd number K, track counts by (r, truncated ternary value).
    track = [[0]*mod for _ in range(K)]
    track[0][0] = 1
    # After that odd, retain only survivors and track counts by r.
    live = Counter()
    error = Q()
    for t in range(1, M + 1):
        later = live.copy()  # even inverses
        for r, count in live.items():
            if 3**(r + 1) < 2**t:
                later[r + 1] += count
            elif t > J:
                error += Q(count, 3**(r + 1))
        if t <= L:
            # In-place descending update. Old entries take even inverses.
            for r in reversed(range(K)):
                if 3**(r + 1) > 2**t:
                    continue
                shift = (pow(2, -t, mod) * 3**r) % mod
                if r + 1 == K:
                    later[K] += sum(n for i, n in enumerate(track[r])
                                    if keep[(i+shift) % mod])
                else:
                    for i, count in enumerate(track[r]):
                        track[r+1][(i+shift) % mod] += count
            if t == L:
                error += sum(Q(sum(v)*3**r, 4**L)
                             for r, v in enumerate(track))
        live = later
    error += sum(Q(count*3**r, 4**M) for r, count in live.items())
    return error


def direct_sanity():
    # Check every candidate through small clocks against physical inversion.
    for t in range(1, 10):
        for bits in range(1 << t):
            ones = [i+1 for i in range(t) if (bits >> i) & 1]
            mod = 3**len(ones)
            residue = sum(3**i * pow(2, -j, mod)
                          for i, j in enumerate(ones)) % mod
            start = x = residue or mod
            for i in range(t):
                if (bits >> i) & 1:
                    assert x % 3 == 2
                    x = (2*x-1)//3
                else:
                    x *= 2
            for _ in range(t):
                x = (3*x+1)//2 if x & 1 else x//2
            assert x == start


if __name__ == '__main__':
    direct_sanity()
    B = exclusions()
    sizes = {r: len(S) for r, S in B.items()}
    assert sizes == {1: 1, 2: 1, 4: 1, 6: 2, 7: 8, 9: 28,
                     11: 124, 12: 602, 14: 2498, 16: 12319}
    hi = 1 - sum(Q(n, 3**r) for r, n in sizes.items())
    lo = hi - omitted(B)
    assert Q('0.53033439') < lo <= hi < Q('0.53274467')
    print('disjoint counts', sizes)
    print('shortcut', float(lo), float(hi))
    u, v = (lo+Q(1, 3))/2, (hi+Q(1, 3))/2
    assert Q('0.43183386') < u <= v < Q('0.43303901')
    print('unshortened', float(u), float(v))


def odd_cuts(banned):
    """Ternary mass of q == 1 (mod 3) with an alternate rival at T(q).

    On odd q, the alternate path enters (3q+1)/2 through its even parent.
    Keep only candidates not covered by any exclusion through J.
    """
    candidates = {}
    inv = [pow(2, -i, 3**J) for i in range(J + 1)]

    def visit(t, r, x):
        if 2*3**r > 3*2**t:
            if x % 3 == 2:
                a = (2*(x % 3**r) - 1)//3
                if a % 3 == 1:
                    candidates.setdefault(r-1, set()).add(a)
        elif t < J and 2*3**(r + J - t) > 3*2**J:
            visit(t + 1, r, x)
            visit(t + 1, r + 1, x + inv[t + 1] * 3**r)

    visit(1, 0, 0)  # first inverse is even
    disjoint = {}
    for r, values in sorted(candidates.items()):
        disjoint[r] = {
            x for x in values
            if not any(x % 3**s in S for s, S in disjoint.items())
            and not any(x % 3**s in S for s, S in banned.items() if s <= r)
        }
    keep = sum(Q(len(S), 3**r) for r, S in disjoint.items())
    # Finer excluded classes still inside a retained coarse candidate.
    remove = sum(Q(1, 3**s) for s, S in banned.items() for x in S
                 if any(x % 3**r in V for r, V in disjoint.items() if r < s))
    return keep - remove


if __name__ == '__main__':
    density = odd_cuts(B) - (hi - lo)
    assert density > Q('0.00391383')
    print('odd cut, lower bound conditional on odd', float(density))
