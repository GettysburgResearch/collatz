"""Finite trit certificate for RESIDUES, using PR 250 Late, (3)-(4).

Construct a reduced prefix tree of forbidden trits for both candidate
residues. Use exact integer arithmetic for the remaining word-count bound.
"""
from fractions import Fraction


def floor_log(d):
    # Largest a with 3**a <= 2**d.
    a = 0
    while 3**(a+1) <= 1 << d:
        a += 1
    return a


END = 512
F = list(map(floor_log, range(END+1)))


def bad_words(d):
    # Recursive enumeration of (count,numerator) with the prefix constraint.
    g = F[d]+1

    def extend(i, count, num):
        if count < g-F[d-i] and i > 0:
            return
        if i == d:
            yield count, num
        else:
            yield from extend(i+1, count, num)
            yield from extend(i+1, count+1, 3*num + (1 << i))

    yield from extend(0, 0, 0)


def budget(d):
    # Work backward. The value at height q is the number of completions.
    g = F[d]+1
    row = [int(q >= g) for q in range(d+1)]
    for i in range(d-1, 0, -1):
        row = [(row[q]+row[q+1] if q >= g-F[d-i] else 0) for q in range(i+1)]
    return sum(row)


def certificate():
    assert 3**100 * 8**1024 < 9**1024 and 3**100 < 2**1024
    denied = {1: set(), 7: set()}
    for d in range(1, 23):
        g = F[d]+1
        count = 0
        for a, num in bad_words(d):
            count += 1
            # Solve 2**d * v = -num mod 3**(a-g), choosing 0 < v <= modulus.
            den = 3**(a-g)
            v = 1 + ((-num * pow(2, -d, den) - 1) % den)
            z, rem = divmod((v << d)+num, den)
            assert not rem
            residue = (z*pow(2, -d, 3**g)-1) % 3**g
            assert (((residue+1)*den-v)*(1 << d)-num) % 3**a == 0
            for initial, trie in denied.items():
                if (initial-residue) % 3**min(2, g):
                    continue
                assert g >= 2
                if not any((i, residue % 3**i) in trie for i in range(2, g+1)):
                    trie.add((g, residue))
        assert count == budget(d)
    loss = sum(Fraction(budget(d)*(1 if d <= 100 else 2), 3**(F[d]+1))
               for d in range(23, END+1))
    assert 3**5 < 2**8 and 3**8 * 40**8 < (1 << 13) * 39**8
    tail = 80 * Fraction(39, 40)**(END+1)
    assert loss < Fraction(66, 1000) and tail < Fraction(1, 5000)
    print("residue, live mass at 22, lower bound in millionths")
    for initial, trie in denied.items():
        live = Fraction(1, 9) - sum(Fraction(1, 3**g) for g, r in trie)
        valid = live-loss-tail
        assert valid > Fraction(1, 50)
        print(initial, live, int(valid*10**6))


if __name__ == "__main__":
    certificate()
