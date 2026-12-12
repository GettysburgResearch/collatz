"""Exact controls for ARBITRARY.

Verify the backward capacity formula with integer units, then enumerate the
partial labels in (9) on unrestricted small words and compare across cuts.
"""
from itertools import product


def require(ok):
    if not ok:
        raise ValueError("window control failed")


def check_rates(widths, price, supply):
    total = sum(widths)
    boundaries = [sum(widths[:j]) for j in range(len(widths) + 1)]
    checks = 0
    for selected in product((0, 1), repeat=len(widths)):
        amounts = [5 * d * bit for d, bit in zip(widths, selected)]
        rates = [sum(amounts[:j]) + supply * total - price * t
                 for j, t in enumerate(boundaries)]
        v = 0
        for j in reversed(range(len(amounts))):
            cap = supply * total - price * boundaries[j]
            require(v <= cap)
            v = min(cap, v + amounts[j])
        require(v == min([sum(amounts)] + rates))
        if price == supply:
            partner = [5 * d - z for d, z in zip(widths, amounts)]
            other = [sum(partner[:j]) + price * (total - t)
                     for j, t in enumerate(boundaries)]
            best = min((5 - price) * tj + price * (total - tk)
                       + min(sum(amounts[j:k]), sum(partner[j:k]))
                       for j, tj in enumerate(boundaries)
                       for k, tk in enumerate(boundaries) if j <= k)
            require(min(rates) + min(other) - price * total == best)
        checks += 1
    return checks


def check_labels(widths):
    n = sum(widths)
    k = n // 2
    boundaries = [sum(widths[:j]) for j in range(len(widths) + 1)]
    modulus = 3 ** k
    entries = 0
    cuts = 0
    for bits in product((0, 1), repeat=n):
        if sum(bits) != k:
            continue
        terms = []
        for begin, end in zip(boundaries, boundaries[1:]):
            C = 0
            for i, bit in enumerate(bits[begin:end]):
                C = C * 3**bit + (bit << i)
            terms.append((C << begin) * 3**sum(bits[end:]))
        y = sum(terms) * pow(1 << n, -1, modulus) % modulus or modulus
        x, rem = divmod((y << n) - sum(terms), modulus)
        require(rem == 0 and x > 0)
        v = x
        for bit in bits:
            require(v % 2 == bit)
            v = (3**bit * v + bit) // 2
        require(v == y)
        entries += 1
        for selected in product((0, 1), repeat=len(widths)):
            chosen = sum(t for t, flag in zip(terms, selected) if flag)
            other = sum(t for t, flag in zip(terms, selected) if not flag)
            require(chosen % modulus == ((y << n) - other) % modulus)
            for j, boundary in enumerate(boundaries):
                d = 3**sum(bits[boundary:])
                part = sum(t for t, flag in zip(terms[:j], selected) if flag)
                require(part % d == 0)
            cuts += 1
    return entries, cuts


if __name__ == "__main__":
    print("Capacity checks", sum(check_rates(w, p, s)
                                  for w in product((1, 2, 3), repeat=4)
                                  for p, s in [(1, 1), (2, 2), (1, 3), (2, 5)]))
    print("Central words and partial-label checks", check_labels((1, 3, 2, 4, 2)))
