"""Exact affine identities and ordinary finite protected prime-arm controls."""
from collections import Counter, defaultdict
from itertools import combinations


def odd_jump(n):
    a = 3 * n + 1
    e = (a & -a).bit_length() - 1
    return e, a >> e


def phases(x, r):
    values = [x]
    exponents = []
    for _ in range(r):
        e, x = odd_jump(x)
        exponents.append(e)
        values.append(x)
    return values, exponents


def phase_identities():
    rows = 0
    tests = Counter()
    for r in range(1, 8):
        # Enumerating the odd inputs gives the unique binary representative.
        words = {}
        for x in range(1, 2 ** (2 * r + 1), 2):
            _, exps = phases(x, r)
            word = tuple(exps)
            if max(exps) <= 2:
                words.setdefault(word, x)
        assert len(words) == 2**r
        for word, c in words.items():
            S = sum(word)
            g0 = 2 ** (S + 1) * 3
            c += 2 ** (S + 1) * next(
                v for v in range(3) if (c + 2 ** (S + 1) * v) % 3 == 1)
            bases, _ = phases(c, r)
            slopes = [2 ** (S + 1 - sum(word[:i])) * 3 ** (1+i)
                      for i in range(r+1)]
            for t in [1, 11, 313]:
                values, exps = phases(c + g0*t, r)
                assert tuple(exps) == word
                assert values == [a + g*t for a, g in zip(bases, slopes)]
                for i, j in combinations(range(r+1), 2):
                    D = 2 ** sum(word[i:j])
                    A = 3 ** (j-i)
                    B = D*bases[j] - A*bases[i]
                    u = slopes[i] // D
                    assert B > 0 and slopes[j] == u*A
                    assert slopes[i]*bases[j] - slopes[j]*bases[i] == u*B
                    assert values[i] <= B or values[i] != values[j]
                    rows += 1
            tests[r] += 1
    print("affine phase tuples", sum(tests.values()), "pair identities", rows)


def finite_banks():
    limit = 65536
    isprime = bytearray([1]) * limit
    isprime[0:2] = b'\0\0'
    for p in range(2, int(limit**.5)+1):
        if isprime[p]:
            for j in range(p*p, limit, p):
                isprime[j] = 0
    least = {}
    for n in range(1, limit):
        cur = n
        while cur not in least:
            least[cur] = n
            if cur == 1:
                break
            cur = (3 * cur + 1) // 2 if cur % 2 else cur // 2
    banks = defaultdict(list)
    on_path = []
    for x in range(1, limit, 2):
        vals, es = phases(x, 5)
        if es != [1]*5 or any(least[v] != x for v in vals):
            continue
        prime_states = [v for v in vals if v < limit and isprime[v]]
        if len(prime_states) >= 2:
            on_path.append((x, prime_states))
        if not isprime[x]:
            continue
        for b in [1, 5, 7, 11]:
            cur, odd, raw = vals[-1], 0, 0
            while cur != b and cur != 1:
                e, cur = odd_jump(cur)
                odd += 1
                raw += e
            if cur == b:
                banks[b, x % (2**6*3), odd, raw].append(x)
    for (b, *_), roots in banks.items():
        for root in roots:
            assert all(least[n] == root for n in phases(root, 5)[0])
    pairs = sum(len(roots)*(len(roots)-1)//2 for roots in banks.values())
    assert pairs and on_path
    print("protected prime-start pairs with common first-hit clocks", pairs)
    print("protected starts with multiple on-path primes", len(on_path))
    sample = next((b, roots[:2]) for (b, *_), roots in banks.items()
                  if b > 1 and len(roots) >= 2)
    print("sample target and prime starts", sample)
    print("sample original and on-path primes", on_path[0])


if __name__ == "__main__":
    phase_identities()
    finite_banks()
