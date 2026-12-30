"""Exact finite checks for SparseDeadline.md. The asymptotic estimates
and their analytic inputs are not tested by this script.
"""
from collections import Counter
from math import comb


def check(condition, data=None):
    if not condition:
        raise AssertionError(data)


def trajectory(x, cutoff):
    q = 0
    for t in range(cutoff+1):
        if x == 1:
            return t, q
        q += x % 2
        x = (3*x+1)//2 if x % 2 else x//2
    return None


def inverse_paths(u, cutoff, q=0, K=0):
    yield q, K, u
    if u % 3 == 0:
        return
    for k in range(1, cutoff-K+1):
        v, residue = divmod((u << k)-1, 3)
        if not residue and v > 1:
            yield from inverse_paths(v, cutoff, q+1, K+k)


def inverse_check(L, slack):
    forward = Counter()
    for x in range(1 << L, 2 << L):
        result = trajectory(x, L+slack)
        if result is not None:
            t, q = result
            forward[q, t-L] += 1
    reverse = Counter()
    for q, K, u in inverse_paths(1, L+slack):
        l = u.bit_length()-1
        if l <= L and K-l <= slack:
            reverse[q, K-l] += 1
    check(forward == reverse, (L, slack, forward-reverse, reverse-forward))
    return sum(reverse.values())


def threshold_query(L, q):
    u, K = 1, 0
    for i in range(q):
        m = (4*q+4+5)//6 if not i else 0
        admissible = []
        for k in range(6*m+1, 6*m+7):
            v, residue = divmod((u << k)-1, 3)
            if not residue and (v % 3 or i == q-1):
                admissible.append((k, v))
        check(len(admissible) == (3 if i == q-1 else 2))
        k, u = admissible[0]
        K += k
    e = L-u.bit_length()+1
    check(e >= 0)
    x = u << e
    d = (3**q).bit_length()
    check(K+e == L+d)
    check(trajectory(x, L+d) == (L+d, q))


def centering(a):
    # Exact row and column multiplicities, independent of choice of input
    # or output respectively, on the grids in the generating-function proof.
    v = [u for u in range(3**a) if u % 3]
    w = [u for u in range(3**(a+1)) if u % 3]
    period = 2*3**a
    rows = [Counter() for _ in w]
    for k in range(1, period+1):
        column = Counter()
        for i, u in enumerate(w):
            t, rem = divmod((u << k)-1, 3)
            if rem or not t % 3:
                continue
            column[t % 3**a] += 1
            rows[i][t % 3**a] += 1
        check(column == Counter(v))
    check(all(r == Counter(v) for r in rows))


def word_count(q, M):
    # Independent truncated power-series recurrence on units, allowing
    # the last inverse image to be a multiple of three and allowing repeats.
    if q == 0:
        return 1
    old = {u: [int((u << k) % 3 == 1 and k > 0)
               for k in range(M+1)] for u in (1, 2)}
    for j in range(1, q):
        n = 3**j
        new = {}
        for u in range(3*n):
            if u % 3 == 0:
                continue
            seq = [0]*(M+1)
            for k in range(1, M+1):
                v, rem = divmod((u << k)-1, 3)
                if rem or not v % 3:
                    continue
                add = old[v % n]
                for h in range(j, M+1-k):
                    seq[k+h] += add[h]
            new[u] = seq
        old = new
    return sum(old[1])


def main():
    n = sum(inverse_check(L, 9) for L in range(17))
    print('Accepted launches matched in both directions:', n)
    for q in range(1, 121):
        threshold_query(12*q+12, q)
    print('Threshold witnesses matched through 120 inverse steps')
    for a in range(1, 6):
        centering(a)
    print('Unit transition multiplicities matched through precision 5')
    for q in (2, 3, 4, 5):
        print('Inverse steps', q, 'and exact count divided by prediction')
        for M in (32, 64, 128, 256):
            value = word_count(q, M)
            print(M, value, round(2*3**(q-1)*value/comb(M, q), 7))


if __name__ == '__main__':
    main()
