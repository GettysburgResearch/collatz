"""Exact finite checks for REACH. No asymptotic estimates are tested."""

from itertools import product


def compose(bits, v):
    """Evaluate the real maps, retaining a dyadic numerator."""
    out = v
    for t, bit in enumerate(bits):
        out = 3 * out + 2**t if bit else out
    return out


def outputs(k, v):
    ans = [set() for _ in range(k + 1)]
    for bits in product((0, 1), repeat=k):
        z = compose(bits, v)
        assert z not in ans[sum(bits)]
        if k:
            assert z % 2 == (bits[0] ^ (v % 2))
        ans[sum(bits)].add(z)
    return ans


def tape(k, v):
    xs = [v]
    qs = [0]
    cs = [0]
    for t in range(k):
        b = xs[-1] % 2
        xs.append((3 * xs[-1] + 1 if b else xs[-1]) // 2)
        qs.append(qs[-1] + b)
        cs.append(2 ** (t + 1) * xs[-1] - 3 ** qs[-1] * v)
    return xs, qs, cs


def check(k, v, u):
    steps = 0
    left, right = outputs(k, v), outputs(k, u)
    for r, s in product(range(k + 1), repeat=2):
        seen = set()
        for w in range(2**k):
            x, a, c = tape(k, v + 3**s * w)
            y, q, d = tape(k, u + 3**r * w)
            if (a[-1], q[-1]) != (r, s):
                continue
            if x[-1] == y[-1]:
                z = 2**k * x[-1] - 3 ** (r + s) * w
                assert z not in seen
                seen.add(z)
            start = 0
            for n in range(k + 1):
                if s + a[n] != r + q[n]:
                    start = n + 1
                    continue
                b = r - a[n]
                for m in range(start, n + 1):
                    error = 3 ** (b + a[n] - a[m]) * (c[m] - d[m])
                    exact = 2**n * 3**b * (x[n] - y[n])
                    assert exact == 3**r * v - 3**s * u + error
                    steps += 1
        assert seen == left[r] & right[s]
    return steps


if __name__ == "__main__":
    checks = 0
    for k in range(11):
        for v, u in ((1, 1), (3, 5), (8, 19), (21, 7), (53, 80), (2**30 + k, 3**17)):
            checks += check(k, v, u)
    print(f"66 output array pairs, {checks} equal-grade intervals checked")
