"""Verify both segment conditions in MovingFloor.md over finite octaves."""


def run(X, floor, m, b=41, d=25):
    seen = set()
    count = short = long = 0
    for x in range(X, 2*X):
        path = [x]
        odds = [0]
        for _ in range(m):
            v = path[-1]
            path.append(3*(v//2)+2 if v % 2 else v//2)
            odds.append(odds[-1] + v % 2)
            if path[-1] <= floor:
                break
        if path[-1] <= floor:
            continue
        k = max(range(m+1), key=lambda i: i*d - b*odds[i])
        q, z, j = odds[k], path[k], m-k
        assert 2**k >= 3**q
        assert x * 3**q <= z * 2**k
        assert z * 2**k * (3*floor)**q <= x * 3**q * (3*floor+1)**q
        g, gaps, v = 0, [], z
        for i in range(k-1, -1, -1):
            g += 1
            if path[i] % 2:
                gaps.append(g)
                assert sum(gaps)*d >= b*len(gaps)
                v, rem = divmod((v << g)-1, 3)
                assert not rem and v == path[i]
                g = 0
        assert len(gaps) == q and v << g == x
        key = (k, z, tuple(gaps))
        assert key not in seen
        seen.add(key)
        for i in range(1, j+1):
            assert (odds[k+i]-q)*b >= i*d
        r = min(j, floor.bit_length()-1)
        assert 1 << r <= floor
        count += 1
        if r == j:
            short += 1
        else:
            long += 1
    assert count == short + long == len(seen)
    return count, short, long


if __name__ == "__main__":
    for X, floor, m in [(2**10, 2**5, 27), (2**14, 2**7, 38), (2**16, 2**4, 63)]:
        print(f"X={X}, floor={floor}, deadline={m}, count, short, long",
              run(X, floor, m))
