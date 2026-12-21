"""Verify the exact slices in FIBRES.md by independent forward and inverse tests."""
from collections import Counter


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def forward(x, b, m):
    q = 0
    for _ in range(m):
        if x == b:
            return None
        q += x % 2
        x = step(x)
    return q if x == b else None


def inverse(b, m):
    row = [(b, 0)]
    for _ in range(m):
        following = []
        for y, q in row:
            if 2*y != b:
                following.append((2*y, q))
            if y % 3 == 2 and (2*y-1)//3 != b:
                following.append(((2*y-1)//3, q+1))
        row = following
    return row


def check(b, m):
    # Gaps are scaled by 2**m. The interval of a witness is [(x-1)3^q,x3^q).
    events = {}
    row = inverse(b, m)
    for x, q in row:
        assert forward(x, b, m) == q
        for z, val in (((x-1)*3**q, 1), (x*3**q, -1)):
            events.setdefault(z, []).append((val, q, x))
    tally = Counter()
    active = {}
    prev = 0
    for z in sorted(events):
        if z > prev and active:
            t2 = prev + z
            assert active == {k: 1 + t2//(2*3**k) for k in range(m+1)
                              if forward(1+t2//(2*3**k), b, m) == k}
            for rank, (q, x) in enumerate(sorted(active.items())):
                v2 = 2*3**q*x-t2
                assert 0 < v2 < 2*3**q
                hits = [d for d in range(1, q+1)
                        if forward(3**d*x - 3**d*v2//(2*3**q), b, m) == q-d]
                assert hits == [q-k for k in sorted(active, reverse=True) if k < q]
                assert len(hits) == rank
            tally[len(active)] += z-prev
        for sign, k, x in sorted(events[z]):
            if sign < 0:
                assert active.pop(k) == x
            else:
                assert k not in active
                active[k] = x
        prev = z
    assert not active
    assert sum(k*w for k, w in tally.items()) == sum(3**q for x, q in row)
    return max(tally, default=0)


if __name__ == "__main__":
    for b in (1, 2, 4, 5, 7, 9, 17, 31):
        sizes = [check(b, m) for m in range(1, 32)]
        print("target", b, "peak multiplicity", max(sizes))
    print("Exact cells, ranks and first visits agree.")
