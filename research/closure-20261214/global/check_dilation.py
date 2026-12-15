"""Finite dictionary, alternating and two-label checks for DILATION.md."""
from itertools import product


def parity_word(x, n):
    result = []
    for _ in range(n):
        e = x & 1
        result.append(e)
        x = (3*x+1)//2 if e else x//2
    return tuple(result)


def least_period(word):
    for p in range(1, len(word)+1):
        if word[p:]+word[:p] == word:
            return p


def words(n):
    assert len({parity_word(x, n) for x in range(2**n)}) == 2**n
    seen = {}
    for w in product((-1, 1), repeat=n):
        z = tuple(w[j-1]+w[j] for j in range(n))
        if any(z):
            assert z not in seen and least_period(z) == least_period(w)
        else:
            assert least_period(w) == 2
        seen[z] = w


def norm(v):
    return max(map(abs, v))


def compare():
    for a, b in product(product(range(-1, 2), repeat=3), repeat=2):
        for marks in product((a, b), repeat=4):
            coeffs = (1, -4, 5, -2)
            vec = [sum(c*m[j] for c, m in zip(coeffs, marks))
                   for j in range(3)]
            scalar = sum(c*norm(m) for c, m in zip(coeffs, marks))
            assert norm(vec) >= abs(scalar)
    # There really is a three-value obstruction.
    assert norm([1+(-1)-2*0]) < abs(norm([1])+norm([-1])-2*norm([0]))


if __name__ == "__main__":
    for n in range(1, 13):
        words(n)
    compare()
    print("Discrete parity dictionary, adjacent signs and norm checks passed.")

