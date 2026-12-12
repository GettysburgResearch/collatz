"""Exact Gram and centered-row identities. Does not test the limiting bounds."""

from fractions import Fraction


def require(value):
    if not value:
        raise AssertionError("finite Gram identity failed")


def iterate(op, f, n):
    for _ in range(n):
        f = op(f)
    return f


def cells(size):
    period = 2 * (size // 3)
    by_mass = {}
    for x in range(size // 3):
        y = 3 * x + 1
        for g in range(1, period + 1):
            y = (y + size * (y & 1)) // 2
            by_mass[x, y] = by_mass.get((x, y), 0) + 2**(period - g)
    return [(x, y, Fraction(a, 2**period - 1)) for (x, y), a in by_mass.items()]


TABLE = {3**j: cells(3**j) for j in range(1, 5)}


def push(f):
    result = [Fraction(0)] * (3 * len(f))
    for x, y, mass in TABLE[len(result)]:
        result[y] += 3 * mass * f[x]
    return result


def pull(f):
    result = [Fraction(0)] * (len(f) // 3)
    for x, y, mass in TABLE[len(f)]:
        result[x] += mass * f[y]
    return result


def gram(n, f):
    return iterate(pull, iterate(push, f, n), n)


def inner(f, g):
    require(len(f) == len(g))
    return sum(Fraction(a) * b for a, b in zip(f, g)) / len(f)


def sub(f, g):
    require(len(f) == len(g))
    return [a - b for a, b in zip(f, g)]


def controls():
    entries = layers = centers = 0
    for j in (1, 2):
        m = 3**j
        for n in (1, 2):
            columns = []
            for a in range(m):
                f = [int(x == a) for x in range(m)]
                col = gram(n, f)
                columns.append(col)
                require(col[a] >= 1 and min(col) >= 0)
                require(inner(f, col) == inner(iterate(push, f, n),
                                              iterate(push, f, n)))
                if n == 1:
                    require(pull(gram(n, push(f))) == gram(n + 1, f))
                entries += m
            require(all(columns[x][y] == columns[y][x]
                        for x in range(m) for y in range(m)))
            require(sum(columns[x][x] for x in range(m)) >= m)
            for x in range(m // 3):
                f = sub(columns[x], columns[x + m // 3])
                require(all(sum(f[y::m // 3]) == 0 for y in range(m // 3)))
                layers += 1
    delta = sub(push([1]), [1] * 3)
    for n in range(4):
        f = iterate(push, delta, n)
        require(pull(gram(n, delta)) == [inner(f, f)])
        for j in range(1, 5 - n):
            whole = iterate(push, [1], n + j)
            lhs = iterate(pull, whole, n)
            w = iterate(push, [1], n)
            rhs = gram(n, sub(iterate(push, [1], j), [1] * 3**j))
            require(sub(lhs, [inner(w, w)] * len(lhs)) == rhs)
            centers += len(rhs)
    return entries, layers, centers


if __name__ == "__main__":
    entries, layers, centers = controls()
    print(f"trit Gram: {entries} matrix entries, {layers} layers,"
          f" {centers} centered projections")
