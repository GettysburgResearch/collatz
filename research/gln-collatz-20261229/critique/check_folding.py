"""An exact finite dual witness for the two-label folding estimate."""
from collections import defaultdict
from itertools import combinations
from pathlib import Path


def shortcut(x):
    return (3*x+1 if x % 2 else x)//2


def itinerary(x):
    q = 0
    for _ in range(10):
        q += x % 2
        x = shortcut(x)
    return x, q


def run():
    path = Path(__file__).with_name("FoldingTable.txt")
    table = list(map(int, path.read_text(encoding="ascii").split()))
    assert len(table) == 2560 and max(map(abs, table)) <= 138*39
    g = table[:512]
    a = [table[512:1536], table[1536:]]
    buckets = defaultdict(list)
    for x in range(1024):
        val = g[shortcut(x) % 512] - g[x % 512] + a[0][x] + a[1][x]
        assert val >= 39*(1-x % 2)
        u = (x if x % 2 else 3*x+1)
        for i, y in enumerate((u, 3*u+2)):
            power = i + 1 - x % 2
            assert y == 3**power*x + 3**i*(2-x % 2)-1
            buckets[y % 1024].append((x, i, y, power))
    assert len(buckets) == 512
    pairs = hits = 0
    for bucket in buckets.values():
        assert len(bucket) == 4
        for (x, i, y, p), (r, j, z, s) in combinations(bucket, 2):
            pairs += 1
            if a[i][x] + a[j][r] > 0:
                hits += 1
                b, q = itinerary(x)
                c, v = itinerary(r)
                assert q + s == v + p
                assert 1024*3**s*(b-c) == 3**v*(y-z)
    print("1024 vertex bounds,", pairs, "pairs,", hits, "positive-score mergers")


if __name__ == "__main__":
    run()
