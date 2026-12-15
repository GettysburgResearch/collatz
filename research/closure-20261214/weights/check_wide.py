"""Exact finite inputs and checks for WIDE.md. Python, no dependencies."""
from fractions import Fraction


def bound(j):
    q = 2 * j // 3
    return min(2 ** j, 10 + 2 ** (j + q) // 3 ** q)


def negative(v):
    return (3 * v - 1) // 2 if v % 2 else v // 2


def verify_grades(first=3, last=60):
    """Partition by the largest number of bits needed on the grade interval."""
    if last < first:
        return 0
    limit = max(map(bound, range(first, last + 1)))
    # The interval [1,limit] is covered by one parity period.
    k = (limit - 1).bit_length()
    low = max(first, k)
    assert k <= low <= last and limit <= 2 ** k
    leaves = 0

    def visit(i, m, u, a, evens, trailing):
        # m is the low i-bit representative, u=S_-^i(m), a=3^(i-evens).
        nonlocal leaves
        if i == k:
            if not 1 <= m <= limit:
                return
            leaves += 1
            # A first hit before k cannot have low or more even departures.
            j = evens
            while u > 1 and j <= last and u <= 1 << (last - j):
                if u % 2:
                    u = (3 * u - 1) // 2
                else:
                    u //= 2
                    j += 1
            if u == 1 and low <= j <= last:
                # Verify directly from m, including the first-hit convention.
                z, parity, e = m, [], 0
                while z > 1:
                    parity.append(str(z % 2))
                    e += z % 2 == 0
                    z = negative(z)
                word = "".join(parity[:j])
                assert e == j and ("00" in word or "010" in word), (m, j, word)
            return
        for bit in (0, 1):
            v = m + (bit << i)
            if v > limit:
                continue
            z = u + a * bit
            if z % 2:
                visit(i + 1, v, (3 * z - 1) // 2, 3 * a, evens, trailing + 1)
            elif trailing >= 2:
                visit(i + 1, v, z // 2, a, evens + 1, 0)

    # If limit=2^k, the omitted representative 2^k begins with 00.
    assert k >= 2
    visit(0, 0, 0, 1, 0, 2)
    print("grades", low, "through", last, "bits", k, "tested leaves", leaves)
    return leaves + verify_grades(first, low - 1)


def inequalities():
    a, b, lam = Fraction(14655, 10000), Fraction(147, 100), Fraction(145, 100)
    assert a ** 3 < a ** 2 + 1 and b ** 3 > b ** 2 + 1
    assert 2 ** 157 < 3 ** 100 and 3 ** 5 < 2 ** 8
    assert b ** 31 < Fraction(128, 100) ** 50
    assert 20 ** 20 < 2 ** 6 * 19 ** 19  # H_2(1/20) < 3/10
    assert 2 ** 3 * b ** 90 < lam ** 100
    assert b ** 82 < lam ** 100
    assert 2 ** 53 < lam ** 100
    sparse = [1, 2, 3]
    for n in range(3, 201):
        sparse.append(sparse[-1] + sparse[-3])
    partial = sum(sparse[bound(j).bit_length()] / lam ** j for j in range(61, 201))
    tail = b ** 5 * Fraction(128, 145) ** 201 / (1 - Fraction(128, 145))
    assert a ** 2 * lam * (partial + tail) < a - lam
    assert a ** 2 * lam * (partial + tail) < Fraction(14, 1000)
    print("all rational inequalities certified")


if __name__ == "__main__":
    inequalities()
    print("total tested leaves", verify_grades())

