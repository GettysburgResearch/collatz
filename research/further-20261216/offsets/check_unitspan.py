"""Integer checks for §2 of UNITSPAN.md. No dependencies."""
from itertools import combinations_with_replacement

G = {(0, 1): 9, (0, 2): 4, (1, 2): 6, (2, 3): 9, (3, 4): 9}
E = {(0, 3): 7, (1, 3): 9, (1, 4): 2, (2, 4): 2, (3, 4): 1}
c = [-100, -300, 215, -592, 112]


def local(indices):
    a = [indices.count(i) for i in range(5)]
    g = sum(x * min(a[i], a[j]) for (i, j), x in G.items())
    e = sum(x * max(a[i] + a[j] - 1, 0) for (i, j), x in E.items())
    w = int(a[2] > 0 or a[0] + a[1] != a[3] + a[4])
    result = 100 * (g + e - 5 * w) + sum(x * y for x, y in zip(c, a))
    assert result >= a[4]
    return result


pairs = [[local((i, j)) for j in range(i, 5)] for i in range(5)]
assert pairs == [[0, 0, 15, 8, 12], [0, 15, 8, 12], [130, 23, 27],
                 [16, 20], [224]]
triples = [min(local((i,) + t) for t in combinations_with_replacement(range(i, 5), 2))
           for i in range(5)]
assert triples == [108, 124, 438, 632, 836]

# Substitute the bounds (3) in the upper bound on wt D.
L = c.copy()
t = [0] * 5
for (i, j), x in G.items():
    L[i] -= 100 * x
    L[j] += 100 * x
    t[i] -= x
    t[j] += x
for (i, j), x in E.items():
    L[j] += 37 * x
    t[i] -= x
L[0] -= 500
L[2] -= 315
t[0] -= 5
t[2] -= 5
t[4] += 5
assert L == [-1900, 0, 0, 0, 1197]
assert t == [-25, -8, -6, -1, 14]
print("Checked 15 pairs, 35 triples and the coefficient identity.")
