"""Integer inequalities for CUBIC.md. No external packages."""
from itertools import combinations, combinations_with_replacement
import json
from pathlib import Path


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def first(a):
    return next(i for i, x in enumerate(a) if x)


def allowed(indices, S):
    if len(indices) == 2:
        i, j = indices
        if i == j or (j == 4 and i not in S) or {i, j} <= S:
            return False
        return True
    return not (4 in indices and set(indices) & S)


def balanced(u, v):
    return [sum(v) * x - sum(u) * y for x, y in zip(u, v)] if any(v) else u


def check_tag(tag, branch):
    kind = tag[0]
    if kind == 't':
        assert len(tag) == 2 and 0 <= tag[1] < 4
        return
    r = tag[-1]
    assert r == 4 or r == branch or (kind == 'w' and r == -1)
    if kind in ('G', 'E'):
        _, i, j, _ = tag
        assert 0 <= i < j <= 4
        return
    assert kind == 'w'
    _, u, v, _ = tag
    for a in (u, v):
        assert len(a) == 5 and all(type(x) is int and abs(x) <= 1 for x in a)
    assert any(u)
    if any(v):
        assert first(u) < first(v) and all(x * y == 0 for x, y in zip(u, v))
        assert sum(u) or sum(v)
        c = balanced(u, v)
        assert c[first(c)] % 2 or c == [2, -1, -1, -1, 1]
    else:
        assert r == -1 or sum(u) == 0


def row(tag, a, T):
    kind = tag[0]
    if kind == 't':
        i = tag[1]
        return T[i] - T[i+1]
    if kind in ('G', 'E'):
        _, i, j, r = tag
        h, l = i, j
        if kind == 'G':
            value = 100 * (min(a[i], a[j]) - a[j]) + 63 * a[i] + T[i]
        else:
            value = 100 * max(a[i] + a[j] - 1, 0) - 37 * (a[i] + a[j]) + T[i] + T[j]
    else:
        _, u, v, r = tag
        value = 63 * a[first(u)] + T[first(u)]
        if any(v):
            value += 63 * a[first(v)] + T[first(v)]
        if dot(a, u) or dot(a, v):
            value -= 100
        c = balanced(u, v)
        h, l = first(c), 4 - first(c[::-1])
    if r == 4:
        value += 37 * a[h] - T[l]
    elif r != -1:
        value += 37 * a[r] - T[r+1]
    return value


certificates = json.loads(Path(__file__).with_name('cubic_certificates.json').read_text())
cases = {''.join(map(str, S)) for n in (2, 3, 4) for S in combinations(range(4), n)}
for name in cases:
    if name not in certificates:
        assert all(f'{name}-{s}' in certificates for s in range(4))
zero = [0] * 5
columns = terms = 0
for name, rows in certificates.items():
    labels, _, suffix = name.partition('-')
    assert labels in cases
    S = set(map(int, labels))
    branch = int(suffix) if suffix else None
    assert branch is None or 0 <= branch < 4
    assert sum(r for r, tag in rows) <= 3700
    for multiplier, tag in rows:
        assert type(multiplier) is int and multiplier > 0
        check_tag(tag, branch)
        terms += 1
    for i in range(5):
        T = zero.copy()
        T[i] = 1
        assert sum(r * row(tag, zero, T) for r, tag in rows) >= 1
    for n in range(2, 6):
        for indices in combinations_with_replacement(range(5), n):
            if not allowed(indices, S):
                continue
            a = [indices.count(i) for i in range(5)]
            assert sum(r * row(tag, a, zero) for r, tag in rows) >= 1
            columns += 1
print(f"Verified {len(certificates)} certificates, {terms} weighted rows, "
      f"{columns} order columns and {5 * len(certificates)} clock columns.")
