"""Find and verify the nontrivial pair of CLUSTERS using integers."""


def search(shift, limit):
    # At grades i,j and r=max(i,j), c = 3^(r-j) Y - 3^(r-i) X.
    # Each state retains just one pair of witnessing parity strings.
    a = {(0, 0, shift): ("", "")}
    for n in range(1, limit+1):
        b = {}
        for (i, j, c), (s, t) in a.items():
            for e in (0, 1):
                f = (c+e) % 2
                l, m = i+e, j+f
                if 3**min(l, m) < 2**n:
                    continue
                r = max(l, m)
                num = 3**(r-max(i, j))*c + 3**(r-m)*f - 3**(r-l)*e
                assert num % 2 == 0
                h = num//2
                if l == m and h == 0:
                    return n, l, s+str(e), t+str(f)
                # Each remaining change in 2^n c / 3^r has modulus <= 1/3.
                if abs(h)*2**n*3 <= 3**r*(limit-n):
                    b[l, m, h] = s+str(e), t+str(f)
        a = b
    raise ValueError("no pair at this shift and depth")


def check(word):
    n, g = len(word), word.count("1")
    c = 0
    for j, b in enumerate(map(int, word)):
        c = 3**b*c + 2**j*b
    seed = -c*pow(3**g, -1, 2**n) % 2**n
    x = seed
    q = 0
    for j, b in enumerate(map(int, word)):
        assert x % 2 == b
        q += b
        x = (3**b*x+b)//2
        assert 3**q >= 2**(j+1)
    return seed, x


if __name__ == "__main__":
    n, q, a, b = search(4, 80)
    assert (n, q) == (34, 22)
    assert check(a) == (15231450875, 27822043514)
    assert check(b) == (15231450879, 27822043514)
    print(n, q, check(a), check(b))
