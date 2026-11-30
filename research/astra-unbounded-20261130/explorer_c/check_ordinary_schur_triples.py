"""Exact two-odd integer Schur triples and finite additive-displacement resets."""

from itertools import combinations
from functools import lru_cache


def require(test, message):
    if not test:
        raise AssertionError(message)


def carry(dates):
    value = 0
    for d in dates:
        value = 3 * value + 2 ** d
    return value


@lru_cache(maxsize=None)
def logarithms(level):
    modulus = 3 ** level
    period = 2 * modulus // 3
    table = {}
    residue = 1
    for j in range(period):
        table[residue] = j
        residue = 2 * residue % modulus
    require(len(table) == period and residue == 1, "full ternary unit group")
    return table


def two_odd(n, m, ru, rv, level, date, require_odd=False):
    modulus = 3 ** (level + 2)
    q = pow(2, date, modulus)
    A, B = (q * n - 9 * ru) % modulus, (q * m - 9 * rv) % modulus
    swap = (7 * (n if require_odd else A) - (m if require_odd else B)) % 9 == 0
    if swap:
        A, B = B, A
    b = logarithms(level + 2)[(B * pow(7, -1, modulus)) % modulus]
    a = logarithms(level + 1)[((A - pow(2, b, modulus)) // 3) % (modulus // 3)]
    if require_odd and a:
        return None
    if b <= a:
        b += 2 * modulus // 3
    require(a < b and b + 3 < date, "ordered ordinary dates")
    words = [(a, b), (b, b + 2), (a, b + 3)]
    if swap:
        words[0], words[1] = words[1], words[0]
    starts = []
    for word, target in zip(words, (n, m, n + m)):
        z, remainder = divmod(2 ** date * target - carry(word), 9)
        require(remainder == 0 and z > 0, "positive integer start")
        starts.append(z)
        actual_odds = []
        for i in range(date):
            require(z > target, "strict first entry")
            if z % 2:
                actual_odds.append(i)
                z = (3 * z + 1) // 2
            else:
                z //= 2
        require(z == target and tuple(actual_odds) == word, "exact native itinerary")
    u, v, w = starts
    require(u + v == w, "ordinary sum")
    require((u - ru) % (3 ** level) == 0 and (v - rv) % (3 ** level) == 0,
            "independent ternary marks")
    if require_odd:
        require(u % 2 != v % 2, "no common even dilation")
    return starts


def main():
    count = 0
    number_odd = 0
    for level in (1, 2):
        period = 2 * 3 ** (level + 1)
        for n, m in [(1, 1), (2, 5), (8, 11), (7, 4), (13, 10)]:
            for ru in range(3 ** level):
                for rv in range(3 ** level):
                    for s in (2 * period + 12, 2 * period + 13):
                        two_odd(n, m, ru, rv, level, s)
                        count += 1
                    for s in range(2 * period + 12, 3 * period + 13):
                        if two_odd(n, m, ru, rv, level, s, require_odd=True) is not None:
                            number_odd += 1
                            break
                    else:
                        raise AssertionError("missing odd-summand raw period")
    print("fully evaluated ordinary strict Schur triples:", count)
    print("additional triples with no common even dilation:", number_odd)
    carries = {carry(word): word for word in combinations(range(11), 4)}
    pair = {a + b: (a, b) for a in carries for b in carries}
    require(len(carries) == 330 and max(carries) == 8320, "four-odd carry bounds")
    for d in range(-9, 10):
        c = next(z for z in sorted(carries) if z + 81 * d in pair)
        a, b = pair[c + 81 * d]
        require(carry(carries[a]) + carry(carries[b]) - carry(carries[c]) == 81 * d,
                "zero additive displacement")
    print("exact eleven-tick additive displacement resets:", 19)


if __name__ == "__main__":
    main()
