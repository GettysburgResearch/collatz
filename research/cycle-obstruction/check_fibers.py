"""Finite, exact arithmetic checks for Pressure, ZeroDrift, Restart,
Positive and Drift. No asymptotic assertion is certified by these tests.

Only the finite identities and inequalities are exercised. The small
length tests of Drift (10) concern its congruence, with unrestricted
terminal parameters. The height test in rational_tables applies the
separate recovery bound of Drift §3 and its strict cross-product test.
The probe tests fix long runs at selected affine slopes and exhaust
the remaining free middle letters. The counting test chooses sample
good sets by exact interval losses. Its suffix bound is the actual
number of occupied suffixes in the largest such family.

From the repository root run
    python -B research/cycle-obstruction/check_fibers.py
"""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import comb

counts = Counter()


def val(x):
    """Binary valuation with the zero case above all finite test scales."""
    if not x:
        return 10**6
    if isinstance(x, F):
        return val(x.numerator) - val(x.denominator)
    return (x & -x).bit_length() - 1


def residue(x, bits):
    return (x.numerator * pow(x.denominator, -1, 1 << bits)) % (1 << bits)


def evolve(a, x, n):
    """A chronological word is stored with its earliest bit least significant."""
    w = 0
    for j in range(n):
        e = x % 2
        w |= e << j
        x = ((a if e else 1) * x + e) // 2
    return w, x


def numerator(a, w):
    total = 0
    h = 0
    while w:
        top = w.bit_length() - 1
        total += (1 << top) * a**h
        h += 1
        w ^= 1 << top
    return total


class Level:
    def __init__(self, a, n):
        self.n = n
        self.maps = defaultdict(list)
        self.key, self.B, self.r = {}, {}, {}
        self.word = {}
        for x in range(1 << n):
            w, z = evolve(a, x, n)
            assert w not in self.r
            h = w.bit_count()
            b = numerator(a, w)
            assert (1 << n)*z == a**h*x + b
            assert 0 <= z < a**h
            assert evolve(a, x + (7 << n), n) == (w, 7*a**h + z)
            assert (-b*pow(a, -h, 1 << n)) % (1 << n) == x
            self.word[x], self.r[w], self.B[w] = w, x, b
            self.key[w] = h, z
            self.maps[h, z].append(w)
            counts['words'] += 1

    def size(self, w):
        return len(self.maps[self.key[w]])


def gap_measures(a, u, v, depth):
    """Law of (1+aZ')/2^g mod a^h for geometric gaps with bias u/v.
    Sum the infinite gap law by exact periodicity, independently of words.
    """
    laws = [({0: 1}, 1)]
    for h in range(1, depth+1):
        modulus = a**h
        period = 1
        while pow(2, period, modulus) != 1:
            period += 1
        prev, den = laws[-1]
        dist = Counter()
        for g in range(1, period+1):
            weight = u * (v-u)**(g-1) * v**(period-g)
            inv = pow(2, -g, modulus)
            for z, mass in prev.items():
                dist[(1+a*z)*inv % modulus] += mass*weight
        den *= v**period - (v-u)**period
        assert sum(dist.values()) == den
        laws.append((dist, den))
    return laws


def pressure(a, levels):
    """Finite ingredients of Pressure §§2–3, including composite a."""
    # At q=2 the root and the common tangent equalities are rational.
    u = F(2, a+1)
    v = a*u*u
    assert 0 < u < v < 1
    assert (1-u)**2 + a*u*u == 1 and 1-v == (1-u)**2
    assert v/(1-v) == a*(u/(1-u))**2
    laws = {(c, d): gap_measures(a, c, d, 4 if a == 3 else 2)
            for c, d in ((1, 3), (2, 3), (3, 5))}
    for k, level in enumerate(levels):
        for h in range(k+1):
            sizes = {z: len(ws) for (j, z), ws in level.maps.items() if j == h}
            N = comb(k, h)
            S = [sum(m**q for m in sizes.values()) for q in range(6)]
            assert S[1] == N and S[0] <= min(N, a**h)
            for q in range(1, 5):
                assert S[q]*a**((q-1)*h) >= N**q
                assert max(sizes.values())**q <= S[q] <= S[0]*max(sizes.values())**q
                assert S[q]**2 <= S[q-1]*S[q+1]
                for t in set(sizes.values()):
                    assert t**q * sum(m >= t for m in sizes.values()) <= S[q]
                counts['pressure_moments'] += 1
            for (c, d), law in laws.items():
                if h >= len(law):
                    continue
                dist, denominator = law[h]
                atom = c**h * (d-c)**(k-h) * denominator
                for z, m in sizes.items():
                    assert dist[z]*d**k >= m*atom
                for q in (2, 3, 4):
                    assert sum(mass**q for mass in dist.values())*d**(k*q) >= S[q]*atom**q
                counts['geometric_cylinder_tables'] += 1

        # Append a single representative from each occupied suffix map.
        # At fixed grades every prefix fiber is carried injectively.
        for i in range(k+1):
            left, right = levels[i], levels[k-i]
            used = set()
            for (h, z), prefixes in left.maps.items():
                for (q, y), suffixes in right.maps.items():
                    s = suffixes[0]
                    key = level.key[prefixes[0] | (s << i)]
                    assert key[0] == h+q
                    tag = h, q, key[1]
                    assert tag not in used
                    used.add(tag)
                    for w in prefixes:
                        both = w | (s << i)
                        assert level.key[both] == key
                        assert level.B[both] == a**q*left.B[w] + (right.B[s] << i)
                    assert len(level.maps[key]) >= len(prefixes)
                    counts['sewn_map_pairs'] += 1


