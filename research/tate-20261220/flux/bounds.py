"""Integer-only exponents in SEARCH.md. Does not enumerate the cycles."""
import argparse


def exponents(m, k=None):
    if not isinstance(m, int) or m < 1:
        raise ValueError("m must be a positive integer")
    if k is None:
        k = max(2, ((m+2).bit_length()-1)//100)
    if not isinstance(k, int) or k < 2:
        raise ValueError("k must be an integer of at least two")
    length = (100*k)**8
    a = (k+2)*(length-1).bit_length()
    exceptions = (k**24) << (104+44*k)
    u = 2*((2*m+k-1)//k + exceptions + a + 11)
    return k, u+1, 12+15*(u+1)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("m", type=int, help="Maximum number of local minima")
    args = parser.parse_args()
    k, period, start = exponents(args.m)
    print(f"Using k = {k}")
    print(f"Period <= 2^{period}")
    print(f"Minimum <= 2^{start}")
