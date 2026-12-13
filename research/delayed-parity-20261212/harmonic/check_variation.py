"""Short-word checks for VARIATION.md and SPECTRUM.md. Python 3.10+."""
from collections import Counter, defaultdict

from check_current import require
from check_trit import trit


def word_data(bits, t):
    q = 0
    carry = 0
    score = [0]
    for i in range(t):
        if (bits >> i) & 1:
            carry = 3 * carry + (1 << i)
            q += 1
        score.append(11 * (i + 1) - 20 * q)
    cut = score.index(max(score))
    require(all(s < score[cut] for s in score[:cut]))
    require(all(s <= score[cut] for s in score[cut:]))
    if cut < t:
        require((bits >> cut) & 1)

    # Count the joining positions for the lower comparison.
    positions = [i for i in range(1, t+1)
                 if score[i] > max(score[:i])
                 and max(score[i:]) <= score[i]+9]
    require(len(positions) <= 10)
    for i in positions:
        require(cut >= i)
    return q, carry, cut, positions


def checks(depth):
    legal, joins, updates = 0, 0, 0
    size = 3 ** depth
    for t in range(depth + 1):
        weights = defaultdict(Counter)
        charge = defaultdict(Counter)
        intercepts = defaultdict(set)
        roots = Counter()
        joins_from_word = Counter()
        for bits in range(1 << t):
            q, carry, cut, positions = word_data(bits, t)
            mod = 3 ** q
            for z in range(trit(bits, t), size+1, mod):
                # Positive representatives of this legal inverse cylinder.
                numer = (z << t) - carry
                require(numer > 0 and numer % mod == 0)
                x = numer // mod
                group = intercepts[z, q]
                require(carry not in group)
                group.add(carry)
                weights[z][q] += mod
                charge[z][q] += mod * (3 * (x % 3 == 2) - 1)
                if cut == 0 and t:
                    roots[z] += mod
                for i in positions:
                    tail = bits >> i
                    p = tail.bit_count()
                    source = z
                    for b in reversed(range(t-i)):
                        source *= 2
                        if (tail >> b) & 1:
                            require(source % 3 == 1)
                            source = (source-1)//3
                    if source % 3 != 2:
                        continue
                    # Insert a mandatory odd bit at this position instead
                    # of retaining the strict prefix. It restores a root.
                    root = (tail << 1) + 1
                    require(word_data(root, t-i+1)[2] == 0)
                    require((z-trit(root, t-i+1)) % 3**(p+1) == 0)
                    joins_from_word[z] += mod
                    joins += 1
                legal += 1
        for (_, q), group in intercepts.items():
            vals = sorted(group)
            require(all(b-a >= 3**q for a, b in zip(vals, vals[1:])))
        if t:
            for z in range(1, size + 1):
                require(joins_from_word[z] <= 10 * sum(weights[z].values()))
                # Length-one strict prefix gives at least this much.
                require(3 * joins_from_word[z] >= roots[z])
                for q in range(t + 1):
                    require(weights[z][q] == prev[z][q]+prev[z][q-1]+signed[z][q-1])
                    updates += 1
        prev, signed = weights, charge
    return legal, joins, updates


if __name__ == '__main__':
    print("Legal words, joins, signed updates:", checks(7))
