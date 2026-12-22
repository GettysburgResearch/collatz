"""Finite checks for HEAD.md. All arithmetic is integral."""
from itertools import combinations, product


def constant(word):
    c = 0
    for i, x in enumerate(word):
        if x:
            c = 3*c+(1 << i)
    return c


def admissible(word):
    q = 0
    for i, x in enumerate(word, 1):
        q += x
        if 3**q <= 2**i:
            return False
    return True


def gaps():
    words = [[int(i in pos) for i in range(9)]
             for pos in combinations(range(9), 7)]
    alphabet = [constant(w) for w in words if admissible(w)]
    M = 3**7
    assert len(alphabet) == len({x % M for x in alphabet}) == 18
    assert pow(2, 1458, M) == 1
    result = []
    for j in [13, 14, 15]:
        pts = sorted(c*pow(2, -j, M) % M for c in alphabet)
        result.append(max(b-a for a, b in zip(pts, pts[2:]+[x+M for x in pts[:2]])))
    assert result == [393, 369, 346]
    return result


def check(L):
    blocks = [(1, 1, 1, 0), (1, 1, 0, 1)]
    assert all(admissible(w) for w in blocks)
    assert [constant(w) for w in blocks] == [19, 23]
    C = {bits: constant(sum((blocks[b] for b in bits), ()))
         for bits in product((0, 1), repeat=L)}
    M = 3**(3*L)
    for x, y in product(C, repeat=2):
        if x == y:
            continue
        r = next(i for i in range(L) if x[-1-i] != y[-1-i])
        assert (C[x]-C[y]) % (3**(3*r)) == 0
        assert (C[x]-C[y]) % (3**(3*r+1)) != 0
    # Ramanujan average of squared absolute Fourier coefficients, times 2*4**L.
    for t in range(3*L):
        num = 0
        for a, b in product(C.values(), repeat=2):
            d = (3**t)*(a-b)
            num += 2 if d % M == 0 else (-1 if d % (M//3) == 0 else 0)
        e = max(0, (3*L-1-t+2)//3)
        assert 0 <= num and num*(2**e) <= 2*(4**L)
    print(f"L={L}: {len(C)} words, {3*L} moment bounds")


def check_switches():
    from switches import A, B, run
    count = 0
    for toggles in product((0, 1), repeat=8):
        words = []
        for x in [0, 1]:
            actions = [A] if toggles[0] == x else []
            actions += [B]+[A for v in toggles[1:] if v == x]
            words.append(actions)
        result = tuple(run(i, words[1]+words[0][::-1]) for i in range(3))
        assert result in [(1, 2, 0), (2, 0, 1)]
        count += 1
    print(f"{count} assignments of eight active switch positions")


if __name__ == "__main__":
    print("Two-neighbor gaps over 2187:", gaps())
    for size in range(1, 8):
        check(size)
    check_switches()
