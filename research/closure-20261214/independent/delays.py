"""Replay of DELAYS.md on all accepted launches of delay at most 12."""
from companions import TABLE, triple


def advance(y, n):
    for _ in range(n):
        y = (3**(y % 2)*y + y % 2)//2
    return y


def normalize(a, b):
    while a % 2 == 0:
        a = (3**(b % 2)*a)//2
        b = advance(b, 1)
    return a, b


def predecessors(a, b):
    yield 2*a, 2*b
    if a % 3 == 0 and (2*b-1) % 3 == 0:
        yield 2*a//3, (2*b-1)//3


def check():
    states = {s for s in TABLE if s[0] % 2}
    count = 0
    for n in range(13):
        for a, b in states:
            assert a % 2**(n+1) == 2**n
            c, d = normalize(a, b)
            assert (c, d) in TABLE
            assert a >= 2 and 3*a+b >= 1
            for bit in range(2):
                cp, dp = TABLE[c, d][bit]
                for z in [8-bit, 16-bit]:
                    y = a*z+b
                    assert y >= 2*z-5
                    assert advance(y, n) == c*z+d
                    assert triple(advance(y, n))[1] == cp*((9*z+bit)//8)+dp
            count += 1
        states = {u for s in states for u in predecessors(*s)}
    print(count, "launches checked")


if __name__ == "__main__":
    check()
