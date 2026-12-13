"""Finite integer checks for PACKETS.md, independent of any limiting theorem."""

from collections import Counter, defaultdict


def require(condition):
    if not condition:
        raise AssertionError


def iterate(x, t):
    """Return the endpoint, grade and intercept numerator at t steps."""
    y, q, intercept = x, 0, 0
    for i in range(t):
        if y % 2:
            y = (3 * y + 1) // 2
            q += 1
            intercept = 3 * intercept + (1 << i)
        else:
            y //= 2
    require((y << t) == 3**q * x + intercept)
    return y, q, intercept


def first_four(x):
    y, q = x, 0
    for t in range(1501):
        if y == 4:
            return t, q
        if y % 2:
            y = (3 * y + 1) // 2
            q += 1
        else:
            y //= 2
    raise AssertionError("finite control exceeded its selected cutoff")


def progressions():
    count = 0
    for ell in range(7):
        for d in range(1, 10, 2):
            modulus = d << ell
            for u in range(modulus):
                k = modulus + u
                for y in range(1, 40, 2):
                    a, p, b = iterate(k * y, ell)
                    aa, pp, bb = iterate((k + modulus) * y, ell)
                    spacing = d * 3**p * y
                    require((p, b) == (pp, bb))
                    require(aa - a == spacing and spacing % 2 == 1)
                    count += 1
    return count


def arrivals(K=4096, j=10):
    ys = [(2 << (j - i)) * 3**i - 1 for i in range(j + 1)]
    v = ys[j]
    segment = []
    for i, y in enumerate(ys[:-1]):
        r = j - i
        end, g, b = iterate(y, r)
        require((end, g, b) == (v, r, 3**r - 2**r))
        segment.append((i, y, r, g, b))
    sizes, pairs = Counter(), Counter()
    checked = 0
    for k in range(K, 2 * K):
        groups = defaultdict(list)
        for i, y, r, g, b in segment:
            x = k * y
            t, p = first_four(x)
            m, q = t - r, p - g
            if not 0 <= q <= m:
                continue
            groups[m, q].append(i)
            ell = (k + i) % 9
            if t < ell:
                continue
            z, prefix, _ = iterate(x, ell)
            require(first_four(z) == (t - ell, p - prefix))
            # The prefix product is k*(v - beta_i)/(4 R(m,q)).
            require((x * 3**p << (m + r)) ==
                    (k * ((v << r) - b) * 3**q << t))
            checked += 1
        sizes[max(map(len, groups.values()), default=0)] += 1
        for (m, q), indices in groups.items():
            for pos, first in enumerate(indices):
                for second in indices[pos + 1:]:
                    pairs[first, second] += 1
                    a, c = first_four(k * ys[first])
                    b, d = first_four(k * ys[second])
                    require(a + first == b + second == m + j)
                    require(c + first == d + second == q + j)
    require(sum(sizes.values()) == K and max(sizes) >= 3)
    return checked, sorted(sizes.items()), pairs.most_common(1)


if __name__ == "__main__":
    print("progression lifts", progressions())
    print("arrival checks, largest groups, most frequent pair", arrivals())
