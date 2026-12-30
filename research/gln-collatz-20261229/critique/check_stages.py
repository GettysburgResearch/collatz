"""Finite witnesses to simultaneous coalescence in Stages.md."""
from fractions import Fraction as F

# For each i, the two witnesses (length, y) are ordered by the
# class of y + 2**(i-1) modulo 8, first 1 then 5.
WITNESSES = {
    2: ((19, 501383), (14, 13443)),
    3: ((26, 23701021), (27, 82098961)),
    4: ((34, 8743164145), (28, 195328877)),
    5: ((44, 16376754764217), (39, 135340846509)),
    6: ((53, 2637100125040649), (47, 96390979012901)),
    7: ((62, 4333758896741850569), (64, 16912851308522340821)),
    8: ((78, 8517037076684154894961), (70, 848440677121957872709)),
    9: ((86, 38545544606036134010926697), (86, 75288663976156036484652213)),
}


def endpoint(i, y, k, mask):
    # Target either y or U_i(y). Lower i bits undo one
    # branch at each previous stage, including the parity fold.
    x = F(y)
    grade = 0
    for r in range(i, -1, -1):
        if mask >> r & 1:
            if r == i:
                x, grade = 3*x + 2**r, grade + 1
            else:
                x, grade = (x-2**r)/3, grade - 1
    assert x.numerator % 2 == 1-(mask & 1)
    for _ in range(k):
        assert x.denominator % 2 == 1
        if x.numerator % 2:
            x, grade = 3*x+1, grade+1
        x /= 2
    return x, grade


def run():
    total = 0
    for i, pair in WITNESSES.items():
        for target, (k, y) in zip((1, 5), pair):
            assert 0 <= y < 2**k
            assert (y + 2**(i-1)) % 8 == target
            values = {endpoint(i, y, k, w) for w in range(2**(i+1))}
            assert len(values) == 1
            total += 2**(i+1)
        print("stage", i, "common length", max(k for k, _ in pair))
    print(total, "rational paths agree within their families")


if __name__ == "__main__":
    run()
