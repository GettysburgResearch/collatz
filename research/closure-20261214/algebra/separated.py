"""Exact finite trees for SEPARATED.md. No restrictions on competitor histories."""


def words(n):
    if n == 1:
        yield '1'
        return
    for w in words(n-1):
        yield w+'1'
        if '0' not in w[-2:]:
            yield w+'0'


def trajectory(w, lift):
    q, c = 0, 0
    for i, b in enumerate(map(int, w)):
        q += b
        c = 3**b * c + (b << i)
    H = 1 << len(w)
    z = [(-c * pow(3, -q, H)) % H + lift*H]
    for b in map(int, w):
        assert z[-1] % 2 == b
        z.append((3**b*z[-1]+b)//2)
    return z


def verify(w, z):
    tree = [(z[-1], 0)]
    size = q = 0
    for i in range(len(w)-1, -1, -1):
        tree = [(2*x, r) for x, r in tree]+[
            ((2*x-1)//3, r+1) for x, r in tree if x % 3 == 2]
        size += len(tree)
        q += int(w[i])
        h = 10 if w[i] == '0' else 7 if w[i:i+2] == '10' else 5
        extras = []
        for x, r in tree:
            k = q-r
            assert k >= 0
            a = 3**k
            delta = x-a*z[i]
            if x != z[i]:
                assert 1 <= delta <= a*h-9 and delta != a*h-10
            if k == 0:
                extras.append(delta)
        pair = w[i] == '0' and '0' in w[i+1:-1]
        assert sorted(extras) == ([0, 1] if pair else [0])
    return size


if __name__ == '__main__':
    count = total = 0
    for n in range(1, 17):
        for w in words(n):
            count += 1
            for lift in (0, 1, 5):
                total += verify(w, trajectory(w, lift))
    print(f"{count} words, three lifts each, {total} ancestor comparisons")

