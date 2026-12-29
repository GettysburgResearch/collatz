"""Compare separated crossings with raw enumeration and replay full paths."""
from random import Random
from spaced import route, attempt, crossing, verify
from check_many import binary, ternary


def brute(z, reverse, cap, depth=11):
    """Return earliest slot count through depth, without merging histories."""
    def search(y, p, q, guard, left):
        if not left:
            return depth+1
        best = depth+1
        for k in range(2 if guard else 4):
            j, a, b = y, p, q
            if reverse:
                j *= 2
                a *= 2
                for _ in range(k):
                    if j % 3 != 1:
                        j = 0
                        break
                    j = (j-1)//3
                    b *= 3
                if not j % 3:
                    continue
            else:
                for _ in range(k):
                    j = 3*j+1
                    a *= 3
                if j % 2:
                    continue
                j //= 2
                b *= 2
            if a > cap*b:
                continue
            if 100000*a <= 99999*b:
                return depth-left+1
            best = min(best, search(j, a, b, k >= 2, left-1))
        return best
    return search(z, 1, 1, reverse, depth)


def require(ok):
    if not ok:
        raise ValueError('separated path regression failed')


def test():
    checked = 0
    for reverse in [False, True]:
        for i in range(1, 1025):
            z = i if reverse else 2**26+i
            if reverse and (z == 1 or z % 3 == 0):
                continue
            for cap in [1, 2, 4, 8, 16, 64]:
                pair = crossing(z, reverse, cap)
                if pair:
                    w, word = pair
                    if reverse:
                        verify(w, z, word)
                        require(w % 3 and word[-1] < '2')
                    else:
                        verify(z, w, word)
                        require(word[-1] < '2')
                    require(w*200000 <= z*199999)
                require(brute(z, reverse, cap) ==
                        (min(len(pair[1]), 12) if pair else 12))
                checked += 1
    print('Small comparisons', checked)

    for x, y, word in [(2, 1, '1'), (2, 1, '0a'), (2, 46, '22'),
                       (1, 5, '1')]:
        try:
            verify(x, y, word)
        except ValueError:
            continue
        raise ValueError('invalid route accepted')
    rng = Random(20261229)
    for i in range(1, 1025):
        y = i+int(i % 3 == 0)
        verify(i, y, route(i, y))
        verify(i, 1, route(i, 1))
        verify(1, y, route(1, y))
    for n in [27, 32, 64, 128, 256, 512, 1024]:
        x, y = 2**n-1, 3**n+1
        word, cap = attempt(x, y, 1)
        print(x.bit_length(), y.bit_length(), cap, verify(x, y, word))
        x, y = rng.getrandbits(n)+1, rng.getrandbits(n)+1
        y += int(y % 3 == 0)
        verify(x, y, route(x, y))
        if n <= 64:
            verify(x, y, attempt(x, y, (n+1)**36)[0])
    x, y = binary(1024), ternary(1024)
    print(x.bit_length(), y.bit_length(), verify(x, y, route(x, y)))
    print('PASS')


if __name__ == '__main__':
    test()
