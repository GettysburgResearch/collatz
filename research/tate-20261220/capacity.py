"""Exact final inequalities and small-instance checks for PACKING.md."""
import sys


def exact(y, b, e):
    """Enumerate the first gap directly, including nonunits."""
    if y % 3 == 0:
        return 0
    if b == 0:
        return int(e == 0)
    r = 0
    for g in range(1, e + 2):
        a = (y << g) - 1
        if a % 3 == 0:
            r += exact(a // 3, b - 1, e + 1 - g)
    return r


def small_checks():
    scale = 1 << 50
    for k in (2, 3, 4):
        n = 3**k
        table = [[0] * n for _ in range(5)]
        for e in range(8):
            table[0] = [scale * int(e == 0 and y % 3 != 0) for y in range(n)]
            for b in range(1, 5):
                new = [0] * n
                for y in range(n):
                    if y % 3:
                        new[y] = 2 * table[b][2*y % n] // 3
                    if y % 3 == 2:
                        j = (2*y - 1) // 3
                        new[y] += min(table[b-1][(j+i*n//3) % n] for i in range(3))
                table[b] = new
                for y in range(3**(b+1)):
                    assert new[y % n] * 3**e <= exact(y, b, e) * scale * 2**e
    for y in range(1, 55, 2):
        if y % 3:
            for t in range(13, 60):
                assert exact(y, 2, t-2) > 0


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    small_checks()
    k = int(sys.argv[1])
    a, b, r, limit = {10: (57, 100, 67361678, 1480),
                      12: (23, 40, 67128625, 1027)}[k]
    d = 10**8
    assert 2**a * r**b < d**b
    data = [tuple(map(int, line.split())) for line in sys.stdin]
    assert [e for e, _ in data] == list(range(400, 621))
    assert all(0 <= v <= 2**60 for _, v in data)
    c = [(v * 3**e) >> (50+e) for e, v in data]
    numerator = sum(u * r**e * d**(620-e) for (e, _), u in zip(data, c))
    den = d**620
    assert 1000 * numerator > limit * den
    J = 512
    assert limit**J > (620*J + 1) * 1000**J
    if k == 12:
        weights = [u * r**e * d**(620-e) for (e, _), u in zip(data, c)]
        assert sum((e-523)*v for (e, _), v in zip(data, weights)) <= 0
        assert sum((e-530)**2*v for (e, _), v in zip(data, weights)) < 1300*numerator
        assert 2*1300 < 9*J
        assert limit**J > 2*(620*J + 1)*1000**J
        assert 3**250 > 2**396  # log2(3) > 1.584
        assert 575 * 526000 > 780 * (526000 - 584 * 240)
        print("weighted mean <= 523, variance < 1300, width exponent > 0.78")
    print("K =", k, "P(r/d) rounded down to millionths =", 10**6*numerator//den,
          "exponent =", (a, b), "J =", J, "OK")


if __name__ == "__main__":
    main()
