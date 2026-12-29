"""Finite checks for Composite, Multiplicity, Constants, Memory, Stabilization.
Run with python3 -B research/adversarial/check_maps.py, no dependencies.
No asymptotic or new orbit exclusions are certified by this program.
"""
from collections import Counter, defaultdict
from itertools import product
from math import comb, log, gcd
from fractions import Fraction


def parity(a, b, n, k):
    word = []
    for _ in range(k):
        word.append(n & 1)
        n = (a * n + b if n & 1 else n) // 2
    return tuple(word), n


def grade_term(a, w):
    h = z = 0
    for j, bit in enumerate(w):
        if bit:
            h += 1
            z = a * z + 2**j
    return h, z


def maps(a, k):
    by_word = {}
    for r in range(2**k):
        w, z = parity(a, 1, r, k)
        h, B = grade_term(a, w)
        assert (a**h * r + B) == 2**k * z
        assert 0 <= z < a**h and w not in by_word
        assert parity(a, 1, 2**k + r, k) == (w, a**h + z)
        # First h ones in the reverse word realize the address.
        addr = sum(a**i * pow(2, -g, a**h)
                   for i, g in enumerate(j+1 for j, u in enumerate(w[::-1]) if u))
        assert addr % a**h == z
        by_word[w] = h, z
    return by_word


def odd_constant(a, b, k, classes):
    fwd, rev = defaultdict(set), defaultdict(set)
    for r in range(2**k):
        w, z = parity(a, b, r, k)
        h, old = classes[w]
        fwd[h, old].add(z)
        rev[h, z].add(old)
    assert all(len(s) <= b+1 for s in fwd.values())
    assert all(len(s) <= gcd(b, a**h) for (h, _), s in rev.items())

def cut_test(a, k, rows):
    # 9/20 > log_a(2) for all a >= 5.
    beta = Fraction(9, 20)
    assert 2**20 < a**9
    split, overlap = defaultdict(Counter), defaultdict(set)
    for w, address in rows[k].items():
        h = score = j = i = 0
        for t, bit in enumerate(w, 1):
            h += bit
            if 9*t - 20*h >= score:
                j, i, score = t, h, 9*t - 20*h
        v = w[j:]
        assert all(sum(v[:t]) > beta*t for t in range(1, len(v)+1))
        h, B = grade_term(a, v)
        bound = sum(Fraction(2**t, a**(1+(9*t)//20)) for t in range(len(v)))
        assert Fraction(B, a**h) <= bound
        split[j, i][address] += 1
        overlap[j, i, address].add(v)
        assert len(overlap[j, i, address]) <= 1 + int(bound)
    for (j, i), members in split.items():
        prefix = Counter(z for h, z in rows[j].values() if h == i)
        C = max(len(overlap[j, i, address]) for address in members)
        for q in (2, 3):
            assert (sum(m**q for m in members.values()) <=
                    C**(q-1) * 2**(k-j) * sum(m**q for m in prefix.values()))


def memory_test(r, ell):
    wanted = defaultdict(list)
    grade = r + ell//2
    for w in product((0, 1), repeat=ell):
        if sum(w) == ell//2:
            u = (1,)*r + w
            h, B = grade_term(3, u)
            assert h == grade
            wanted[B % 3**h].append((w, B))
    legal = hits = 0
    for v in product((0, 1), repeat=r+ell):
        if sum(v) != grade:
            continue
        h, B = grade_term(3, v)
        for w, Bu in wanted.get(B % 3**h, ()):
            y = -1 - (B-Bu)//3**h
            p, last = parity(3, 1, y, r)
            assert p == v[:r]
            legal += 1
            if last == -1:
                j, c = grade_term(3, v[r:])
                g, d = grade_term(3, w)
                assert c - 3**j == d - 3**g
                hits += 1
    return legal, hits


def projections(a, d):
    # Common clock, distinct offsets in each CRT projection after deepening.
    assert a % d == 0 and gcd(a//d, d) == 1 and d > 1
    for n in range(1, 5):
        seen = set()
        for gaps in product(range(1, 6), repeat=n):
            G = sum(gaps)
            b = sum(a**i * 2**(G-sum(gaps[:i+1])) for i in range(n))
            m = d**(16*n)
            item = (G, (b * pow(2, -G, m)) % m)
            assert item not in seen
            seen.add(item)
    # Changing one base-d digit generates that prime component one level down.
    for L in (1, 2):
        for step in range(1, d**L):
            if step % d:
                parts = [b for b in (3, 5, 7, 9) if d % b == 0 and gcd(b, d//b) == 1]
                assert any(step % b and b**L // gcd(step, b**L) >= b**(L-1)
                           for b in parts)


if __name__ == "__main__":
    for A, parts in [(15, (3, 5, 15)), (21, (3, 7, 21)), (45, (9, 5, 45))]:
        for d in parts:
            projections(A, d)
    for a in (3, 5, 7, 9, 15, 21, 45):
        rows = [maps(a, k) for k in range(13)]
        counts = [Counter(r.values()) for r in rows]
        for k in range(1, len(rows)):
            for w, z in rows[k].items():
                assert counts[k][z] >= counts[k-1][rows[k-1][w[:-1]]]
            for b in (3, 5, 15):
                odd_constant(a, b, k, rows[k])
            if a >= 5:
                cut_test(a, k, rows)
            m = counts[k]
            assert sum(v*v for v in m.values()) == sum(m[z] for z in rows[k].values())
            assert abs(sum(v*log(2**k/v) + v*log(v) for v in m.values())/2**k
                       - k*log(2)) < 1e-10
        print("a, maps at 12, largest fiber", a, len(m), max(m.values()))
    print("legal prefixes, fixed point arrivals", memory_test(9, 7))
