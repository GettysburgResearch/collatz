"""Replay SUMS and PERIOD with positive ordinary launches and integer T_D dynamics."""
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations, product
from math import gcd
from pathlib import Path
from random import Random

if not __debug__:
    raise RuntimeError("Run without -O so the checks are active")


def load_part(path):
    root = Path(__file__).resolve().parents[1]
    spec = spec_from_file_location("reference", root / path)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def represented(q, c):
    """Greedy membership, allowing the empty sum precisely at (0,0)."""
    if c < 0 or q < 0 or q > c.bit_length():
        return False
    low = 0
    for power in range(q - 1, -1, -1):
        if c <= 0:
            return False
        bit = c & -c
        if bit <= low:
            return False
        low = bit
        c -= bit * 3**power
    return c == 0


def sum_descent(x):
    if x % 2 == 0:
        return True
    for t in range(1, x.bit_length()+1):
        for q in range(1, t+1):
            z = (3**q)*x
            a = z >> t
            for y in range(max(1, a), min(x, a+t+1)):
                if represented(q, (y << t)-z):
                    return True
    return False


def iterate(n, d):
    return (3*n+d)//2 if n & 1 else n//2


def cycle(q, c, h, longer):
    b = 100*(h+1)**2 if longer else 10*(h+1)
    d = (1 << b)-3**q
    assert gcd(d, c)*(1 << (b-h-1)) < d
    assert (1 << (2*b))*c**3 <= d**3
    expected = represented(q, c)
    y, odd, first = c, 0, None
    limit = 3*b//2
    if longer:
        limit = 2*b
    for i in range(1, limit+1):
        odd += y & 1
        y = iterate(y, d)
        if y == c and first is None:
            first = i
        if i == b:
            if expected:
                assert odd == q
            elif longer:
                assert odd > b//3
    assert first == (b if expected else None)


def check():
    records = load_part("oracle/check_records.py")
    n_sum = n_cycles = n_probe = 0
    for q in range(1, 11):
        sums = [sum(3**(q-j-1) << a for j, a in enumerate(word))
                for word in combinations(range(10), q)]
        exact = set(sums)
        assert len(exact) == len(sums)
        for c in range(1, 1 << 10):
            ok = represented(q, c)
            assert ok == (c in exact)
            n_sum += 1
            if c % 3 == 0 or q > c.bit_length():
                continue
            if c < 256:
                cycle(q, c, c.bit_length(), False)
                n_cycles += 1
            if c < 64:
                probe = records.query(1 << q, q, 3**q+c, q)
                assert records.descent(probe) == ok
                n_probe += 1
    print("Sum checks", n_sum, "single positive probes", n_probe,
          "short rational returns", n_cycles)
    for x in range(1, 4097):
        assert sum_descent(x) == records.descent(x)
    print("Descent OR", 4096)
    rng = Random(20261220)
    counts = [0, 0]
    for h in range(2, 9):
        # Include true q=1 instances and, at h >= 3, explicit false ones.
        tests = [(1, 1 << (h-1)), (1, 5 if h > 2 else 2)]
        tests += [(rng.randint(1, h), rng.randrange(1, 1 << h)) for _ in range(4)]
        for q, c in tests:
            if c % 3 == 0:
                continue
            counts[represented(q, c)] += 1
            cycle(q, c, h, True)
    assert all(counts)
    print("Quadratic schedule through two blocks, no and yes", counts)
    letters = load_part("descent/check_collatz_descent.py")
    examples = [0, 0]
    for m in range(1, 6):
        r, p = letters.params(m)
        q = r+34*m
        t = r+59*m+p
        for word in product(range(3), repeat=m):
            label = 0
            for g in word:
                label = letters.G[g][label]
            if label not in (0, 1):
                continue
            x = letters.encode(word)
            y = (3**q*(x+1)+(1 << (t-1))) >> t
            actual = list(records.trajectory(x, t))[-1]
            c = (y << t)-3**q*x
            assert 0 < c < 1 << (t+1)
            assert represented(q, c) == (label == 0)
            if label == 0:
                assert actual == (q, y)
            else:
                assert actual[0] > q
            examples[label] += 1
    print("Three-row transfer, yes and no", examples)


if __name__ == "__main__":
    check()
