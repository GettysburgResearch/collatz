"""Exact finite checks for Mass. No density estimate is inferred."""
from fractions import Fraction as F


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def check():
    assert 3**11 < (2 * F(915, 1000))**20
    assert 56 / (1 - F(915, 1000))**2 < 7800
    for x in range(1, 13):
        for _ in range(80):
            if x == 1:
                break
            x = step(x)
        assert x == 1
    selected = []
    for n in range(1, 17):
        x, j = n, 0
        for _ in range(4):
            j += x % 2
            x = step(x)
        if j >= 3:
            selected.append(n)
    assert selected == [7, 9, 11, 14, 15]
    assert sum(F(3 * (x % 3 == 2) - 1, x) for x in selected) == F(2, 495)

    # Check cut uniqueness and affine strip with the finite analogue
    # of K at the cut, i.e. testing only the available continuation.
    for n in range(1, 4097):
        xs, qs, ds = [n], [0], [0]
        for _ in range(48):
            qs.append(qs[-1] + xs[-1] % 2)
            xs.append(step(xs[-1]))
            ds.append(11 * (len(xs) - 1) - 20 * qs[-1])
        cut = ds.index(max(ds))
        records = [i for i in range(len(ds))
                   if all(ds[i] > s for s in ds[:i])]
        assert [i for i in records if max(ds[i:]) <= ds[i]] == [cut]
        for i in records:
            assert 0 <= xs[i] * 2**i - 3**qs[i] * n < 6 * 2**i
        assert sum(max(ds[i:]) <= ds[i] + 9 for i in records) <= 10
    print("Constants, straight cutoff, 4096 finite paths and strips pass")


if __name__ == "__main__":
    check()
