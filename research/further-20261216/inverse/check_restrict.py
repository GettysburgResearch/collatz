"""Exact finite checks of the trit packets in RESTRICT.md."""
from collections import Counter, defaultdict
from itertools import product
from math import prod


def centered(x, d):
    return (x + d // 2) % d - d // 2


def intervals(n, a=0):
    """All ordered systems of disjoint nonempty half-open intervals."""
    yield ()
    for left in range(a, n):
        for right in range(left + 1, n + 1):
            for tail in intervals(n, right):
                yield ((left, right), *tail)


def check_packets(exponent, grades, checked):
    n = len(grades)
    m = 2**exponent
    trits = [1]
    for r in grades:
        trits.append(trits[-1] * 3**r)
    q = trits[-1]
    # Character enumeration and unique centered integer labels.
    numerators = []
    labels = []
    for v in range(q):
        z = [
            centered(v * pow(m, i - n - 1, d), d)
            for i, d in enumerate(trits)
        ]
        numerators.append(z)
        assert z[0] == 0 and (m * z[-1] - v) % q == 0
        a = []
        for i in range(n):
            k, rem = divmod(z[i + 1] - m * z[i], trits[i])
            assert rem == 0
            a.append(k)
        labels.append(tuple(a))
    assert len(set(labels)) == q
    checked["paths"] += q
    checked["clocks"] += 1

    # Test every possible label cylinder of one interval.
    for left in range(n):
        for right in range(left + 1, n + 1):
            width = m ** (right - left)
            generator = pow(m, left - n - 1, q) * (q // trits[right]) % q
            groups = defaultdict(list)
            for v, a in enumerate(labels):
                groups[a[left:right]].append(v)
            for group in groups.values():
                checked["cylinders"] += 1
                for j, v in enumerate(group):
                    for w in group[:j]:
                        diff = numerators[v][right] - numerators[w][right]
                        assert diff == width * (
                            numerators[v][left] - numerators[w][left]
                        )
                        assert width * abs(centered((v - w) * generator, q)) <= q
                        checked["same-label pairs"] += 1

    for system in intervals(n):
        checked["boxes"] += 1
        multiplicities = Counter({0: 1})
        ratios = []
        for left, right in system:
            generator = pow(m, left - n - 1, q) * (q // trits[right]) % q
            r = (m ** (right - left) + 7) // 8
            grade = trits[right] // trits[left]
            ratios.append(min(grade, r))
            updated = Counter()
            for x, weight in multiplicities.items():
                for z in range(r):
                    updated[(x + z * generator) % q] += weight
            multiplicities = updated
        rank = len(system)
        size = len(multiplicities)
        assert size >= prod(ratios)
        assert size * max(multiplicities.values()) <= 2**rank * sum(
            multiplicities.values()
        )
        # Sumset cover (7) for the full set of representatives, k = 2.
        if rank <= 1:
            base = set(multiplicities)
            diff = {(x - y) % q for x in base for y in base}
            sums = {x + y for x in diff for y in diff}
            assert len(sums) <= 3 * 5**rank * size
            checked["sumsets"] += 1


def main():
    checked = Counter()
    for exponent, n in [(1, 5), (2, 4), (3, 3)]:
        for grades in product(range(exponent + 1), repeat=n):
            if sum(grades) <= 5:
                check_packets(exponent, grades, checked)
    print("RESTRICT finite checks")
    for key, value in checked.items():
        print(f"{key} {value:,}")


if __name__ == "__main__":
    main()
