"""Check sharp positive ancestor budgets across every date of an initial odd ascent."""

from collections import namedtuple
from functools import cache

from check_optimal_ancestor import mersenne_exponent, optimum, require, step, threshold


Choice = namedtuple("Choice", "cost e d base p signed positive")


def signed_path(e, d):
    """Shortest actual signed path from -d to -1 with precisely e even departures."""
    if not 1 <= d <= 2**e:
        return None
    n, evens, reverse = -d, 0, []
    for _ in range(5 * e + 1):
        if n == -1:
            return "".join(reversed(reverse)) if evens == e else None
        even = n % 2 == 0
        evens += even
        if evens > e:
            return None
        reverse.append("E" if even else "O")
        n = step(n)
    return None


@cache
def full_optimum(h):
    best = Choice(2 * h, 0, 1, 1, 1, "", "EO" * h)
    for p in range(1, 2 * 4**h // 3**h + 1, 2):
        base, odds, reverse = p, 0, []
        for length in range(2 * h + 1):
            e = odds - h
            cost = length + int(p % 3 == 2)
            if e >= 0 and cost < best.cost:
                d = 2 * 3**e - base
                signed = signed_path(e, d)
                if signed is not None:
                    best = Choice(cost, e, d, base, p, signed, "".join(reversed(reverse)))
            if cost >= best.cost or length == 2 * h:
                break
            odd = base % 2
            odds += odd
            reverse.append("O" if odd else "E")
            base = step(base)
    return best


def independent_optimum(h):
    # Enumerate signed exits outwards; then branch over all admissible positive words.
    exits = {1}
    best = 2 * h
    for e in range(h + 1):
        for d in exits:
            base = 2 * 3**e - d
            stack = [(base, 0, 0)]
            while stack:
                p, raw, odds = stack.pop()
                if odds == h + e:
                    best = min(best, raw + int(p % 3 == 2))
                elif raw + h + e - odds < best:
                    stack.append((2 * p, raw + 1, odds))
                    if p % 3 == 2:
                        stack.append(((2 * p - 1) // 3, raw + 1, odds + 1))
        next_exits = set()
        for d in exits:
            n = 2 * d
            while n not in next_exits:
                next_exits.add(n)
                if n % 3 != 1:
                    break
                n = (2 * n + 1) // 3
        exits = next_exits
    return best


def inverse(word, value):
    for letter in word:
        if letter == "E":
            value *= 2
        else:
            require(value % 3 == 2, "illegal odd inverse")
            value = (2 * value - 1) // 3
    return value


def forward(value, raw):
    odds = 0
    for _ in range(raw):
        odds += value % 2
        value = step(value)
    return value, odds


def hit_certificate():
    # Termination of odd starts p<2(3/2)^30 is certified by joining a known prefix.
    bound = (2 * 3**30 - 1) // 2**30
    counts = {1: 0}
    peak = 0
    for p in range(1, bound + 1, 2):
        n, path = p, []
        while n not in counts:
            require(len(path) < 2000, "first-hit verification cap")
            path.append(n)
            n = step(n)
        q = counts[n]
        for n in reversed(path):
            q += n % 2
            counts[n] = q
        peak = max(peak, q)
    return bound, peak


def check():
    trials = delayed = mersennes = 0
    for h in range(1, 27):
        best = full_optimum(h)
        require(independent_optimum(h) == best.cost, "inward and outward enumeration disagree")
        j = threshold(h, best.cost)
        ep = int(best.p % 3 == 2)
        require(inverse(best.signed, -1) == -best.d, "signed word")
        require(inverse(best.positive, best.base) == best.p, "positive word")
        unit = -(2**ep * best.p + 1) * pow(2, -best.cost, 3**j) % 3**j
        require(unit % 3 != 0, "excess ternary contact")
        i0 = len(best.signed)
        k = mersenne_exponent(h, j, unit)
        if h >= 2:
            require(k % 6 == 1, "selected exponent")
        for padding in (0, 1, 13):
            i = i0 + padding
            binary = 2 ** max(1, i)
            rhs = (-2 * pow(3, -h, binary) - unit) % binary
            lift = rhs * pow(3, -j, binary) % binary
            u = unit + 3**j * (lift + binary)
            x = 1 + 3**h * u
            root, q = forward(x, i)
            require(q == i and x % 2 == 1, "physical odd ascent")
            word = "O" * padding + best.signed + best.positive + "E" * ep + "O" * j
            z = inverse(word, root)
            require(0 < z < x and z % 2, "no physical improvement")
            require(forward(z, len(word)) == (root, i + h + j), "physical source and clocks")
            require(3 ** (h + j) * z < 2 ** (best.cost + j) * x, "wrong gain bound")
            trials += 1
            if i0:
                delayed += 1
        if i0 <= k < 40000:
            x = 2**k - 1
            root, q = forward(x, i0)
            word = best.signed + best.positive + "E" * ep + "O" * j
            z = inverse(word, root)
            require(0 < z < x and q == i0, "literal Mersenne descent")
            require(forward(z, len(word))[1] == i0 + h + j, "literal Mersenne odd count")
            mersennes += 1
    require(full_optimum(17)[:5] == (33, 3, 8, 46, 111), "load-bearing finite ascent")
    require(threshold(17, optimum(17)[0]) == 13 and threshold(17, 33) == 11, "distinct optima")
    require(hit_certificate() == (383502, 164), "uniform thirty-extra-odd lower bound")
    require(4**43 * 2**30 >= 3**73, "finite long-ascent threshold")
    print(f"26 complete inward/outward optima; {trials} physical paths including {delayed} "
          f"using a nonzero native date; {mersennes} literal Mersenne lifts; "
          "191751 small odd starts certify the all-date bound at h>=207.")


if __name__ == "__main__":
    check()
