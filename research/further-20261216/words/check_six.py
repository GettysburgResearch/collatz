"""Check the integer inequalities of SIXRANK.md using Python 3."""
from itertools import combinations, combinations_with_replacement
import json
from pathlib import Path


def first(a):
    return next(i for i, x in enumerate(a) if x)


def mono(v, index):
    return [int(x == index) - int(x == -index) for x in v]


def balanced(u, v):
    return [sum(v) * x - sum(u) * y for x, y in zip(u, v)]


def check(tag, core):
    kind = tag[0]
    if kind in ('t', 'L', 'D'):
        assert len(tag) == 2 and 0 <= tag[1] < (6 if kind == 'D' else 5)
    elif kind in ('G', 'E'):
        ids = tag[1:]
        assert ids == sorted(set(ids)) and min(ids) >= 0 and max(ids) < 6
        assert len(ids) == 2 or (kind == 'E' and len(ids) == 3 and
                                 len(set(ids) & core) == 2)
    else:
        assert kind == 'w'
        _, v, pivot = tag
        assert len(v) == 6 and all(type(x) is int for x in v)
        groups = set(map(abs, v)) - {0}
        if pivot == -1:
            assert groups == {1}
            return
        assert 0 <= pivot < 3 and groups == {1, 2, 3}
        assert sum(mono(v, pivot + 1)) != 0
        free, = [abs(x) for i, x in enumerate(v) if i not in core and x]
        u, w = [mono(v, r) for r in (1, 2, 3) if r != free]
        assert sum(u) or sum(w)
        c = balanced(u, w)
        assert c[first(c)] % 2


def value(tag, a, T):
    kind = tag[0]
    i = tag[1]
    if kind == 't':
        return T[i] - T[i+1]
    if kind == 'L':
        return a[i] - a[i+1]
    if kind == 'G':
        j = tag[2]
        return 100 * (min(a[i], a[j]) - a[j] + a[i]) + T[i] - T[j]
    if kind in ('D', 'E'):
        return 100 * max(sum(a[j] for j in tag[1:]) - 1, 0) - 37 * a[tag[-1]] + T[i]
    _, v, pivot = tag
    m = [mono(v, r) for r in range(1, 1 + max(map(abs, v)))]
    result = sum(63 * a[first(u)] + T[first(u)] for u in m)
    if any(sum(x * y for x, y in zip(a, u)) for u in m):
        result -= 100
    if pivot >= 0:
        for j, u in enumerate(m):
            if j == pivot:
                continue
            c = balanced(u, m[pivot])
            result += 37 * a[first(c)] - T[5 - first(c[::-1])]
    return result


certs = json.loads(Path(__file__).with_name('six_certificates.json').read_text())
names = {''.join(map(str, ids)) + '5' for n in (3, 4)
         for ids in combinations(range(5), n) if n == 3 or 0 in ids}
assert set(certs) == names
zero = [0] * 6
terms = columns = 0
for name, cert in certs.items():
    for weight, tag in cert:
        assert type(weight) is int and weight > 0
        check(tag, set(map(int, name)))
        terms += 1
    for i in range(6):
        T = zero.copy()
        T[i] = 1
        assert sum(w * value(tag, zero, T) for w, tag in cert) >= 0
    for n in (2, 3):
        for block in combinations_with_replacement(range(6), n):
            a = [block.count(i) for i in range(6)]
            assert sum(w * value(tag, a, zero) for w, tag in cert) >= a[5]
            columns += 1
print(f"Verified {len(certs)} certificates, {terms} terms, "
      f"{columns} order columns and {6 * len(certs)} clock columns.")
