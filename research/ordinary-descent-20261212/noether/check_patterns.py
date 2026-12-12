"""Exact finite arithmetic and sample coding checks for PUNCTURE and PATTERNS."""
from collections import Counter
from fractions import Fraction as Fr
from itertools import groupby
from math import floor, log2
from random import Random

from check_runs import changes


def hot(k, n):
    return n <= 4*(k % n) <= 3*n


def check_puncture(j, u):
    """Test both sides of the allowed perturbation at an odd center."""
    length = j//6
    assert u % 2 == 1 and 1 <= u < (1 << (length+1))
    den = 1 << (j+length+1)
    for sign in (-1, 1):
        num = (u << j) + 2*sign
        power = u
        for _ in range(length):
            for i in range(length-1):
                b = length-i
                z = (num << i) % den
                assert hot(z, den) == bool(changes(power) >> b & 1)
                # At exactly one allowed depth, z is close to a half.
                hits = [l for l in range(1, length+1)
                        if abs(2*((z << l) % den)-den) << (j//2) <= 2*den]
                assert hits == [b]
            num *= 3
            power *= 3


def covers(w, steps=10):
    """Build an exact interior cover for a short binary interval."""
    left = Fr(int(w, 2), 1 << len(w))
    right = left + Fr(1, 1 << len(w))
    delta = Fr(1, 1 << 18)
    pieces = [(Fr(0), Fr(1))]
    for s in range(steps):
        for i in range(s+1):
            t = (2**i)*(3**(s-i))
            refined = []
            for a, b in pieces:
                for k in range(floor(t*a), floor(t*b)+1):
                    c, e = (k+left+delta)/t, (k+right-delta)/t
                    if a <= c:
                        refined.append((a, min(b, c)))
                    a = max(a, e)
                    if a > b:
                        break
                if a <= b:
                    refined.append((a, b))
            pieces = refined
        # The closed complement must map strictly outside the middle half.
        def avoids(d):
            for a, b in pieces:
                k = floor(a*d + Fr(1, 2))
                if 4*max(k-d*a, d*b-k) >= 1:
                    return False
            return True
        for d in (2, 8, 48, 240, 384):
            if avoids(d):
                return d, s
    return None


def check_transfer(x, D, steps):
    """Test transfer using all bit runs, including those crossing a sign."""
    assert D % 2 and D % 3 and x % 2
    Y = x*D
    rows, shifts = [Y], [0]
    for _ in range(steps):
        rows.append(3*rows[-1] + (D << shifts[-1]))
        shifts.append((rows[-1] & -rows[-1]).bit_length()-1)
    flips = 0
    v = 0
    for bit, bits in groupby(bin(Y)[2:][::-1]):
        length = len(list(bits))
        v += length
        center = (Y >> v) + int(bit)
        error = Y - (center << v)
        assert center % 2 and 0 < abs(error) <= 1 << (v-length)
        for t in range(steps+1):
            if (3+D)**t >= 1 << length:
                break
            assert rows[t] == (center << v) + error
            assert 0 < abs(error) < 1 << v
            assert shifts[t] < v and error % (1 << shifts[t]) == 0
            assert (changes(rows[t]) >> (v+2)) == (changes(center) >> 2)
            center *= 3
            new_error = 3*error + (D << shifts[t])
            flips += (new_error * error < 0)
            error = new_error
    return flips


def check_code(words, n):
    """The constant contexts are run-coded, all others pay empirical entropy."""
    length_cost = 0
    literal_cost = 0
    run_cost = 0
    pairs = Counter()
    assert len(words) == len(set(words))
    for x in words:
        bits = bin(x)[2:][::-1]
        length_cost += 1+2*len(bits).bit_length()
        j = min(n, len(bits))
        literal_cost += j
        while j < len(bits):
            context = bits[j-n:j]
            if context == context[0]*n:
                i = j
                while j < len(bits) and bits[j] == context[0]:
                    j += 1
                run_cost += 1+2*(j-i+1).bit_length()
                if j < len(bits):
                    j += 1
            else:
                pairs[context, bits[j]] += 1
                j += 1
    empirical = 0
    for (context, _), count in pairs.items():
        total = pairs[context, "0"] + pairs[context, "1"]
        empirical += count*log2(total/count)
    assert length_cost+literal_cost+run_cost+empirical >= len(words)*log2(len(words))


def main():
    for j in (24, 37, 78, 119):
        for u in range(1, min(99, 1 << (j//6+1)), 2):
            check_puncture(j, u)
    print("Punctured-circle rectangles checked")
    for n in (1, 2, 3):
        cases = range(1 << n) if n < 3 else range(1, (1 << n)-1)
        result = [covers(f"{w:0{n}b}") for w in cases]
        print(f"Word length {n}, interior covers (annihilator, depth)", result)
        assert all(result)
    flips = 0
    for D in (1, 5, 7, 11, 17, 35, 101):
        for L in (24, 59, 101, 171):
            for c in (-1, 1, -3, 3):
                x = (1 << L)+c
                flips += check_transfer(x, D, L//3)
                z = ((1 << L)*D-c) // D
                if z % 2:
                    flips += check_transfer(z, D, L//3)
            # Make the initial negative remainder equal to -1.
            k = pow(2, -L, D) if D > 1 else 1
            if k % 2 == 0:
                k += D
            x = ((k << L)-1)//D
            flips += check_transfer(x, D, L//3)
    assert flips > 0
    print("Multiplier transfer checked, including sign reversals", flips)
    rnd = Random(189)
    words = sorted(set([rnd.getrandbits(rnd.randint(1, 120)) | 1 for _ in range(500)]
                       + [2**r-1 for r in range(1, 300)]))
    for n in (2, 3, 4, 9, 12):
        check_code(words, n)
    print("Prefix coding checked on", len(words), "rows")


if __name__ == "__main__":
    main()