def groups(levels):
    """ZeroDrift (8), Restart (5), Positive §4 before inequalities."""
    for n, level in enumerate(levels):
        for i in range(n+1):
            left = levels[i]
            for (h, z), words in level.maps.items():
                parts = defaultdict(list)
                for w in words:
                    parts[w >> i].append(w & ((1 << i)-1))
                same = 0
                for suffix, prefixes in parts.items():
                    assert sorted(prefixes) == sorted(left.maps[left.key[prefixes[0]]])
                    same += len(prefixes)**2
                # Uniform sibling comparison, conditional on this one map.
                diffs = sum(x >> i != y >> i for x, y in product(words, repeat=2))
                assert diffs == len(words)**2 - same
                assert diffs == sum(len(words)-left.size(w & ((1 << i)-1)) for w in words)
                counts['suffix_partitions'] += 1


def max_loss(a, w, n):
    """Exact 2^R, where R is the worst log loss over all intervals."""
    high = F(1)
    for start in range(n):
        y = F(1)
        for i in range(start, n):
            y *= F(2, a if (w >> i) & 1 else 1)
            high = max(high, y)
    return high


def rational_tables(n):
    """Height and strict cross-product caps for Drift §3 recovery."""
    tables = [{}]
    for j in range(1, n+1):
        limit = 0
        while (limit+1)**3 <= 1 << j and 2*(limit+1)**2 < 1 << j:
            limit += 1
        vals = {}
        for v in range(1, limit+1, 2):
            for u in range(-limit, limit+1):
                x = F(u, v)
                r = residue(x, j)
                assert r not in vals or vals[r] == x
                vals[r] = x
        tables.append(vals)
    return tables


def compare(a, levels, w, y, e, offset, tables, loss=None):
    """Drift (10)–(13). Exercise both exact and truncated terminal fits."""
    full = levels[-1]
    n = full.n
    V = offset.denominator
    s0 = val(V)
    end = n-s0
    h, _ = full.key[w]
    k, _ = full.key[y]
    left, right = max(e, 0), max(-e, 0)
    assert ((offset.numerator << n)*a**right -
            V*(a**right*full.B[y] - a**left*full.B[w])) % a**min(h+left, k+right) == 0
    fresh = e == 0 and offset == 0 and h == k and (w ^ y) >> (n-1)
    for i in range(n+1):
        t = n-i
        level = levels[t]
        P, Q = w >> i, y >> i
        q, q2 = P.bit_count(), Q.bit_count()
        g = e + q - q2
        D = ((1 << t)*offset + F(a)**e * level.B[P] - level.B[Q]) / a**q2
        assert (V*a**max(0, -g)*D).denominator == 1
        if i:
            expected = (a**b2 * last + b2 - F(a)**g * b) / 2
            assert g == old_g + b2 - b and expected == D
        if i <= end:
            assert D.denominator % 2
            actual = level.r[Q] - F(a)**g*level.r[P]
            assert residue(D-actual, end-i) == 0
        if fresh and i < n and g == 0:
            assert D != 0 and val(D) == val(P ^ Q)
            counts['aligned_fresh_cuts'] += 1
        if loss is not None:
            assert abs(D)*a**max(0, -g) <= 2*n*loss*a**abs(g)
        if i < end:
            # For each short restart block, its mismatch subset and the
            # driver block give the rival block. Decode through n-s0.
            for length in range(1, end-i+1):
                block = levels[length]
                mask = (1 << length)-1
                p = P & mask
                rival = p ^ ((P ^ Q) & mask)
                r = residue(block.r[rival] - F(a)**g*block.r[p], length)
                cap = max(abs(D.numerator), D.denominator)
                if cap**3 <= 1 << length and 2*cap**2 < 1 << length:
                    restored = tables[length][r]
                    assert restored == D
                    counts['rational_restarts'] += 1
                elif 2*abs(D.numerator) < (1 << length):
                    # Positive §2 and Restart §2 when the clearing
                    # denominator is known, including signed translates.
                    den = a**max(0, -g)
                    if offset or e:
                        continue
                    x = r*den % (1 << length)
                    if x >= 1 << (length-1):
                        x -= 1 << length
                    if 2*abs(D)*den >= 1 << length:
                        continue
                    restored = F(x, den)
                    assert restored == D
                    counts['integer_restarts'] += 1
                else:
                    continue
                tail = levels[end-i]
                driver = tail.r[P % (1 << (end-i))]
                pred = residue(F(a)**g*driver + restored, end-i)
                assert tail.word[pred] == Q % (1 << (end-i))
                if length < end-i and D and g:
                    counts['unequal_grade_predictions'] += 1
                if length < end-i and D.denominator > 1:
                    counts['fractional_predictions'] += 1
        b, b2 = P & 1, Q & 1
        last, old_g = D, g
        counts['affine_cuts'] += 1


