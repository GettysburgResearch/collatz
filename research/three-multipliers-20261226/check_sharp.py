"""Finite checks for SharpPassage.md. Python 3, no dependencies."""

from collections import Counter
from itertools import combinations


def shortcut(x):
    return (3*x + 1)//2 if x % 2 else x//2


def eligible(word):
    """Every prefix gain >= 1, every nonempty suffix gain >= 3/2."""
    num = den = 1
    for bit in word:
        if bit:
            num *= 3
        den *= 2
        if num < den:
            return False
    num = den = 1
    for bit in reversed(word):
        if bit:
            num *= 3
        den *= 2
        if 2*num < 3*den:
            return False
    return True


def landing(x, length):
    word = []
    for _ in range(length):
        word.append(x % 2)
        x = shortcut(x)
    return x, tuple(word)


def recover(p, m, length, q):
    r = 1 << m
    estimate = (p << length)//(3**q)
    for x in range(max(r, estimate - 2*m), min(17*r//16, estimate + 1)):
        target, word = landing(x, length)
        if target == p and p % 4 == 1 and sum(word) == q and eligible(word):
            return True
    return False


def check(m, length, q):
    r = 1 << m
    assert 0 < length <= m-6
    witnesses = {}
    counts = Counter()
    for x in range(r, 17*r//16):
        p, word = landing(x, length)
        if sum(word) == q and p % 4 == 1 and eligible(word):
            counts[word] += 1
            witnesses[x] = p
    assert witnesses
    for ones in combinations(range(length), q):
        word = tuple(int(i in ones) for i in range(length))
        assert counts[word] == (r >> (length+6)) * eligible(word)
    targets = set(witnesses.values())
    support = targets | {p ^ 128 for p in targets}
    for p in support | {p+4 for p in support}:
        assert recover(p, m, length, q) == (p in targets)
    assert all(p % 4 == 1 and p ^ 128 in support for p in support)
    assert sorted(map(shortcut, support)) == sorted(shortcut(p ^ 128) for p in support)

    for x, p in witnesses.items():
        u = v = x
        for i in range(length+7):
            if i <= length or 3**q >= 128 * (1 << length):
                assert u >= r and v >= r
            assert (u in support) == (i == length)
            assert (v in support) == (i == length)
            assert u % 2 == v % 2
            if i <= length:
                assert u == v >= x
            if i == length:
                assert u == p and shortcut(p) > x
            u = shortcut(u)
            v = shortcut(v ^ 128 if v in support else v)
            if i >= length:
                assert abs(u-v) % (1 << (length+7-i)) == 1 << (length+6-i)
        assert u % 2 != v % 2
        if 3**q >= 128 * (1 << length):
            assert u >= r and v >= r
    print(f"m={m} l={length} q={q} witnesses={len(witnesses)} "
          f"targets={len(targets)} edits={len(support)} deadline={length+7}")


if __name__ == "__main__":
    for case in [(16, 10, 8), (18, 12, 9), (20, 14, 12), (21, 12, 9), (22, 16, 12), (22, 16, 15)]:
        check(*case)
