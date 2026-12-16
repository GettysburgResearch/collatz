"""Finite checks for LADDER, CARRY, POLICY and EVERY_ROW. No asymptotic test."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import comb

from check_mixed import require
from check_tower import decompose


def trit_step(weight, period):
    """First moment of the top trit characteristic function, squared."""
    rows = defaultdict(Counter)
    for z, w in weight.items():
        rows[z % period][(z//period) % 3] += w
    total = sum(weight.values())
    out = Fraction()
    for row in rows.values():
        mass = sum(row.values())
        out += Fraction(3*sum(w*w for w in row.values())-mass*mass, 2*mass*total)
    return out


def enumerate_gaps(r, probabilities, modulus):
    rows = defaultdict(Counter)
    for word in product(probabilities, repeat=r):
        w, t, k, z = 1, 0, 1, 0
        for a in word:
            w *= probabilities[a]
            k *= 3
            t += a
            z += k//3*pow(2, -t, modulus)
        rows[t][z % modulus] += w
    return rows


def carries():
    depth = 6
    modulus = 3**depth
    for probabilities in [{1: 4, 2: 2, 3: 1}, {1: 1, 2: 1, 4: 1, 5: 3}]:
        J, K = {}, {}
        for n in range(1, depth+1):
            rows = enumerate_gaps(n, probabilities, modulus)
            full = sum(rows.values(), Counter())
            J[n] = trit_step(full, 3**(n-1))
            for s in range(1, depth-n+1):
                K[n, s] = sum(trit_step(row, 3**(n+s-1))*sum(row.values())
                              for row in rows.values())/sum(full.values())
        for (r, s), val in K.items():
            require(J[r+s] <= val*J[s], 'prefix')
            for t in range(1, r):
                require(val <= K[r-t, t+s]*K[t, s], 'subdivision')
    print('exact carry inequalities through trit', depth)


def position(word, depth=None):
    n = sum(word)
    t = len(word)
    q = z = 0
    for i, bit in enumerate(word):
        if bit:
            q += 1
            z += 3**(n-q) << i
    depth = n if depth is None else depth
    return z*pow(2, -t, 3**depth) % 3**depth


def records(word):
    length, q, out = 0, 0, []
    for i, bit in enumerate(word):
        length += 1
        q += bit
        if 1 << length > 3**q:
            if q:
                out.append((i+1, q))
            elif out:
                out[-1] = (i+1, out[-1][1])
            length = q = 0
    if length:
        return None
    return out


def ladder():
    data = Counter()
    cap = 14
    for t in range(1, cap+1):
        for word in product((0, 1), repeat=t):
            n = sum(word)
            ok = all(1 << k > 3**sum(word[-k:]) for k in range(1, t+1))
            letters = records(word)
            require(ok == (letters is not None), 'strict record')
            if not ok or not n:
                continue
            start = word.index(1)
            for end, q in letters:
                block = word[start:end]
                require(block[0] and sum(block) == q, 'core start')
                require(records(block) == [(len(block), q)], 'letter')
                y = position(word[end:], n)
                expected = y + 3**(n-sum(word[:end]))*pow(2, end-t, 3**n)*position(word[:end])
                require(position(word) == expected % 3**n, 'split')
                start = end
            require(start == t, 'completion')
            data[t, n] += 1
    for t in range(1, cap+1):
        for n in range(1, t//2+1):
            require(data[t, n]*t >= comb(t, n), 'rotation')
    print('record decomposition and split through', cap, 'bits')


def legal(x, a):
    q, rem = divmod((x << a)-1, 3)
    return not rem and q % 3


def bridge(w, total):
    first = next(a for a in range(1, 7)
                 if legal(w, a) == pow(2, total-2-a, 3))
    d = total-2
    b = d-first
    y = [((w << d)-(1 << (b-6*j))-3)//9 for j in range(6)]
    require({v % 3 for v in y[:3]} == {0, 1, 2}, 'first three lifts')
    j = next(i for i, v in enumerate(y) if v % 3 == 1)
    require((y[j+3]-y[j]) % 9 in (3, 6), 'one extra trit')
    k = j if legal(y[j], 2) else j+3
    for a in (first+6*k, b-6*k, 2):
        require(a > 0 and legal(w, a), 'connector')
        w = ((w << a)-1)//3
    require(w % 8 == 1 and decompose(w) == (w, 0, w), 'primitive')


def block_policy():
    for b in range(1, 5):
        # Sum over all 2*3^b residue classes only when testing the domain equality.
        modulus = 3**(b+1)
        unit = [x for x in range(modulus) if x % 3]
        legal_at = Counter()
        for word in product(range(1, 7), repeat=b):
            targets = []
            for x in unit:
                y = x
                for a in word:
                    if not legal(y, a):
                        break
                    y = ((y << a)-1)//3
                else:
                    targets.append(y % 3)
                    legal_at[x] += 1
            require(sorted(targets) == [1, 2], 'block domain')
        require(all(legal_at[x] == 2**b for x in unit), 'uniform row count')
    for w in range(1, 3**4+1):
        if w % 3:
            for t in range(39, 39+54):
                bridge(w, t)
    print('Haar block domains through 4 gaps and three-gap connectors')


if __name__ == '__main__':
    carries()
    ladder()
    block_policy()
