"""Check the necessary trits of every first late rival in small inverse trees."""
from collections import Counter
from check_pairs import step, walk


def check(x, n, j, z, q):
    assert x >= 4*n and 0 < j <= n and x <= 2*z < 2*x
    a = num = 0
    w = z
    for i in range(j):
        if w % 2:
            a += 1
            num = 3*num+(1 << i)
        w = step(w)
        assert w >= x
    Y, qp = walk(w, n)
    assert (Y, q) == walk(x, n)
    d = q-qp
    assert 0 <= d <= a and 3**(a-d) >= 1 << (j-1)
    scale = 3**d
    D = w-scale*x
    assert abs(D) <= n*scale
    # Generate exactly the possible D from the prefix numerator and d,
    # then derive the allowed residue without using x for the construction.
    first = num*pow(2, -j, scale) % scale - n*scale
    choices = range(first, n*scale+1, scale)
    assert len(choices) <= 2*n+1 and D in choices
    modulus = 3**(a-d)
    allowed = set()
    for difference in choices:
        u, rem = divmod(num-(difference << j), scale)
        assert rem == 0
        allowed.add((u*pow(2, -j, modulus)) % modulus)
    assert x % modulus in allowed
    return d


def census(n, delay):
    events = Counter()
    for x in range(4*n+1, 1 << n, 2):
        Y = x
        for _ in range(n):
            Y = step(Y)
            if Y <= x:
                break
        else:
            _, q = walk(x, n)
            layer = [Y]
            for t in range(1, n+delay+1):
                layer = [2*y for y in layer]+[(2*y-1)//3 for y in layer if y % 3 == 2]
                if min(layer) >= x:
                    continue
                if t > n:
                    events["launches"] += 1
                    for z in layer:
                        if z < x:
                            d = check(x, n, t-n, z, q)
                            events["rivals"] += 1
                            events["positive d"] += int(d > 0)
                            events["max delay"] = max(events["max delay"], t-n)
                break
    assert events["positive d"] and events["max delay"] > 1
    print(n, delay, dict(events))


if __name__ == "__main__":
    census(12, 10)
    census(14, 8)
