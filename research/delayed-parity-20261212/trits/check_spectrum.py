"""Finite affine and trit calculations, independent of the spectral limits."""

from itertools import combinations, product


def require(ok):
    if not ok:
        raise AssertionError("finite spectrum control failed")


def clocks(length, s):
    for bars in combinations(range(1, s), length - 1):
        cut = (0,) + bars + (s,)
        yield tuple(b - a for a, b in zip(cut, cut[1:]))


def numerator(w):
    d = p = 0
    for g in w:
        d = 3 * d + (1 << p)
        p += g
    return d


def image(w, x, modulus):
    return (3**len(w) * x + numerator(w)) * pow(2, -sum(w), modulus) % modulus


def returns():
    """Compare words and maps, truncating each word to at most r+6 bits."""
    count = 0
    m = 3**3
    for r in range(3):
        l = r + 1
        mm = m * 3**l
        words = [w for s in range(l, r + 7) for w in clocks(l, s)]
        images = {w: [image(w, x, mm) for x in range(m)] for w in words}
        routes = [[0] * m for _ in range(m)]
        affine = {}
        for w, v in product(words, repeat=2):
            if w[-1] == v[-1]:
                continue
            power = sum(v) - sum(w)
            mass = 3**l << (2 * (r + 6) - sum(v) - sum(w))
            if (images[w][0] - images[v][0]) % 3**l:
                continue
            lookup = {z: y for y, z in enumerate(images[v])}
            for x, z in enumerate(images[w]):
                routes[x][lookup[z]] += mass
            slope = pow(2, power, mm)
            raw = (slope * numerator(w) - numerator(v)) % mm
            require(raw % 3**l == 0)
            term = slope % m, raw // 3**l
            affine[term] = affine.get(term, 0) + mass
            count += 1

        from_maps = [[0] * m for _ in range(m)]
        trace = trace2 = 0
        for (a, b), w in affine.items():
            for x in range(m):
                z = (a * x + b) % m
                from_maps[x][z] += w
                trace += w * (x == z)
                for (c, d), v in affine.items():
                    trace2 += w * v * ((c * z + d) % m == x)
        require(routes == from_maps)
        require(trace == sum(routes[i][i] for i in range(m)))
        require(trace2 == sum(x * x for row in routes for x in row))
        require(all(sum(row) == sum(affine.values()) for row in routes))
    return count


def spacing():
    count = 0
    for l in range(1, 5):
        for s in range((9 * l + 4) // 5, 4 * l + 1):
            words = list(clocks(l, s))
            out = [image(w, 29, 3**(5*l)) for w in words]
            require(len(out) == len(set(out)))
            require(all(numerator(w) < 3**l * 2**s for w in words))
            count += len(words)
    return count


def overlap():
    """Count intervals of included k-labels rather than listing them all."""
    count = 0
    for m in (5, 10, 15):
        d = m // 5
        size = 2**(6 * m)
        for e in range(-d, d + 1):
            for num in range(-2**(2*d), 2**(2*d) + 1):
                shared = 0
                for a in range(-m, m + 1):
                    if abs(a + e) > m:
                        continue
                    shift = num * 2**(2 * m - a - e - d)
                    shared += max(size - abs(shift), 0)
                require(2 * shared >= (2 * m + 1) * size)
                count += 1
    return count


if __name__ == "__main__":
    print(f"trit spectrum: {returns()} word pairs, {spacing()} spaced words,"
          f" {overlap()} overlaps")
