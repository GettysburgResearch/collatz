"""Exact integer check for the rank-three cubic step of SIXPOWER.md."""
from itertools import combinations, combinations_with_replacement
import json
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run with Python assertions enabled")

def first(a):
    return next(i for i, x in enumerate(a) if x)

def decode(v):
    assert len(v) == 6 and all(type(i) is int for i in v)
    groups = set(map(abs, v)) - {0}
    assert groups in ({1}, {1, 2})
    rows = [[int(x == j) - int(x == -j) for x in v]
            for j in sorted(groups)]
    if len(rows) == 2:
        u, w = rows
        assert sum(u) or sum(w)
        c = [sum(w)*x - sum(u)*y for x, y in zip(u, w)]
        assert c[first(c)] % 2
    else:
        c = rows[0]
    return rows, c

def value(tag, a, T, s):
    def K(i):
        return 63*a[i] + T[i]

    def H(i):
        return 37*a[i] - T[i]

    def gain(i, j, flag):
        if flag == 0:
            return 0
        assert i < j
        if flag == 1:
            return 37*a[i] - T[j]
        assert s in range(1, 5) and flag == 1+s and i >= 1
        return 37*a[s] - T[s+1]

    kind = tag[0]
    if kind == 'w':
        _, v, flag = tag
        m, c = decode(v)
        assert not flag or not sum(c)
        term = sum(K(first(row)) for row in m)
        if any(sum(x*y for x, y in zip(row, a)) for row in m):
            term -= 100
        return term + gain(first(c), 5-first(c[::-1]), flag)
    if kind in ('r', 't'):
        _, i = tag
        assert i in range(5)
        if kind == 't':
            return T[i] - T[i+1]
        return 500*a[i] - 367*a[i+1]
    if kind == 'A':
        _, i, j = tag
        assert 1 <= i < j < 6
        return 100*max(a[0]+a[i]+a[j]-1, 0) - 37*a[j] + T[0]
    _, i, j, flag = tag
    assert kind in ('E', 'G') and 0 <= i < j < 6
    if kind == 'E':
        term = 100*max(a[i]+a[j]-1, 0) - H(i) - H(j)
    else:
        term = 100*min(a[i],a[j]) - 100*a[j] + K(i)
    return term + gain(i, j, flag)

certs = json.loads(Path(__file__).with_name('sixpower.json').read_text())
pending = set(certs)
Z = [0]*6
terms = blocks = clocks = 0
for size in range(6):
    for subset in combinations(range(5), size):
        b = [1 if i in subset else -1 for i in range(6)]
        name = ''.join(map(str, subset)) or 'none'
        for s in ([0] if name in certs else range(1, 5)):
            key = name if not s else f'{name}-{s}'
            pending.remove(key)
            coeffs = certs[key]
            terms += len(coeffs)
            assert all(isinstance(w, int) and w > 0 for w, tag in coeffs)
            for i in range(6):
                T = Z.copy()
                T[i] = 1
                assert sum(w*value(tag, Z, T, s) for w,tag in coeffs) >= 0
                clocks += 1
            for length in (2,3):
                for seq in combinations_with_replacement(range(6), length):
                    if sum(b[i] for i in seq) % 3:
                        continue
                    a = [seq.count(i) for i in range(6)]
                    assert sum(w*value(tag, a, Z, s) for w,tag in coeffs) >= a[5]
                    blocks += 1
assert not pending
print(f"Verified {len(certs)} certificates, {terms} terms, "
      f"{blocks} order blocks, {clocks} clock columns.")
