"""Finite tests for Semigroup.md. Run with python3 -B and assertions on."""

from itertools import product


def box(weights, sizes):
    result = [0]
    for w, n in zip(weights, sizes):
        result = [a + w * d for a in result for d in range(n)]
    return result


def counts(A, mod):
    result = [0] * mod
    for x in A:
        result[x % mod] += 1
    return result


def f(g, m):
    return (3 * m + (1 << g) - 1) >> g


def b(g, n):
    return (n << g) // 3


def forward(word, m):
    for g in word:
        m = f(g, m)
    return m


def backward(word, n):
    for g in word[::-1]:
        n = b(g, n)
    return n


def check(word):
    k = len(word)
    A, B = 1 << sum(word), 3**k
    D = A - B
    w = [(1 << sum(word[:j])) * 3 ** (k - 1 - j) for j in range(k)]
    G = 2 * sum(w) - B
    cap = 2 * sum(w) // D + 5
    R = box(w, [1 << g for g in word])
    T = box(w, [3] * k)
    assert counts(R, A) == [1] * A and counts(T, B) == [1] * B
    assert all(r == t + 1 for r, t in zip(counts(R, D), counts(T, D)))

    # Build S by forward additions, independently of either digit set.
    S = [True]
    for h in range(1, max(max(R), max(T), cap * D) + 1):
        S.append(any(h >= u and S[h - u] for u in w))
    assert all(S[h] != S[G - h] for h in range(G + 1))
    assert all(S[G + 1 :])
    for boxset, base in ((R, A), (T, B)):
        assert all(S[h] and (h < base or not S[h - base]) for h in boxset)

    r = sorted(h // D for h in R if h % D == 0)
    s = sorted(h // D for h in T if h % D == 0)
    assert len(r) == len(s) + 1
    assert all(x <= y < z for x, y, z in zip(r, s, r[1:]))
    H = [S[m * D] for m in range(cap + 1)]
    for m, present in enumerate(H):
        F = forward(word, m)
        U = backward(word, m)
        assert (F == m) == (m in r)
        assert (U == m) == (m in s)
        assert (F <= m) == (U >= m) == present
        assert present == (m >= r[-1] or any(x <= m <= y for x, y in zip(r, s)))
    if sum(w) % D == 0:
        # All tested closing words are repetitions of the trivial loop.
        assert sum(w) == D
        assert r == [0, 1, 2, 3] and s == [0, 1, 2]
    return r, s


def main():
    assert __debug__
    words = [w for k in range(1, 5) for w in product((1, 2, 3), repeat=k)
             if 2 ** sum(w) > 3**k]
    lists = {w: check(w) for w in words}
    for w, (r, s) in lists.items():
        rn, sn = lists[w[1:] + w[:1]]
        assert [f(w[0], x) for x in r] == rn
        assert [b(w[0], y) for y in sn] == s
    print(f"Semigroup checks passed for {len(lists)} ordered words.")


if __name__ == "__main__":
    main()
