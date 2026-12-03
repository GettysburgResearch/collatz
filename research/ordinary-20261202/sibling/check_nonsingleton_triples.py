"""Directly replay each selected competing positive source."""
from fractions import Fraction as F


def require(condition, why):
    if not condition:
        raise ValueError(why)


def step(n):
    return n // 2 if n % 2 == 0 else (3*n+1)//2


def trace(n, ticks=110):
    states = {n}
    for _ in range(ticks):
        n = step(n)
        states.add(n)
    return states


def first_run(n):
    bits = ((n+1) & -(n+1)).bit_length()-1
    q = 3**bits * ((n+1) >> bits)
    return bits, q


def main():
    counts = [0, 0]
    for n in range(3, 90000, 6):
        h, a = 0, n
        while a % 3 == 0:
            h += 1
            a //= 3
        m, q = first_run(n)
        if h >= 4 and q % 4 == 3:
            y = (q-1)//2
            if m >= 4:
                require(y > 2*n and y in trace(n), "long singleton crossing")
            elif first_run(y)[1] % 4 == 3:
                upper = 2*y + 1
                require(upper % 3**(m+1) != 0 and upper % 3**m == 0
                        and upper <= F(27*(n+1),8) and trace(y) & trace(upper),
                        "terminal low-valuation upper neighbor")
        if q % 4 == 1:
            if h == 1 and a % 12 == 1:
                continue
            x = (a << h)-1
            candidate = x if x % 3 == 0 else ((x-1)//2 if n % 4 == 1 else 2*x+1)
            require(candidate > 0, "zero descended multiple")
            w = candidate // (candidate & -candidate)
            if h >= 2:
                require(first_run(w)[0] <= h+1, "amortized successor clock")
            counts[0] += 1
        else:
            y = (q-1)//2
            if m > 3 or first_run(y)[1] % 4 != 1:
                continue
            candidate = (y-1)//2
            if candidate == 0:
                continue
            w = candidate // (candidate & -candidate)
            require(w % 9 != 0 and w <= F(27*n+3,32), "singleton valuation or gain")
            counts[1] += 1
        require(w%3 == 0 and 9*w <= 8*n and trace(w) & trace(n),
                "descent missed size, divisor or actual merger")
    for h in range(2, 200):
        require(2**(h+1) < 3**h, "valuation decrease")
    print("Direct positive mergers replayed for", counts, "nonsingleton and singleton moves.")


if __name__ == "__main__":
    main()
