"""Exact word, congruence and unwrapped residue checks for Trim.md."""

from itertools import product


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def check(n):
    mod = 3**n
    mesh = 2 << n
    cases = hits = peak = 0
    rows = []
    for bits in product((0, 1), repeat=n):
        c = 0
        for i, e in enumerate(bits):
            c = 3**e*c+(e << i)
        j = sum(bits)
        x, extra = divmod(-(2**n+c), 3**j)
        if not extra:
            state = x
            for e in bits:
                assert state % 2 == e
                state = step(state)
            assert state == -1 and -x in range(1, 2**(n-j)+1)
        rows.append((j, 3**j, c, x, extra))
    for w in range(1, 65):
        u = w if w % 2 else 3*w+1
        seen = {}
        for j, three, c, x, extra in rows:
            cases += 1
            r = n-j
            num = three*u + 2*c
            direct = (num + mesh) % mod == 0
            assert direct == (not extra and (u-2*x) % (3**r) == 0)
            if direct:
                hits += 1
                value = (u-2*x)//(3**r)
                assert 0 < value <= u+2 and value % 2 == 1
                assert value*mod == num+mesh
                assert (value == u+2) == (r == 0)
                assert r not in seen
                seen[r] = x
        pos = sorted(seen)
        assert seen[0] == -1
        assert all(2**b > 3**a for a, b in zip(pos, pos[1:]))
        peak = max(peak, len(pos))
    return cases, hits, peak


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    rows = [check(n) for n in range(1, 13)]
    print('word and input pairs', sum(r[0] for r in rows),
          'hits', sum(r[1] for r in rows), 'peak', max(r[2] for r in rows))
    assert 100**10000 < 2**9508*63**6300*37**3700
