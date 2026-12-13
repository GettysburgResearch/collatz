"""Finite controls for ENTROPY.  Python 3.11+, standard library.

Recover the signed entropy coefficients for every support on three bits,
without floating point.  Also enumerate a small example of the planted
assignment and random-sign norm identities.  No spectral claim is tested.
"""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import permutations, product
from math import prod


def require(condition):
    if not condition:
        raise ValueError("entropy control failed")


def entropy_powers(words):
    """Return 2^(N H(X_S)) for all S, with N the support size."""
    size = len(words)
    out = {}
    for mask in range(8):
        counts = Counter(x & mask for x in words)
        out[mask] = Fraction(size**size, prod(a**a for a in counts.values()))
    return out


def check_support(words):
    n = len(words)
    h = entropy_powers(words)
    coeffs = {}
    for mask in range(1, 8):
        value = h[7] / h[7 ^ mask]
        for part, ratio in coeffs.items():
            if part & mask == part:
                value /= ratio
        coeffs[mask] = value
    for mask in range(8):
        require(prod(v for j, v in coeffs.items() if j & mask) == h[mask])

    fixed = dict(coeffs)
    extra = defaultdict(int)
    for mask in fixed:
        while fixed[mask] < 1:
            fixed[mask] *= 2**n
            extra[mask] += 1
    for mask in range(8):
        lhs = prod(v for j, v in fixed.items() if j & mask)
        rhs = h[mask] * 2**(n * sum(v for j, v in extra.items() if j & mask))
        require(lhs == rhs)

    # Choose m=n.  The floor of log2 of any positive rational at
    # least one is the bit length of its integer part minus one.
    used = {j: int(v).bit_length() - 1 for j, v in fixed.items()}
    lengths = {i: n * (1 + sum(v for j, v in extra.items() if i & j))
               for i in (1, 2, 4)}
    for i in lengths:
        require(sum(v for j, v in used.items() if i & j) <= lengths[i])
    for order in permutations((1, 2, 4)):
        dealt = 0
        total = 0
        for i in order:
            consume = sum(v for j, v in used.items() if j & i and not j & dealt)
            total += lengths[i] - consume
            dealt |= i
        require(total == sum(lengths.values()) - sum(used.values()))
    return sum(extra.values())


def tiny_box():
    """One two-port tile with a two-port check at each of the two sites."""
    tile = [(0, 0), (0, 1), (1, 0)]
    checks = list(product(range(2), repeat=2))
    local = list(product(tile, checks, checks))
    perms = list(product(range(2), repeat=2))  # XOR by a chosen bit
    planted = Counter()
    for word, left, right in local:
        # Each two-letter permutation is determined by one match.
        match = (word[0] ^ left[0], word[1] ^ right[1])
        planted[match, word, left, right] += 1

    observed = Counter()
    norm_sum = 0
    for a, b in perms:
        hits = [(word, l, r) for word, l, r in local
                if word[0] ^ a == l[0] and word[1] ^ b == r[1]]
        for word, left, right in hits:
            observed[(a, b), word, left, right] += 1
        signed = 0
        for sign in product((-1, 1), repeat=4):
            values = defaultdict(int)
            for _, left, right in hits:
                values[left[1], right[0]] += sign[left[0]] * sign[2 + right[1]]
            signed += sum(t * t for t in values.values())
        require(signed == 16 * len(hits))
        norm_sum += signed
    require(planted == observed and norm_sum == 16 * len(local))
    return len(local), norm_sum


if __name__ == "__main__":
    sizes = Counter(check_support([v for v in range(8) if mask & (1 << v)])
                    for mask in range(1, 256))
    print("Auxiliary bits on 255 supports", dict(sorted(sizes.items())))
    print("Planted words and signed norm sum", tiny_box())