def translations(a, levels):
    n = len(levels)-1
    full = levels[n]
    tables = rational_tables(n)
    losses = {w: max_loss(a, w, n) for w in full.r}
    for words in full.maps.values():
        for w, y in product(words, repeat=2):
            if w != y:
                compare(a, levels, w, y, 0, F(0), tables, max(losses[w], losses[y]))
    # Exact terminal shifts and dyadically truncated shifts satisfying
    # the designated congruence, including nonzero terminal exponents.
    for w in range(0, 1 << n, 7):
        y = (29*w + 17) % (1 << n)
        h, z = full.key[w]
        k, z2 = full.key[y]
        for e in (-1, 0, 1):
            b = z2-F(a)**e*z
            for L in (0, 1, 2):
                delta = F(a**min(h+max(e, 0), k+max(-e, 0)), 1 << L) if L else 0
                compare(a, levels, w, y, e, b+delta, tables)
                counts['shifted_comparisons'] += 1


def run_cost(mask, length, gseq):
    """Return b, product(1+ell) before mismatches and V including terminal."""
    b, size, extra, start = 0, 1, 0, 0
    for j in range(length+1):
        if j < length and not (mask >> j) & 1:
            continue
        ell = j-start
        if j < length:
            b += 1
            size *= 1+ell
        extra += max(0, ell-gseq[start])
        start = j+1
    return b, size, extra


def tilts(a, level):
    """Predictability, exact mean-one tilt and signed drift charges."""
    n = level.n
    modulus = 1 << n
    kraft = F(0)
    for mask in range(modulus):
        b, size, _ = run_cost(mask, n, [10**6]*(n+1))
        # e^(-2F) <= 4^(-b) product(1+ell)^(-2).
        kraft += F(1, 4**b * size**2)
    assert kraft < 2  # sum_{l>=0} 1/(1+l)^2 < 2
    for g, D in product((-2, -1, 0, 1, 2, 4), (F(-3), F(0), F(4), F(11, 5))):
        slope = F(a)**g
        u, v = val(slope-1), val(D)
        guaranteed = min(u, v)
        predictable = {}
        # Bias c/3, scaled probability weights times the tilt use
        # integer denominator 6^n at either c.
        integrals = Counter()
        tails = defaultdict(set)
        for w, x in level.r.items():
            y = level.word[residue(slope*x+D, n)]
            mask = w ^ y
            ell = min(val(mask), n)
            assert ell >= min(n, guaranteed)
            if v < u:
                assert ell == min(n, v)
            elif guaranteed < n:
                for j in range(1, ell-guaranteed+1):
                    tails[j].add(w % (1 << j))
            exponents = [g]
            for i in range(n):
                mismatch = (mask >> i) & 1
                key = i, w % (1 << i)
                assert predictable.setdefault(key, mismatch) == mismatch
                exponents.append(exponents[-1]+((y >> i) & 1)-((w >> i) & 1))
            gseq = [val(F(a)**j-1) for j in exponents]
            b, size, extra = run_cost(mask, n, gseq)
            for cut in range(n+1):
                b1, s1, v1 = run_cost(mask, cut, gseq)
                b2, s2, v2 = run_cost(mask >> cut, n-cut, gseq[cut:])
                assert b == b1+b2 and size >= s1*s2 and extra >= v1+v2
            ones = (mask & w).bit_count()
            zeros = b-ones
            excess = ones-zeros
            assert excess == g-exponents[-1]
            for c in (1, 2):
                p = F(c, 3)
                mass = (2*c)**w.bit_count() * (6-2*c)**(n-w.bit_count())
                bet = (2*p)**(-ones) * (2-2*p)**(-zeros)
                rho_sq = 4*p*(1-p)
                assert bet*bet == rho_sq**(-b)*((1-p)/p)**excess
                assert max(bet*bet, (2*p)**(-2*zeros)*(2-2*p)**(-2*ones)) >= rho_sq**(-b)
                integrals[c] += bet*mass
                counts['tilted_paths'] += 1
        if u <= v:
            for j in range(1, n-u+1):
                assert len(tails[j]) == 1
        assert integrals[1] == integrals[2] == 6**n


