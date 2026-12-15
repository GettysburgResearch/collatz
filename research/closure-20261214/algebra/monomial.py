"""Exact checks of MONOMIAL.md. T is the signed shortcut."""


def shortcut(x, t):
    q = 0
    for _ in range(t):
        e = x % 2
        q += e
        x = (3**e*x+e)//2
    return x, q


def preimages(steps):
    pool = {(-1, 0)}
    for _ in range(steps):
        pool = {(2*x, q) for x, q in pool} | {
            ((2*x-1)//3, q+1) for x, q in pool if x % 3 == 2 and q < 3}
    return sorted(pool)


def check():
    c = [0, 0, 0, 0]
    for x in range(8):
        y, q = shortcut(x, 3)
        c[q] = max(c[q], 8*y-3**q*x)
    assert c == [0, 4, 10, 19]
    count = 0
    for n in range(20):
        for b, q in preimages(n):
            assert shortcut(b, n) == (-1, q)
            for slope in (9, 27):
                if slope % (3**q):
                    continue
                a = (slope//3**q) << n
                assert (a & -a) == 1 << n
                count += 1
                for w in (2, 6, 7, 15, 31, 64, 98, 1023):
                    x = a*w+b
                    assert x >= 4*w-1
                    assert shortcut(x, n) == (slope*w-1, q)
                    ell, v = (1, 3*w//2) if not w % 2 else (3, (9*w+1)//8)
                    assert shortcut(4*w-1, ell)[0] == 4*v-1
                    assert shortcut(4*w-1, 2)[0] == 9*w-1
                    assert shortcut(x, n+ell)[0] == (slope if ell == 1 else 9)*v-1
    print("adjusted integral launches verified:", count)


if __name__ == '__main__':
    check()

