"""Check the valuation-two local branch and its affine bounds."""
from fractions import Fraction as F


def require(condition, message):
    if not condition:
        raise ValueError(message)


def step(n):
    return n//2 if n%2 == 0 else (3*n+1)//2


def affine_lt(a,b,c,d):
    require(a <= c and 5*a+b < 5*c+d, "affine comparison")


def main():
    for u in range(5, 10000, 2):
        if u%3 == 0:
            continue
        require(step(step(4*u-1)) == 9*u-1, "two native odd steps")
        mult = 4*u-1 if u%3 == 1 else 8*u-1
        require(mult%3 == 0 and mult <= 8*u-1, "least-multiple upper bound")
    for k in range(3,10000, 4):
        require(step(step(k-1)) == step(step(3*k-1)), "earlier crest merger")
    gain = F(3,2)**4
    affine_lt(9*gain/8, (gain-3)/8, F(42,5), 0)
    gain = F(3,2)**5
    affine_lt(27*gain/64, (3*gain-17)/64, F(21,5), -F(1,2))
    gain = F(3,2)**9
    affine_lt(9*gain, gain, 432, 27)
    print("Ninth-multiple launch alternative and three physical cutoffs verified.")


if __name__ == "__main__":
    main()
