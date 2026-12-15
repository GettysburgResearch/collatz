"""Finite exact steering calculation for CRITICAL.

The long word uses its own ordinary unit lift. The separate terminating
lift is checked only on the initially prescribed class of seven trits.
"""
from __future__ import annotations

from check_observations import require, T


def main() -> None:
    # All coordinates have common denominator 2**t.
    bits = []
    power = width = 1
    offset = q = 0
    best = 0
    cuts = []
    grid = set()
    d, base, M = 7, 13, 32

    def append(block: str) -> None:
        nonlocal power, width, offset, q, best
        for bit in map(int, block):
            bits.append(bit)
            offset = offset*2 + bit*power
            q += bit
            power *= 3**bit
            width *= 2
            t = len(bits)
            require((1+t)*power <= width)
            if 22*t-35*q <= best:
                best = 22*t-35*q
                cuts.append(t)
            if bit:
                z = (4096 * offset) >> t
                for i in (z, z+1):
                    if 512 <= i <= 640 and abs(4096*offset-i*width) <= width:
                        grid.add(i)

    z = base
    for _ in range(d):
        e = next(e for e in range(4, 8) if 2**e*z % 9 in (4, 7))
        append("0"*(e-1)+"1")
        z = (2**e*z-1)//3
    for _ in range(M):
        append("0001")
    while 32*offset < 5*width:
        append("011" if 4*(1+len(bits))*power < width else "01")

    require(grid == set(range(512, 641)))
    digits = "".join(map(str, bits))
    require("0000000" not in digits and "111" not in digits)
    require(offset < width)
    # Set an extra trit by demanding a unit endpoint.
    modulus = 3*power
    y = ((offset+power) * pow(width, -1, modulus)) % modulus
    if y % 2 == 0:
        y += modulus
    require((y-base) % 3**d == 0 and y > 8)
    x = y
    for bit in bits:
        prior = x
        x = (2*x-bit)//3**bit
        require(T(x) == prior and x % 2 == bit and x > y)
    require(x % 3 == 1 and width*y == power*x+offset)
    # This separate root terminates from the specified seven-trit class.
    j = next(j for j in range(4, 2*3**d+4, 2)
             if pow(2, j, 3**(d+1)) == 1+3*base)
    u = (2**j-1)//3
    require(u % 3**d == base and u % 2 == 1 and 3*u+1 == 2**j)
    print(f"{len(bits)} bits, {q} ones, {len(cuts)} weak minima, "
          f"{len(grid)} grid points, terminating-class exponent {j}")


if __name__ == "__main__":
    main()
