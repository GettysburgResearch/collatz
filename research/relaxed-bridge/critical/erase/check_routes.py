"""Exact finite arithmetic diagnostics for Routes, independent of the limit laws."""
from collections import Counter
from fractions import Fraction

CYCLES = {
    -1: (-1,),
    -5: (-5, -7, -10),
    -17: (-17, -25, -37, -55, -82, -41, -61, -91, -136, -68, -34),
    1: (1, 2),
}


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def run(x, length, target):
    """Return state, grade and first visit through the specified duration."""
    q, hit = 0, None
    for t in range(length):
        if x == target and hit is None:
            hit = t
        q += x % 2
        x = step(x)
    if x == target and hit is None:
        hit = length
    return x, q, hit


def visit(x, y, cap=30000):
    q = 0
    for t in range(cap):
        if x == y:
            return t, q
        q += x % 2
        x = step(x)
    raise ValueError((x, y, cap))


def check_cycle(b, expected):
    states = CYCLES[b]
    assert tuple(map(step, states)) == states[1:] + states[:1]
    assert len(set(states)) == len(states)
    assert Fraction(sum(x % 2 for x in states), len(states)) == expected


def stage(words, times, targets, y=1):
    """Verify the gated recurrence on each completed stage of one input."""
    x = sum(w << m for w, m in zip(words, times))
    assert x > 0 and len(words) == len(times) == len(targets) + 1
    current, grade, error = x, 0, 0
    for i, b in enumerate(targets):
        span = times[i+1] - times[i]
        u = 3**grade * words[i] + error
        error, increment, hit = run(u, span, b)
        old, grade_step, before = run(current, span, y)
        assert before is None and increment == grade_step

        grade += increment
        current = old
        next_time = times[i+1]
        higher = sum(words[j] << (times[j]-next_time)
                     for j in range(i+1, len(words)))
        assert current == 3**grade * higher + error
        if hit is None:
            return False
        cycle = CYCLES[b]
        assert error == cycle[(span-hit) % len(cycle)]

    t, q = visit(current, y)
    assert visit(x, y) == (times[-1]+t, grade+q)
    return True


def main():
    for b, rate in zip(CYCLES, [1, Fraction(2,3), Fraction(7,11), Fraction(1,2)]):
        check_cycle(b, rate)
    n, m = 10, 124
    counts = Counter()
    for r in (-1, 0, 5):
        for z in range(2**n, 2**(n+1)):
            for b in (-1, -5, -17):
                if stage((r-z, z), (0, m), (b,)):
                    counts[b] += 1
    assert all(counts[b] > 0 for b in (-1, -5, -17))
    assert sum(counts.values()) <= 3 * 2**n
    triple = 0
    for z in range(32, 64):
        for b in (-1, -5, -17):
            triple += stage((-z, 3*z+1, z-1), (0, 48, 640), (b, 1))
    assert triple > 0
    print("completed visits on two stages by signed state", sorted(counts.items()))
    print("completed visits on three stages", triple)


if __name__ == "__main__":
    main()
