"""Exact arithmetic checks for Prefix.md. Uses no asymptotic estimates."""
from math import log2


def step(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def states_and_grades(x, n):
    values, q = [x], [0]
    for _ in range(n):
        q.append(q[-1] + x % 2)
        x = step(x)
        values.append(x)
    return values, q


def check_finite_cuts():
    count = [0, 0, 0]
    # 2^(-c_beta) < 0.91 by raising to power 50.
    assert 3 ** 27 * 100 ** 50 < (2 * 91) ** 50
    for base in [1, 2 ** 315 + 101, 3 ** 100 - 8192]:
        for x in range(base, base + 8192):
            vals, q = states_and_grades(x, 65)
            for t, a in enumerate(q):
                if 500 * a < 253 * t:
                    break
                r = max(range(t + 1), key=lambda i: 27 * i - 50 * q[i])
                j, z = q[r], vals[r]
                for l in range(1, r + 1):
                    assert 50 * (j - q[r-l]) < 27 * l
                for l in range(1, t-r+1):
                    assert 50 * (q[r+l] - j) >= 27 * l
                assert 0 <= 2 ** r * z - 3 ** j * x < 4 * 2 ** r
                assert 3 ** j <= 2 ** r <= 8192 * 3 ** j
                assert 2 ** t <= 8192 * 3 ** a
                count[0 if not r else (1 if t == r else 2)] += 1
    return count


def inverse_records(y, t, j, score=0):
    if t == 0:
        if j == 0:
            yield y
        return
    if j < 0 or j > t:
        return
    yield from inverse_records(2 * y, t - 1, j, score + 11)
    if y % 3 == 2 and score > 9:
        yield from inverse_records((2 * y - 1) // 3, t - 1, j - 1, score - 9)

def prefixes():
    # Finite illustration with a larger reserve than in the asymptotic proof.
    tested = success = 0
    n = 13
    for w in list(range(4, 1024)) + [2 ** 123 + 3, 3 ** 110 + 2]:
        if w % 3 == 0:
            continue
        for h in inverse_records(w, 2 * n, n):
            initial, grades = states_and_grades(h, 2 * n)
            assert initial[-1] == w and grades[-1] == n
            assert max(11 * t - 20 * v for t, v in enumerate(grades[:-1])) < 2 * n
            for a in (1, 2, 3):
                if (h + 1) % (3 ** a):
                    continue
                x = (2 ** a) * ((h + 1) // (3 ** a)) - 1
                vals, q = states_and_grades(x, 2 * n + a)
                assert vals[a] == h and vals[-1] == w and q[-1] == n + a
                assert q[:a+1] == list(range(a+1))
                good = all(500 * j >= 253 * t for t, j in enumerate(q))
                if min(2 * (j-a) - t for t, j in enumerate(q[a:])) >= 1-a:
                    assert good
                tested += 1
                success += good
    assert 0 < success < tested
    return tested, success


if __name__ == "__main__":
    print("empty, final, internal cuts:", check_finite_cuts())
    print("padded, barrier passed:", prefixes())
    for p in (.501, .503, .506, .50616):
        c = 1 - p * log2(3)
        I = 1 + p * log2(p) + (1-p) * log2(1-p)
        print(f"theta={p:.5f} critical={1/c:.8f} sigma={1-I/c:.10f}")
