"""Finite arithmetic tests for the two-arm comparison in Tilt.md."""
from fractions import Fraction as F
from collections import defaultdict
from functools import lru_cache


def step(x):
    return (x*(3 if x & 1 else 1)+(x & 1)) // 2


def update(g, d, e):
    assert g > 0
    other = e ^ (d & 1)
    lead = g + e - other
    numerator = 3**e*d + e - 3**lead*other
    assert lead >= 0 and not numerator % 2
    return lead, numerator//2


@lru_cache(None)
def check_tree(g, d, height):
    """Total expected stopped payoff and chance of a tie."""
    value = F(1, 3**g)
    if not g or not height:
        return value, F(g == 0)
    a, b = check_tree(*update(g, d, 0), height-1)
    c, e = check_tree(*update(g, d, 1), height-1)
    assert (a+3*c)/4 == value
    chance = (b+3*e)/4
    assert 0 <= chance <= value
    return value, chance


def check_pair(v, w, y):
    x, k, q, costs, trace, grades = v
    z, length, grade, costs_z, _, _ = w
    lag = k-length
    d = q-grade
    assert lag >= 0 and d >= 0
    theta = F(3**d, 2**lag)
    assert F(1, 3) < theta < 3
    assert theta*(x+costs) == z+costs_z
    b = z - int(theta*x)
    assert abs(b) <= 5*max(1, costs, costs_z)
    g = grades[lag]-d
    if g <= 0:
        return False
    D = trace[lag]-3**g*z
    r = x % 2**lag
    s = r
    for _ in range(lag):
        s = step(s)
    assert D == s - 3**g*(int(theta*r)+b)
    u = z
    for i in range(lag, k):
        assert trace[i] == 3**g*u + D
        g, D = update(g, D, trace[i] & 1)
        u = step(u)
        assert trace[i+1] == 3**g*u + D
        if not g:
            break
    assert not g and trace[k] == y
    return True


def run(m=14):
    floor = 2**m
    targets = defaultdict(list)
    for x in range(floor, 2*floor):
        trace, grades = [x], [0]
        for k in range(m+1):
            y, q = trace[k], grades[k]
            if y < floor:
                break
            costs = F(y*2**k, 3**q) - x
            targets[y].append((x, k, q, costs, trace, grades))
            trace.append(step(y))
            grades.append(q+(y & 1))
    pairs = lead = 0
    for y, records in targets.items():
        records.sort(key=lambda v: v[1])
        for i, v in enumerate(records):
            for w in records[:i]:
                pairs += 1
                lead += check_pair(v, w, y)
    assert lead > 0
    for g in range(1, 8):
        for d in range(-7, 8):
            check_tree(g, d, 10)
    print("m", m, "targets", len(targets), "pairs", pairs, "positive lead", lead)


if __name__ == "__main__":
    run()
