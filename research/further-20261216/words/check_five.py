"""Integer inequalities for FIVE.md. No external packages."""
from itertools import combinations, combinations_with_replacement
import json
from pathlib import Path


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def first(a):
    return next(i for i, x in enumerate(a) if x)


def allowed(indices, S):
    entries = set(indices)
    if len(indices) == 2:
        i, j = indices
        if i == j or (j == 4 and i not in S) or entries <= S:
            return False
        return True
    if 4 in entries and entries & S:
        return False
    if len(indices) == 3 and (entries <= S or entries == {4}):
        return False
    return True


def check_monomial(u, v, real):
    for a in (u, v):
        assert len(a) == 5 and all(type(x) is int and abs(x) <= 1 for x in a)
    assert any(u) and real in (0, 1)
    if any(v):
        assert first(u) < first(v) and dot(list(map(abs, u)), list(map(abs, v))) == 0
        assert sum(u) or sum(v)
        c = [sum(v) * x - sum(u) * y for x, y in zip(u, v)]
        assert c[first(c)] % 2 or c == [2, -1, -1, -1, 1]
    else:
        c = u
        assert not real or sum(c) == 0


def row(tag, a, T):
    kind = tag[0]
    if kind in ('G', 'E'):
        i, j = tag[1:]
        if kind == 'G':
            return 100 * (min(a[i], a[j]) - a[j] + a[i]) + T[i] - T[j]
        return 100 * max(a[i] + a[j] - 1, 0) - 37 * a[j] + T[i]
    u, v, real = tag[1:]
    value = 63 * a[first(u)] + T[first(u)]
    if any(v):
        value += 63 * a[first(v)] + T[first(v)]
    if dot(a, u) or dot(a, v):
        value -= 100
    if real:
        c = [sum(v) * x - sum(u) * y for x, y in zip(u, v)] if any(v) else u
        value += 37 * a[first(c)] - T[4 - first(c[::-1])]
    return value


certificates = json.loads(Path(__file__).with_name('five_certificates.json').read_text())
cases = {''.join(map(str, S)) for n in (2, 3, 4) for S in combinations(range(4), n)}
assert set(certificates) == cases
zero = [0] * 5
columns = terms = 0
for name, rows in certificates.items():
    S = set(map(int, name))
    assert sum(r for r, tag in rows) <= 2100
    for multiplier, tag in rows:
        assert type(multiplier) is int and multiplier > 0
        if tag[0] in ('G', 'E'):
            i, j = tag[1:]
            assert 0 <= i < j <= 4
        else:
            assert tag[0] == 'w'
            check_monomial(*tag[1:])
        terms += 1
    for i in range(5):
        T = zero.copy()
        T[i] = 1
        assert sum(r * row(tag, zero, T) for r, tag in rows) >= 1
    for n in range(2, 8):
        for indices in combinations_with_replacement(range(5), n):
            if not allowed(indices, S):
                continue
            a = [indices.count(i) for i in range(5)]
            assert sum(r * row(tag, a, zero) for r, tag in rows) >= 1
            columns += 1
print(f"Verified {len(cases)} certificates, {terms} weighted rows, "
      f"{columns} order columns and {5 * len(cases)} clock columns.")
