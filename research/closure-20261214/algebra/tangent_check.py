"""Finite identities for TANGENT.md. No asymptotic estimates are tested."""

from collections import Counter
from math import log2

NUM_H, DEN_H = 50, 27
LIMIT = 24


def shortcut(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def score(t, n):
    return t * DEN_H - n * NUM_H


def inspect(y):
    visits, firsts = Counter(), Counter()
    weak_visits, weak_firsts = Counter(), Counter()
    paths = [(y, (), (), (0,))]
    seen = set()
    total = weak = 0
    for t in range(1, LIMIT + 1):
        children = []
        for x, states, clocks, scores in paths:
            pred = [2 * x]
            if x % 3 == 2:
                pred.append((2 * x - 1) // 3)
            for u in pred:
                assert shortcut(u) == x
                odd = u & 1
                times = clocks + ((t,) if odd else ())
                n = len(times)
                raw = scores + (score(t, n),)
                past = states + (u,)
                children.append((u, past, times, raw))
                if not odd:
                    continue
                total += 1
                assert (t, u) not in seen
                seen.add((t, u))
                visits[n, t] += 1
                if y not in past:
                    firsts[n, t] += 1
                gaps = (0,) + times
                j = max(range(n + 1), key=lambda i: (-score(gaps[i], i), i))
                r = gaps[j]
                assert r == max(i for i in range(t + 1) if raw[i] == min(raw))
                assert all(raw[k] > raw[r] for k in range(r + 1, t + 1))
                if not j:
                    continue
                z = past[r - 1]
                assert z % 2 and (j == n or z % 3)
                if j == n and z % 3:
                    weak_visits[n, t] += 1
                    if y not in past:
                        weak_firsts[n, t] += 1
                weak += 1
                assert z * 3**j <= y << r
                assert all(score(r - gaps[j - k], k) <= 0
                           for k in range(1, j + 1))
                m = ((y << r) // 3**j).bit_length() - 1
                if m <= r:
                    assert sum(s & 1 for s in past[r-m:r]) >= m * DEN_H // NUM_H
                if y in past[:r]:
                    assert y in {1, 2}
                    # Dropping all raw laps may split a gap at an even root.
                    last = max(i for i in range(r) if past[i] == y) + 1
                    assert last % 2 == 0
                    assert raw[r] == min(raw[last : r + 1])
                    assert y not in past[last:r]
        paths = children
    if y in {1, 2}:
        for (n, t), value in visits.items():
            nlap = min(n, t // 2)
            expected = sum(firsts[n - i, t - 2 * i] for i in range(nlap + 1))
            expected += int(y == 1 and t == 2 * n)
            assert expected == value
        assert all(weak_visits[pair] >= n for pair, n in weak_firsts.items())
    else:
        assert visits == firsts
    return total, weak


def check_tangents():
    h = NUM_H / DEN_H
    gamma = log2(3)

    def tangent(v, u):
        return u * log2(v / (v - 1)) + log2(v - 1) - gamma

    for i in range(101):
        c = gamma + i * (h - gamma) / 100
        prev = tangent(h, c)
        for j in range(1, 101):
            v = h + j * (2 - h) / 100
            cur = tangent(v, c)
            assert cur > prev
            prev = cur
            a = (v + c) / 2
            assert abs(tangent(v, a) - (cur + tangent(v, v)) / 2) < 1e-12


if __name__ == "__main__":
    check_tangents()
    totals = [inspect(y) for y in range(1, 30) if y % 3]
    print("gap words, nonempty weak prefixes", *map(sum, zip(*totals)))

