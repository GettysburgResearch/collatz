"""Check all recorded minima directly in ordinary Collatz, without the search code."""
from pathlib import Path


def triple(x):
    bits = []
    for _ in range(3):
        b = x%2
        bits.append(b)
        if b:
            x = 3*x+1
        assert x%2 == 0
        x //= 2
    if bits in ([1,1,0],[1,0,1]) and x%2 == 1:
        return x, bits[1]
    return None, None


def replay(m):
    x = 2*m-7
    assert x > 0
    digits = []
    for _ in range(1000):
        y,b = triple(x)
        assert (b is not None) == (m%8 < 2)
        if b is None:
            return ''.join(map(str,digits)), x
        assert b == m%8
        m = (9*m-b)//8
        assert y == 2*m-7 and y > x
        digits.append(b)
        x = y
    raise ValueError("replay limit")


def records(h):
    raw = Path(__file__).with_name(f"H{h}.txt").read_text().splitlines()
    header = raw[0].split()
    k,d = int(header[3]),int(header[5])
    assert int(header[1]) == h and raw[-1] == "complete"
    checks = raw[1].split()
    assert int(checks[1]) == 2**(k//2) and int(checks[3]) == 2**(k-k//2)
    table = {}
    for line in raw[3:-1]:
        n,count,m = map(int,line.split())
        assert n >= k+d and count > 0 and n not in table and 4 <= m < 2**h
        assert len(replay(m)[0]) == n
        table[n] = count,m
    assert sum(c for c,m in table.values()) == int(checks[-1])
    for z in (0,1):
        assert len(replay(2**h+z)[0]) < k+d
    return table


def at_least(table, n):
    qualifying = [v for j,v in table.items() if j >= n]
    return sum(c for c,m in qualifying), min((m for c,m in qualifying),default=None)


if __name__ == '__main__':
    assert __debug__
    a,b = records(160),records(180)
    assert at_least(a,79)[0] == 6 and at_least(a,80)[0] == 0
    assert at_least(b,90)[0] == 1 and at_least(b,91)[0] == 0
    for n in (78,79):
        assert at_least(a,n)[1] == at_least(b,n)[1]
    assert at_least(b,85)[1]-1 == 390969783458548687577724344541100016875774565447800
    assert at_least(b,86)[1]-1 == 3612231423092690366171444289046368049025785586798648
    for n in range(78,92):
        print(n, *at_least(b,n))
    m = at_least(b,90)[1]
    word, last = replay(m)
    print("odd launch",2*m-7)
    print("digits",word)
    print("last odd state",last)
    print("translated endpoints",*[len(replay(2**180+z)[0]) for z in (0,1)])
