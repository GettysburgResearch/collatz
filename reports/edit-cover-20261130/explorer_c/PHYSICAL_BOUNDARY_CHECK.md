# Labeled adjacent-precursor replay

This local exact-integer check directly iterates the positive shortcut map for every `a=1,…,100000`. It checks both target labels for every allowed inverse depth on each arm, including depth zero. It also checks every source in the sample on which both selected representatives must be smaller. The two arm counts are each 149,995, and 173 bases meet both shrinking conditions. This finite replay checks the formulas in [the written proof](../../../research/edit-cover-20261130/explorer_c/PHYSICAL_BOUNDARY_SUBDIVISION.md).

```python
def step(n):
    return (3*n + 1)//2 if n % 2 else n//2


def advance(n, depth):
    for _ in range(depth):
        n = step(n)
    return n


lower = upper = shrink = 0
for a in range(1, 100001):
    b, k = a + 1, 0
    while True:
        assert advance(2*b - 2, k + 1) == a
        assert advance(2*b - 1, k) == 2*a + 1
        lower += 1
        if b % 3:
            break
        b, k = 2*(b//3), k + 1

    c, j = a, 0
    while True:
        assert advance(2*c + 1, 2*j) == 2*a + 1
        assert advance(2*c + 2, 2*j + 1) == a + 1
        upper += 1
        if c % 3:
            break
        c, j = 4*(c//3), j + 1

    if a % 64 == 0 and (a + 1) % 9 == 0:
        assert 0 < 8*((a + 1)//9) - 2 < a
        assert 0 < 54*(a//64) + 1 < a
        shrink += 1

assert (lower, upper, shrink) == (149995, 149995, 173)
```
