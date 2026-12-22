"""Checks and rational enclosures for SIGNED.md. No orbit conjecture used."""
from fractions import Fraction as Q
from collections import defaultdict


def signed(b):
    if b == 0:
        return {0: 0}
    out = {}

    def visit(d, evens, odds, last_odd):
        if not evens and last_odd:
            out[d] = min(out.get(d, odds), odds)
        if evens:
            visit(2*d+1, evens-1, odds, False)
        if d and d % 3 == 0:
            visit(2*d//3, evens, odds+1, True)
    visit(0, b, 0, False)
    return out


def crossing(b, L):
    def walk(l, j, D):
        if 3**j > 2**(b+l):
            den = 3**j
            yield l, j, D*pow(2, -l, den) % den
        elif l < L:
            yield from walk(l+1, j, 2*D)
            yield from walk(l+1, j+1, 2*D+3**j)
    yield from walk(0, 0, 0)


def bound(b, known, stop):
    row = {0: 1}
    tail = Q(0)
    for l in range(1, stop+1):
        nxt = defaultdict(int)
        for q, count in row.items():
            for j in (q, q+1):
                if 3**j > 2**(b+l):
                    if l > known:
                        tail += Q(count, 3**j)
                else:
                    nxt[j] += count
        row = nxt
    return tail + sum(Q(c*3**j, 4**(stop+b)) for j, c in row.items())


def enclose(t, limit, B=12, stop=180):
    trie = defaultdict(set)
    upper = Q(1, 3*2**B) if t else Q(0)
    for b in range(B+1):
        ds = [d for d, s in signed(b).items() if s <= t]
        if not ds:
            continue
        L = max(0, limit-b)
        upper += len(ds)*bound(b, L, stop)
        for l, j, target in crossing(b, L):
            modulus = 3**j
            f = pow(2, -b, modulus)
            for d in ds:
                a = ((target+d+1)*f-1) % modulus
                trie[j].add(a)
    lower = Q(0)
    for j in sorted(trie):
        hits = sum(not any(a % (3**i) in trie.get(i, ()) for i in range(1, j))
                   for a in trie[j])
        lower += Q(hits, 3**j)
    return lower, lower+upper



def small_cases():
    # Verify the finite cut against complete inverse trees. A smaller
    # incoming parent may occur anywhere up to the specified deadline.
    trials = 0
    for t in range(9):
        J = 10
        test = defaultdict(set)
        for b in range(J):
            for d, s in signed(b).items():
                if s > t:
                    continue
                for l, j, target in crossing(b, J-1-b):
                    modulus = 3**j
                    add = ((target+d+1)*pow(2, -b, modulus)-1) % modulus
                    test[modulus].add(add)
        for v in range(1 << 20, (1 << 20)+1024):
            x, y = (v+1)*2**t-1, (v+1)*3**t-1
            predicted = any(x % m in residues for m, residues in test.items())
            level = {y}
            for _ in range(t+J-1):
                level = ({2*z for z in level} |
                         {(2*z-1)//3 for z in level if z % 3 == 2})
                if min(level) < x:
                    break
            assert predicted == (min(level) < x), (x, t)
            trials += 1
    print("complete bounded inverse comparisons", trials)


if __name__ == "__main__":
    assert __debug__
    small_cases()
    # At b <= 12 even 30 active odd steps suffice for all time.
    assert all(s <= 30 for b in range(13) for s in signed(b).values())
    lo, hi = enclose(30, 22)
    assert Q(479, 1000) < lo <= hi < Q(496, 1000)
    print("Haar interval (display rounded)", float(lo), float(hi))
