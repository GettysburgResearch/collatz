"""Replay the first-failure and guard reductions in QUADRATIC.md and LINEAR.md.

All prefixes passing up to the given depth are tested without sampling.  Counts
are finite checks, not estimates of the constants in the asymptotic results.
Run with Python 3.10+ and assertions enabled.
"""
from fractions import Fraction
from itertools import product

from check_beyond import check, data


def run(depth=18):
    # For fixed count and cylinder keep the best history at all lengths so far.
    best = {(0, 0): (Fraction(1), 0, ())}
    passing = {()}
    total_losses = total_delayed = total_crossings = 0
    print("t passing first_failures shorter_witness positive_guard_exponent")
    for t in range(1, depth+1):
        # The full scan is a cross-check at small t. At larger t, a
        # maximizer v at y with count b <= q passes the universal test:
        # any improvement with count <= b on its cylinder also applies at
        # y, and a larger-count improvement reduces by dropping a prefix.
        # Thus at length t only children of passing prefixes are needed.
        children = (w + (a,) for w in passing for a in (0, 1))
        candidates = product((0, 1), repeat=t) if t <= 12 else children
        for w in candidates:
            q, d, _ = data(w)
            state = (q, d * pow(2, -t, 3**q) % (3**q))
            pref = (Fraction(3**q, 2**t), d, w)
            if state not in best or best[state] < pref:
                best[state] = pref

        nxt = set()
        losses = delayed = crossings = 0
        for prefix in passing:
            for a in (0, 1):
                w = prefix + (a,)
                q, D, _ = data(w)
                y = D * pow(2, -t, 3**q) % (3**q)
                A, E, v = max(
                    best[b, y % (3**b)]
                    for b in range(q+1) if (b, y % (3**b)) in best
                )
                if w == v:
                    assert 3**q > 2**t
                    nxt.add(w)
                    continue

                losses += 1
                s = len(v)
                d = t - s
                b = sum(v)
                delayed += d > 0
                assert (A, E) > (Fraction(3**q, 2**t), D)
                assert all(3**sum(v[:i]) > 2**i for i in range(1, s+1))
                if s == 0:
                    assert 3**q < 2**t
                    continue

                z, u = w[:d], w[d:]
                h, Dz, _ = data(z)
                f, Du, _ = data(u)
                ell = b - f
                assert 0 <= ell <= h
                assert 3**ell * 2**d >= 3**h
                assert w[-1] != v[-1]
                k, rem = divmod(Du-E, 3**f)
                assert not rem
                assert (Dz + 2**d * k) % (3**ell) == 0
                assert abs(k) <= 2*t*3**ell
                check(u, v, ell, k)

                # Test every possible beginning of a higher-bias suffix.
                e = -ell
                for i in range(s):
                    if e > 0:
                        crossings += 1
                    nonzero = 0
                    e_next = e
                    for left, right in zip(u[i:], v[i:]):
                        nonzero += bool(e_next or left != right)
                        e_next += right - left
                    assert e_next == 0
                    assert 3**sum(u[i:]) <= 2**(s-i+3*nonzero)
                    e += v[i] - u[i]
                assert e == 0

        assert losses + len(nxt) == 2 * len(passing)
        passing = nxt
        total_losses += losses
        total_delayed += delayed
        total_crossings += crossings
        print(t, len(nxt), losses, delayed, crossings)
    assert total_losses and total_delayed
    if depth == 18:
        assert (len(passing), total_losses, total_crossings) == (4600, 1086, 7)
    print("totals", total_losses, total_delayed, total_crossings)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to activate checks.")
    run()
