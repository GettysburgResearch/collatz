"""Exact bounded checks for FINITE_SUMS. Run with python -OB.

The computations use integer polynomial products packed in base 2^b.
No FFT rounding and no numerical assertions about the limiting density.
"""
from collections import Counter
from itertools import product


def require(ok, data):
    if not ok:
        raise ArithmeticError(data)


def convolve(x, y):
    n = len(x)
    size = ((sum(x)*sum(y)).bit_length()+7)//8
    def pack(v):
        return int.from_bytes(b"".join(t.to_bytes(size, "little") for t in v), "little")
    raw = (pack(x)*pack(y)).to_bytes(2*n*size, "little")
    def digit(i):
        return int.from_bytes(raw[size*i:size*(i+1)], "little")
    z = [digit(i)+digit(i+n) for i in range(n)]
    require(sum(z) == sum(x)*sum(y), n)
    return z


def shortcut(n, x):
    q = 0
    for _ in range(n):
        if x % 2:
            x, q = (3*x+1)//2, q+1
        else:
            x //= 2
    return q, x


def main():
    c = [0]
    checked = 0
    print("n min2 max2 min4 max4 energy")
    for n in range(1, 15):
        m = 1 << n
        c = c + [3*v+m//2 for v in c]
        p = [0]*m
        for v in c:
            p[v % m] += 1
        by_input = Counter()
        by_count = set()
        for x in range(m):
            q, y = shortcut(n, x)
            v = (m*y - 3**q*x) % m
            require((q, v) not in by_count, (n, x, v))
            by_count.add((q, v))
            by_input[v] += 1
            checked += 1
        require(p == [by_input[i] for i in range(m)], n)
        two = convolve(p, p)
        four = convolve(two, two)
        opposite = [two[-i] for i in range(m)]
        energy = sum(v*v for v in two)
        require(convolve(two, opposite)[0] == energy, n)
        if n <= 4:
            exact = Counter(sum(t) % m for t in product(c, repeat=4))
            require(four == [exact[i] for i in range(m)], n)
        print(n, min(two), max(two), min(four), max(four), energy)
    print(checked, "ordinary input classes")


if __name__ == "__main__":
    main()
