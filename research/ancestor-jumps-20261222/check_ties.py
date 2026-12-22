"""Exhaust positive equal-score cylinder collisions through length 34."""
from collections import Counter


def candidates(n, q, shift):
    latest = [min((3**k).bit_length() - 1, n-q+k) for k in range(q)]
    powers = [3**(q-1-k) for k in range(q)]
    maximum = sum((1 << i)*p for i, p in zip(latest, powers))
    minimum = (1+shift)*3**q - 2**q

    def visit(k, start, budget):
        if k == q:
            yield minimum + budget
            return
        for i in range(latest[k], start-1, -1):
            left = budget - ((1 << latest[k]) - (1 << i))*powers[k]
            if left < 0:
                break
            yield from visit(k+1, i+1, left)

    yield from visit(0, 0, maximum-minimum)


def decode(n, q, d):
    bits = []
    for i in range(n):
        bit = d % 2
        if bit:
            if not q:
                return None
            q -= 1
            d -= 3**q
        d //= 2
        bits.append(bit)
        if 3**sum(bits) <= 2**(i+1):
            return None
    return tuple(bits) if not d and not q else None


def search(n):
    attempts = Counter()
    hits = []
    for q in range(n+1):
        if 3**q <= 2**n:
            continue
        for shift in range(4, n//3+1, 4):
            for d in candidates(n, q, shift):
                attempts[q, shift] += 1
                low = decode(n, q, d - shift*3**q)
                if low is None:
                    continue
                high = decode(n, q, d)
                if high is None:
                    raise AssertionError("candidate failed reconstruction")
                first = max(i for i in range(n) if low[i] != high[i]) + 1
                hits.append((first, shift, low[:first], high[:first]))
    return attempts, hits


def better(y, n, q, length=0, count=0):
    """Does the trit cylinder force an arrival of higher score by time n?"""
    if 3**count * 2**n > 3**q * 2**length:
        return True
    # Even using all available ones could at best tie the target.
    if n-length <= q-count or y % 3 == 0:
        return False
    if y % 3 == 2 and better((2*y-1)//3, n, q, length+1, count+1):
        return True
    return better(2*y, n, q, length+1, count)


def orbit(x, bits):
    path = [x]
    for e in bits:
        if x % 2 != e:
            raise AssertionError("wrong parity")
        x = (3*x+1)//2 if e else x//2
        path.append(x)
    return path


def main():
    from check_jumps import make, generate, require

    n = 34
    attempts, hits = search(n)
    require(attempts == {(22, 4): 362, (23, 4): 162, (24, 4): 1})
    require(len(hits) == 5)
    print(f"Inspected {sum(attempts.values())} possible larger intercepts")
    best = set()
    for j, shift, low, high in hits:
        u, v = make(low), make(high)
        require(j == n and shift == 4 and u.q == v.q == 22)
        require(u.positive and v.positive and v.R - u.R == shift)
        require(generate(low, 0, shift, True) == (high, n))
        require(generate(high, 0, -shift, True) == (low, n))
        x = -v.D * pow(3**v.q, -1, 2**n) % 2**n
        left, right = orbit(x, high), orbit(x+shift, low)
        require(left[-1] == right[-1] and min(left[1:]) > x and min(right[1:]) > x+shift)
        require(all(a != b for a, b in zip(left[:-1], right[:-1])))
        optimal = not better(left[-1], n, v.q)
        if optimal:
            best.add(x)
        print(x, x+shift, left[-1], optimal)
    require(best == {7435082747, 15257926651})


if __name__ == "__main__":
    main()
