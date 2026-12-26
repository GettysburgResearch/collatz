"""Finite checks for the arithmetic in Endpoint.md. Python 3, assertions on."""

from itertools import product


def step(x):
    return (3*x + 1)//2 if x % 2 else x//2


def verify(x, r, j, m):
    p = 1 << m
    cumulative = 1
    y = x
    lifts = []
    last_words = []
    for i in range(1, r+j+1):
        start = y
        grade = 0
        word = 0
        for bit in range(m):
            word |= (y % 2) << bit
            grade += y % 2
            y = step(y)
        q = 3**grade
        cumulative *= q
        if i <= r:
            offset = p*y - q*start
            modulus = p**(r-i+1)
            u = (-offset * pow(cumulative, -1, modulus)) % modulus
            lifts.append(p**(i-1) * u)
            if i == r:
                assert (u * (cumulative//q) - start) % p == 0
                last_words.append((u, grade, word))
    v, residue = divmod(x-sum(lifts), p**r)
    assert residue == 0
    denominator = p**(r+j)
    factors = [cumulative*z//denominator for z in lifts]
    error = y-sum(factors)
    delta = error - cumulative*v//p**j
    offset = denominator*y-cumulative*x
    assert offset >= 0
    assert offset//denominator <= delta <= r+1+offset//denominator
    assert factors[-1] == cumulative*last_words[0][0]//p**(j+1)
    for t in range(1, r//2+1):
        a = sum(factors[:t])
        d = sum(factors[t:r-t])
        b = sum(factors[r-t:])
        assert (a+d+error+b) % p == y % p
    return v


def main():
    count = 0
    signs = set()
    for r, j, m in product(range(2, 7), (1, 2, 6), (1, 2, 4, 9)):
        for x in range(1, 1_025):
            v = verify(x, r, j, m)
            signs.add((v > 0)-(v < 0))
            count += 1
    assert signs == {-1, 0, 1}
    print(count, "ordinary launches with parameter choices, all lift signs")


if __name__ == "__main__":
    main()
