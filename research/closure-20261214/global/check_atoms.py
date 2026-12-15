"""Elementary checks for ATOMS, independent of analytic pressure inputs."""

from itertools import product
from fractions import Fraction as F


def negative_grade(m):
    start = m
    t, q = 0, 0
    seen = set()
    while m != 1:
        assert m > 1 and m not in seen
        seen.add(m)
        bit = m % 2
        q += bit
        t += 1
        m = (3**bit * m - bit) // 2
    j = t - q
    assert start <= 2**j
    # Product in the proof is bounded by product_{v=2}^{t}(1+1/v).
    assert 1 <= F(start, 2**j) * F(3, 2)**q <= F(t+1, 2) or t == 0
    return j, q


def inverse_grade(row):
    result = set()
    for x in row:
        m = 2*x
        while True:
            assert m not in result
            result.add(m)
            if m % 3 != 1:
                break
            m = (2*m+1)//3
    return result


def check_word_coefficients(t):
    seen = set()
    for word in product((0, 1), repeat=t):
        q = sum(word)
        d = sum(2**i * 3**sum(word[i+1:])
                for i, bit in enumerate(word) if bit)
        assert (q, d) not in seen
        seen.add((q, d))
        x = F(-4, 11)
        for bit in word:
            x = (3**bit * x + bit) / 2
        assert x == (3**q * F(-4, 11) + d) / 2**t


def main():
    for t in range(11):
        check_word_coefficients(t)
    last = 21
    row = {1}
    for j in range(last+1):
        assert all(negative_grade(m)[0] == j for m in row)
        if j % 5 == 0:
            print(j, len(row), f"{float(len(row)*F(2, 3)**j):.6f}")
        row = inverse_grade(row)
    assert len(row) == 3757
    print("Checked fixed-grade separation through t=10 and P_0 through P_21")


if __name__ == "__main__":
    main()

