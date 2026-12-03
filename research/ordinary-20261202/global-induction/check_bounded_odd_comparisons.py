"""Replay finite ordinary witnesses in the bounded-odd comparison proof."""

from collections import defaultdict
from itertools import combinations


def require(condition, description):
    if not condition:
        raise ValueError(description)


def step(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def valuation(value, prime):
    result = 0
    while value % prime == 0:
        result += 1
        value //= prime
    return result


def score(value):
    seen = set()
    result = 0
    while value != 1:
        require(value not in seen and len(seen) < 20000, "finite fixture did not reach one")
        seen.add(value)
        result += 1 if value % 2 else -1
        value = step(value)
    return result


def witnesses(value, budget):
    clock = odd = offset = 0
    current = value
    while True:
        require(current * 2**clock == 3**odd * value + offset, "ordinary word formula")
        yield current, clock, odd
        if current % 2:
            if odd == budget:
                break
            offset = 3 * offset + 2**clock
            odd += 1
        current = step(current)
        clock += 1


def main():
    budget = 4
    families = [(1, -1), (2, -2), (3, -1), (5, 1), (5, -7)]
    by_target = defaultdict(list)
    potentials = {}
    for lane, (coefficient, shift) in enumerate(families):
        for exponent in range(22):
            source = coefficient * 3**exponent + shift
            if source <= 0:
                continue
            vertex = (lane, exponent)
            potentials[vertex] = (
                score(source) + 2 * (exponent + valuation(coefficient, 3))
                + valuation(coefficient, 2)
            )
            for target, clock, odd in witnesses(source, budget):
                by_target[target].append((vertex, coefficient * 3**(exponent + odd), clock))

    balanced = unbalanced = unequal_clocks = cross_core = 0
    for hits in by_target.values():
        for left, right in combinations(hits, 2):
            (v, lead, i), (w, other_lead, j) = left, right
            if v == w:
                continue
            if lead * 2**j == other_lead * 2**i:
                require(potentials[v] == potentials[w], "balanced edge changed its level")
                balanced += 1
                unequal_clocks += i != j
            else:
                unbalanced += 1
                cross_core += (families[v[0]][0] % 5 == 0) != (families[w[0]][0] % 5 == 0)
    require(min(balanced, unbalanced, unequal_clocks, cross_core) > 0, "missing control case")

    for k in range(2, 120):
        source = (4**k - 1) // 3
        require(3 * source + 1 == 4**k, "single-step source certificate")
        for exponent in (2*k - 1, 2*k):
            value = 2**exponent - 1
            for _ in range(exponent):
                require(value % 2 == 1, "premature end of Mersenne ascent")
                value = step(value)
            require(value == 3**exponent - 1, "Mersenne crest")
            require(step(step(value)) == (3**(2*k) - 1) // 4, "paired crest meeting")
    print(f"{balanced} balanced witnesses, {unbalanced} unbalanced witnesses, "
          f"{unequal_clocks} balanced unequal-clock witnesses, {cross_core} cross-core controls")


if __name__ == "__main__":
    main()
