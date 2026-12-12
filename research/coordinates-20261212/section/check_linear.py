"""The signed cost in a merger batch factors through the exact low classes."""
from collections import defaultdict, Counter


def out(n, k):
    q = 0
    for _ in range(k):
        q += n & 1
        n = (3*n+1)//2 if n & 1 else n//2
    return q, n


def run(k, b, a):
    K = 1 << k
    h = 3*a*K
    groups = defaultdict(list)
    for r in range(K):
        groups[out(r, k)].append(r)
    total, failed = 0, 0
    for u in range(5, 8):
        for (q, z), rs in groups.items():
            delta = h//K*3**q
            y0 = z + 3**q*u
            seen = set()
            cost = 0
            signed = sum((3*int((r+K*u) % 3 == 2)-1) for r in rs)
            for i in range(1 << b):
                v = u+3*i
                y = y0 + 3**(q+1)*i
                seen.add(y % (1 << b))
                lost = out(y, b) != out(y+delta, b)
                count = 0
                for r in rs:
                    x = K*v+r
                    assert out(x, k) == (q, y)
                    assert out(x+h, k) == (q, y+delta)
                    assert (out(x, k+b) != out(x+h, k+b)) == lost
                    count += 3*int(x % 3 == 2)-1
                    total += 1
                    failed += lost
                assert count == signed
                if lost:
                    cost += abs(count)
            assert len(seen) == 1 << b
            direct = Counter(out(y, b) != out(y+delta, b) for y in range(1 << b))
            assert cost == abs(signed)*direct[True]
    if (k, b, a) == (9, 5, 7):
        assert failed == total
    else:
        assert 0 < failed < total
    print(f"low bits={k} later bits={b} shift={h} checked={total} failures={failed}")


if __name__ == "__main__":
    for params in [(2, 9, 1), (5, 8, 2), (8, 7, 3), (9, 5, 7)]:
        run(*params)
