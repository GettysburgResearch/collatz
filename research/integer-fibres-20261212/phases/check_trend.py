"""Finite checks for TREND.md. All arithmetic is integral."""
from math import comb


def step(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def check_words(m):
    words = set()
    for x in range(1 << m):
        z, found = x, 0
        for _ in range(m):
            found = 2 * found + z % 2
            z = step(z)
        assert found not in words
        words.add(found)
    n = m // 5
    assert len(words) == 2**m
    allowed = sum(w.bit_count() >= 3*n for w in words)
    assert allowed == sum(comb(m, t) for t in range(3*n, m+1))
    assert allowed < 29**n
    assert 29**10 < 2**49
    return allowed


def check_record(x):
    path = [x]
    p, d, test = 1, 1, 0
    best = x
    for j in range(1, 41):
        p *= 3 if path[-1] & 1 else 1
        d *= 2
        path.append(step(path[-1]))
        if path[-1] <= best:
            best = path[-1]
            for err in (-100, -1, 0, 1, 100):
                assert abs(d*best-p*(x+err)) <= d * (abs(err)+j)
                test += 1
    m, rounds = 5, 7
    if x < (1 << rounds) * min(path[:rounds*m+1]):
        assert any(2*path[j+m] > path[j] and path[j] == min(path[:j+1])
                   for j in range(rounds*m+1))
    return test


if __name__ == "__main__":
    print("allowed", [check_words(m) for m in (5, 10, 15)])
    print("transport checks", sum(map(check_record, range(1, 4097))))
