"""Exact tests of the two resolutions and extended cutoffs in Overlaps, including all-even prefixes."""
from random import Random
from alternation import word


def mark(x, j, m, bits):
    q = sum(word(x, j)[1])
    residue = (3**q * x) % (1 << (m+j))
    return (residue << bits) < (1 << j)


def check(x, j, r):
    u, prefix = word(x, j)
    num = u * (1 << j) - x*3**sum(prefix)
    y = (num + (1 << j)-1) >> j
    d = (y << j) - num
    _, bits = word(y, 3*r)
    predicted = word(u, 3*r)[1] == bits
    assert predicted == mark(x, j, 3*r, 0)
    first = mark(x, j, 2*r, 0)
    for scale in (0, (r+7)//8):
        overlap = first and mark(x, j+r, 2*r, scale)
        cutoff = (d * 3**sum(bits[:r]) << scale) < (1 << (j+r))
        assert overlap == (predicted and cutoff)
    # Full allowed width and a non-dyadic cutoff, using cross-products.
    residue = (x*3**sum(word(x, j+r)[1])) % (1 << (j+3*r))
    for num, den in ((1 << r, 1), (1, 3), (3**(r//2), 1 << r)):
        overlap = first and residue * den < num << (j+r)
        cutoff = d * 3**sum(bits[:r]) * den < num << (j+r)
        assert overlap == (predicted and cutoff)
    return int(predicted)


def main():
    rng = Random(2912)
    tested = 0
    for r in range(1, 5):
        for j in range(6):
            count = 0
            for x in range(1, (1 << (j+3*r))+1):
                count += check(x, j, r)
                tested += 1
            assert count == 1 << j
    print("all inputs on small periods", tested)
    # Manufacture a length-3r match from an arbitrary first word, then
    # break the last bit. This gives nonvacuous checks at large lengths.
    for r in (7, 8, 9, 15, 16, 17, 48, 127, 256):
        for j in (0, 1, 5, 10, 64, 256):
            for _ in range(10):
                x = rng.randrange(1, (1 << j)+1)
                u, prefix = word(x, j)
                a = 3**sum(prefix)
                y = u - ((a*x) >> j)
                z = x + (((y-u)*pow(a, -1, 1 << (3*r)) % (1 << (3*r))) << j)
                assert check(z, j, r) == 1
                assert check(z + (1 << (j+3*r-1)), j, r) == 0
    print("540 matched words and 540 single-bit perturbations")


if __name__ == "__main__":
    main()