def probes(a):
    """Drift (6)–(8) on actual long runs.

    Work modulo 2^n so very large signed grade offsets are inexpensive.
    The large offsets are used only for the arbitrary-affine probe lemma.
    """
    L = 26
    W = ((L+2)**3-1).bit_length()
    middle = L-W
    # For g = 2^k with k>=1, v2(a^g-1)=v2(a^2-1)+k-1.
    big = 1 << (L+1-val(a*a-1))
    for g, d in ((0, 0), (big, 0), (-big, 2), (2*big, 0), (big, 3)):
        ell = L+d
        n = ell+W
        M = 1 << n
        slope = pow(a, g, M)
        # Fix X in one class modulo 2^(d+W). This ensures the actual
        # valuation of (a^g-1)*X+D is exactly L+d.
        x0 = 1731
        D = ((1-slope)*x0 + (1 << ell)) % M
        assert min(val(slope-1), val(D)) == L
        label = evolve(a, x0, d+W)[0]
        last = 0x5a73 % (1 << W)
        E_values, seen = set(), {}
        multiplicities = Counter()
        for w in range(1 << middle):
            agreement = label | (w << (d+W))
            tape = agreement | (last << ell)
            X = -numerator(a, tape) * pow(a, -tape.bit_count(), M) % M
            Y = (slope*X+D) % M
            assert X % (1 << (d+W)) == x0 % (1 << (d+W))
            wx, x = evolve(a, X, ell)
            wy, y = evolve(a, Y, ell)
            assert wx == wy == agreement
            J = agreement.bit_count()
            S = numerator(a, agreement)*pow(a, -J, M) % M
            raw = (D + (1-slope)*S) % M
            assert val(raw) == ell
            E = raw >> ell
            E_values.add(E)
            assert (y-slope*x-pow(a, J, 1 << W)*E) % (1 << W) == 0
            assert evolve(a, x, W)[0] == last
            mismatch = last ^ evolve(a, y, W)[0]
            assert mismatch & 1
            assert seen.setdefault(mismatch, J) == J
            multiplicities[mismatch] += 1
            counts['probe_words'] += 1
        assert len(E_values) == 1 and len(seen) == middle+1
        for mask, J in seen.items():
            assert multiplicities[mask] == comb(middle, J-label.bit_count())
        counts['probe_classes'] += 1


def counting_step(a, levels):
    """Positive §4 with explicit good sets and exact cardinality parameters."""
    length = len(levels)-1
    n = length//2
    full, short = levels[-1], levels[n]
    mask = (1 << n)-1
    for threshold in (1, 2, 4, 8):
        good = {w for w in full.r if max_loss(a, w, length) <= threshold}
        max_suffix_count = max(len({w >> n for w in words if w in good})
                               for words in full.maps.values())
        for words in full.maps.values():
            if 2*sum(w in good for w in words) < len(words):
                continue
            cover = sum(4*max_suffix_count*short.size(w & mask) >= len(words)
                        for w in words)
            assert 4*cover >= len(words)
            counts['good_fibers'] += 1
        for p in (F(1, 3), F(2, 3)):
            def weight(level, w):
                return p**w.bit_count()*(1-p)**(level.n-w.bit_count())
            bad = sum(weight(full, w) for w in full.r if w not in good)
            for m in sorted({len(ws) for ws in full.maps.values()}):
                large = sum(weight(full, w) for w in full.r if full.size(w) >= m)
                prev = sum(weight(short, w) for w in short.r
                           if 4*max_suffix_count*short.size(w) >= m)
                assert large <= 4*prev + 2*bad
                counts['probability_bounds'] += 1


def main():
    counts.clear()
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    for a in (3, 5, 9):
        levels = [Level(a, n) for n in range(11)]
        pressure(a, levels)
        groups(levels)
        translations(a, levels[:9])
        tilts(a, levels[7])
        probes(a)
        counting_step(a, levels[:9])
    assert counts['unequal_grade_predictions'] > 0
    assert counts['fractional_predictions'] > 0
    assert counts['aligned_fresh_cuts'] > 0
    assert counts['probe_words'] == 15 * 2**11
    assert counts['words'] == 3 * (2**11 - 1)
    assert counts['integer_restarts'] and counts['rational_restarts']
    print('Finite fiber identities only. No asymptotic verification.')
    print(dict(sorted(counts.items())))


if __name__ == '__main__':
    main()
