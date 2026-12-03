"""Check the finite lift identities on whole residue classes using intercept and slope."""


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def iterate(x, steps):
    for _ in range(steps):
        x = step(x)
    return x


def require(ok, reason):
    if not ok:
        raise ArithmeticError(reason)


def main():
    rows = [(3, 4, 1, 12, 9, 5), (11, 4, -1, 24, 3, -1),
            (19, 4, -1, 4, 27, -1), (27, 2, 0, 16, 27, 7),
            (15, 3, 1, 8, 27, 11)]
    covered = {r for r in range(1, 32, 2) if r % 4 == 1 or r % 16 == 7}
    for r, steps, shift, divisor, a, b in rows:
        covered.add(r)
        for w in (r, r + 32):
            y = iterate(6 * w + 1, steps)
            if r == 11:
                previous = (9 * w + 1) // 4
                require(step(previous) == y, 'odd predecessor')
                y = previous
            require(32 * (y + shift) == divisor * (a * w + b), 'row identity')
            require((a * w + b) % 32 == 0 and a * w + b < 32 * w, 'smaller core')
    require(set(range(1, 32, 2)) - covered == {31}, 'complete binary partition')
    for w in (31, 63):
        d = (3 * w + 1) // 2
        require(iterate(6 * w + 1, 6) == iterate(27 * d, 4) == 243 * (w + 1) // 32 - 5,
                'two signed laps and actual incoming site')
        require(iterate(3 * d, 3) == 27 * (w + 1) // 16 - 1, 'good smaller power')
    for d in (127, 255):
        require(iterate(9 * d, 7) == iterate(27 * d, 7), 'intermediate power meets')
    for w in (2**14 - 1, 2**15 - 1):
        require(iterate(81 * (2 * w + 1), 15) == iterate(6 * w + 1, 15), 'second signed ancestor')
    for h in range(5, 10):
        for odd in (1, 3):
            w = 2**h * odd - 1
            if h in (5, 8):
                r = (h+1)//3
                y = iterate(6*w+1, 3*r+1)
                require(3 * y < 16*w+1, 'ordinary minimum after signed exit')
            elif h in (6, 9):
                r = (h-3)//3
                n = iterate(6*w+1, 3*r+1)-1
                require(n % 16 == 0 and n//16 < w, 'smaller positive-shift base')
            else:
                n = iterate(6*w+1, 6)+1
                require(n % 8 == 0 and n//8 < w, 'smaller negative-shift base')
    residues = set()
    for r in range(27):
        if r % 3 != 2:
            continue
        w = 2**14 * ((r + 1) * pow(2**14, -1, 27) % 27) - 1
        if w <= 1:
            w += 27 * 2**14
        y = (16 * w + 1) // 3
        require(iterate(y, 3) == 6 * w + 1 == (9*y+5)//8, 'identified global-minimum exit')
        require((16*w+1) == 3*y and y%4 == 3, 'exact least-integer bound')
        d = (4 * w + 1) // 3
        require(iterate(6 * w + 1, 3) == iterate(27 * d, 4) == 27 * (w + 1) // 4 - 5,
                'second incoming bare tower')
        require(iterate(9 * d, 7) == iterate(27 * d, 7) and y + 1 == 4 * d,
                'joint core floors at second bare tower')
        require(iterate(3 * d, 3) + 1 == 3 * (w + 1) // 2, 'good lower power on new tower')
        if r % 9 == 2:
            require(y + 1 == 12 * ((4 * w + 1) // 9), 'negative-shift core')
        elif r % 9 == 8:
            require(y - 1 == 6 * ((8 * w - 1) // 9), 'positive-shift core')
        elif r == 5:
            require(y == 9 * ((16 * w + 1) // 27), 'bare core')
        else:
            residues.add(r)
    require(residues == {14, 23}, 'remaining long-branch trits')
    print('all 16 odd residues, two signed laps and both incoming powers verified')


if __name__ == '__main__':
    main()
