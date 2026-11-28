"""Check finite first-forward-upcrossing source and target normalizations."""

from fractions import Fraction
from itertools import product


def require(condition):
    if not condition:
        raise ValueError("inconsistent gain-exit calculation")


def first_exit(source, height, horizon):
    value = source
    odds = 0
    for time in range(1, horizon + 1):
        odd = value % 2
        odds += odd
        value = (3 ** odd * value + odd) // 2
        gain = Fraction(3 ** odds, 2 ** time)
        if gain >= height:
            return value, gain
    return None


def word_leaves(height, horizon):
    leaves = []
    for time in range(1, horizon + 1):
        for word in product((0, 1), repeat=time):
            odds = 0
            intercept = 0
            for index, odd in enumerate(word):
                intercept = 3 ** odd * intercept + odd * 2 ** index
                odds += odd
                gain = Fraction(3 ** odds, 2 ** (index + 1))
                if gain >= height:
                    if index + 1 == time:
                        period = 3 ** odds
                        residue = intercept * pow(2 ** time, -1, period) % period
                        leaves.append((time, odds, gain, period, residue))
                    break
    return leaves


def check(height, horizon):
    leaves = word_leaves(height, horizon)
    common_period = max(period for _, _, _, period, _ in leaves)
    counts = [0] * common_period
    gains = [Fraction(0)] * common_period
    for _, _, gain, period, residue in leaves:
        for index in range(residue, common_period, period):
            counts[index] += 1
            gains[index] += gain
    tilted_count = sum(Fraction(3 ** q, 4 ** t) / g ** 2 for t, q, g, _, _ in leaves)
    tilted_gain = sum(Fraction(3 ** q, 4 ** t) / g for t, q, g, _, _ in leaves)
    fair_hit = sum(Fraction(1, 2 ** t) for t, _, _, _, _ in leaves)
    require(Fraction(sum(counts), common_period) == tilted_count)
    require(sum(gains) / common_period == tilted_gain == fair_hit)
    cutoff = 500
    direct_counts = [0] * (cutoff + 1)
    direct_gains = [Fraction(0)] * (cutoff + 1)
    for source in range(1, cutoff // height + 1):
        hit = first_exit(source, height, horizon)
        if hit is not None and hit[0] <= cutoff:
            endpoint, gain = hit
            direct_counts[endpoint] += 1
            direct_gains[endpoint] += gain
    for endpoint in range(1, cutoff + 1):
        require(direct_counts[endpoint] == counts[endpoint % common_period])
        require(direct_gains[endpoint] == gains[endpoint % common_period])
    return len(leaves), cutoff


if __name__ == "__main__":
    total_words = 0
    total_targets = 0
    for barrier in (2, 3, 4, 6):
        words, targets = check(barrier, 9)
        total_words += words
        total_targets += targets
    print(f"{total_words} first-upcross words, {total_targets} target multiplicity and gain pairs")
