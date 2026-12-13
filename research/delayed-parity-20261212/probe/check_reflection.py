"""Small exact tests for REFLECTION and DUAL. No numerical transforms."""

from collections import Counter
from math import comb


def require(equality, *context):
    if not equality:
        raise AssertionError(context)


def trace(x, length):
    q = 0
    for _ in range(length):
        yield q, x
        e = x % 2
        x = (3**e * x + e) // 2
        q += e
    yield q, x


def measure(h, c, n):
    """Unscaled observed masses and products, denominator 2^n."""
    mass, signed = Counter(), Counter()
    for x in range(1 << n):
        for (i, u), (q, v) in zip(trace(x, n), trace(3**h * x + c, n)):
            if i == h + q:
                break
        else:
            mass[i, h + q] += 1
            signed[i, h + q] += (-1)**((u + v) % 2)
    return mass, signed


def reflect(mass):
    out = Counter()
    for (i, j), v in mass.items():
        require(i < j, i, j)
        out[i, j] += v
        out[j, i] -= v
    return out


def propagate(mass, signed):
    """Apply 4A to mass and 4B to signed, including boundary terms."""
    out = Counter()
    for (i, j), v in mass.items():
        for a in (0, 1):
            for b in (0, 1):
                out[i + a, j + b] += v + (-1)**(a + b) * signed[i, j]
    return out


def update_tests():
    laws = hits = 0
    for h in (1, 2, 3, 4, 7, 13):
        for c in (-37, -4, 0, 1, 2, 15, 81):
            mass, signed = measure(h, c, 0)
            for n in range(1, 12):
                predicted = propagate(reflect(mass), reflect(signed))
                prev = sum(mass.values())
                mass, signed = measure(h, c, n)
                hits += sum(mass.values()) < 2 * prev
                actual = Counter({k: 2 * v for k, v in reflect(mass).items()})
                require(actual == predicted, n, h, c)
                laws += 1
    require(hits > 0)
    return laws, hits


def independent_tests():
    tests = 0
    for h in (1, 2, 3, 8, 15, 23):
        mass = Counter({(0, h): 1})
        for n in range(1, 45):
            nxt = propagate(mass, Counter())
            mass = Counter({(i, j): v for (i, j), v in nxt.items() if i < j})
            weights = Counter({i: comb(n, i) for i in range(n + 1)})
            for i in range(n + 1):
                for j in range(max(i + 1, h), h + n + 1):
                    det = weights[i] * weights[j - h] - weights[j] * weights[i - h]
                    require(mass[i, j] == det, n, h, i, j)
            require(sum(mass.values()) ==
                    sum(comb(2 * n, n + s) for s in range(-h + 1, h + 1)
                        if -n <= s <= n), n, h)
            tests += 1
    return tests


def character_tests():
    """Cyclotomic test. Evaluate the coefficient in Z[t]/(1+t^(N/2))."""
    total = nonzero = 0
    for length in range(0, 6):
        for b in range(1, 4):
            size = 1 << (length + b)
            rows = [list(trace(x, length))[-1] for x in range(size)]
            for j in range(1, 1 << b, 2):
                for ell in range(size):
                    counts = Counter()
                    for x, (q, y) in enumerate(rows):
                        i = ((j * y << length) - ell * x) % size
                        counts[q, i % (size // 2)] += 1 if i < size // 2 else -1
                    support = {q for (q, i), v in counts.items() if v}
                    for q in support:
                        require((ell - j * 3**q) % (1 << b) == 0, q, b, j, ell)
                    nonzero += len(support)
                    total += length + 1
    return total, nonzero


if __name__ == "__main__":
    print("reflected transitions, including steps with new hits", *update_tests())
    print("independent killed kernels", independent_tests())
    print("graded coefficients, nonzero", *character_tests())
