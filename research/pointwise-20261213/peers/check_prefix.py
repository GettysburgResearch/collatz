"""Exact checks of B4 in BRIDGE.md, using only the standard library."""
from check_bridge import constant, edges, targets


def coefficients(k):
    return 3**max(-k, 0), 13 * 3**max(k, 0)


def update(k, d, u):
    a, b = coefficients(k)
    v = (d + u) % 2
    if u == v:
        t = d if u == 0 else 3*d + a - b
    elif u == 1:
        t = 3*d + a if k >= 0 else d + a//3
    else:
        t = d - b//3 if k > 0 else 3*d - b
    assert t % 2 == 0
    return k + u - v, t//2, v


def balance(r, word):
    k, d = 0, r
    left, right = [], []

    def add(bit):
        nonlocal k, d
        k, d, v = update(k, d, bit)
        left.append(str(bit))
        right.append(str(v))

    for ch in word:
        add(int(ch))
    m = abs(k)
    while k:
        a, b = coefficients(k)
        low = abs(a - b) & -abs(a - b)
        if d % (2*low) == 0:
            add(1)
        while d % 2 == 0:
            add(0)
        add(int(k < 0))
    u, v = ''.join(left), ''.join(right)
    assert len(u) - len(word) <= 6*m + 5
    assert u.count('1') == v.count('1')
    assert 3**u.count('1')*r + constant(u) - 13*constant(v) == d << len(u)
    return d


def check():
    # A final small-state table with target 12 is unnecessary.
    # Check the route to 0 and both signs of imbalance.
    tables = list(edges(range(1, 12)))
    assert all(0 in targets(d, tables) for d in range(-26, 27))
    count = 0
    for r in range(13):
        for j in range(1, 1 << 11):
            d = balance(r, bin(j)[3:])
            while abs(d) > 26:
                if d % 2 == 0:
                    d //= 2
                elif (3*d - 25) % 4 == 0:
                    d = (3*d - 25)//4
                else:
                    assert (3*d - 11) % 4 == 0
                    d = (3*d - 11)//4
            count += 1
    print(count, 'prefix/residue cases through length 10 checked')


if __name__ == '__main__':
    check()
