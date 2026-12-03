"""Replay the physical integer identities in the residual descent note."""


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def advance(n, t):
    for _ in range(t):
        n = step(n)
    return n


def require(ok, label):
    if not ok:
        raise ArithmeticError(label)


def check_run_exit(z):
    odd_part = z + 1
    m = 0
    while odd_part % 2 == 0:
        m += 1
        odd_part //= 2
    crest = 3**m * odd_part
    if crest % 4 == 1:
        neighbor, clocks = (z - 1) // 2, m + 1
    else:
        neighbor, clocks = 2 * z + 1, m + 3
    require(advance(z, m + 2) == advance(neighbor, clocks), "physical run exit")


def main():
    n_four = [0] * 3
    n_five = [0] * 2
    for b in range(1, 20000, 2):
        r = 24 * b + 3
        require(r % 16 == 11, "residual parameter")
        require(advance(r // 3, 2) == 6 * b + 1, "second good upper neighbor")
        check_run_exit(12 * b + 1)
        check_run_exit(3 * b)
    for q in range(19, 100000, 64):
        r = 9 * q
        w = (r // 3 - 25) // 32
        c = (r - 43) // 64
        n_four[0] += 1
        require(step(w) == c and w % 2 == 1, "ternary precursor")
        require(advance(q - 9, 5) == advance(q - 11, 5) == w, "two lower arms")
        if r % 27 == 0:
            n_four[1] += 1
            d = (r // 27 - 1) // 16
            require(d > 0 and d % 2 == 1, "depth four bare cofactor")
            require(step(9 * d) == (r - 11) // 32, "bare bad predecessor")
            require(advance(r // 27, 5) == step(3 * d), "lower good bare tripling level")
            require(advance(r // 27 - 4, 3) == advance(r // 27 - 5, 3) == advance(q - 11, 3), "three lower powers")
        if r % 81 == 0:
            n_four[2] += 1
            require(r // 81 % 64 == 59, "last residue")
            require(step(r // 81 - 2) == (r // 27 - 5) // 2, "four lower powers")
    for e in range(2, 138):
        for d in range(1, 38, 2):
            c = 27 * d
            b = (c << e) + 1
            r = 32 * b - 5
            ell = e // 2
            v = 3**ell * c
            n_five[e % 2] += 1
            require(advance(r // 9, 5) == b, "good raw remainder")
            require((r - 11) // 16 == 2 * b - 1, "bad raw partner")
            end = (1 << (e % 2)) * v + 1
            require(advance(b, 2 * ell) == end, "good positive lift")
            require(advance(2 * b - 1, 2 * ell) == 2 * end - 1, "bad positive lift")
            require((r // 27 - 1) >> (e + 5) == d, "physical core quotient")
            if e % 2:
                require(advance(4 * v + 1, 3) == step(v), "bare bad cofactor")
            elif e >= 8:
                p = 4 * (v // 3) + 1
                require(advance(r // 3, e + 5) == 3 * v + 1, "positive nine pilot")
                require(advance(p, 3) == step(v // 3), "shrunk good cofactor")
                require(3 * p == 4 * v + 3 and p % 3 == 1, "shrunk bad triple")
                check_run_exit(2 * v + 1)
    print("verified depth four by available ternary levels", n_four)
    print("verified depth five by valuation phase", n_five)


if __name__ == "__main__":
    main()
