"""Inversion and comparison on small exact observation fibers."""

from fractions import Fraction as Rat
from itertools import product


def shortcut(x):
    return (3*x+1)//2 if x % 2 else x//2


def sample(x, times):
    row = [x]
    while len(row) <= max(times):
        row.append(shortcut(row[-1]))
    return tuple(row[t] for t in times)


def largest(f, h):
    lo, hi = -1, h+1
    while hi-lo > 1:
        mid = (lo+hi)//2
        if f(mid) <= h:
            lo = mid
        else:
            hi = mid
    return lo


def invert(times, f, h, weights=None):
    def valid(x):
        return x > 0 and f(sample(x, times)) == h

    if len(times) == 1:
        x = largest(lambda y: f((y,)), h)
        return {x} if valid(x) else set()
    n = times[-1]
    out = set()
    for i in range(n+1):
        for qi in range(i+1):
            scale = Rat(3**qi, 1 << i)
            if scale > 1:
                continue
            attempts = set()
            for counts in product(*(range(t+1) for t in times)):
                a = tuple(Rat(3**q, 1 << t)/scale for q, t in zip(counts, times))
                if min(a) < 1:
                    continue
                if weights:
                    r = int(h/sum(v*w for v, w in zip(a, weights)))
                else:
                    r = largest(lambda z: f(tuple(int(z*v) for v in a)), h)
                if r >= 0:
                    attempts.update(range(max(1, r-n-1), r+n+2))
            if i == 0:
                out.update(x for x in attempts if valid(x))
                continue
            first = sum(t < i for t in times)
            for y in attempts:
                later = sample(y, [t-i for t in times[first:]])
                if weights:
                    budget = h-sum(v*w for v, w in zip(later, weights[first:]))
                    if budget < 0:
                        continue
                    sub = invert(times[:first], linear(weights[:first]),
                                 budget, weights[:first])
                else:
                    sub = invert(times[:first], lambda values: f(values+later), h)
                out.update(x for x in sub if valid(x))
    return out


def linear(coeffs):
    return lambda row: sum(a*b for a, b in zip(coeffs, row))


def nonlinear(row):
    z = 1
    for y in row:
        z *= y+1
    return z


def common_fiber(times):
    m = times[-1]
    radix = 6**m+1
    reps = {}
    for x in range(1, (1 << m)+1):
        q = [0]
        y = x
        for _ in range(m):
            q.append(q[-1]+y % 2)
            y = shortcut(y)
        b = sum(radix**i * (1 << (m-t)) * 3**q[t]
                for i, t in enumerate(times[1:], 1))
        reps[b] = x
    lower = 1
    for u, v in zip(times, times[1:]):
        lower *= v-u+1
    assert len(reps) == lower
    P = 1
    for b, c in product(reps, repeat=2):
        if b > c:
            diff = b-c
            P *= diff//(diff & -diff)
    f = linear([1]+[P*radix**i for i in range(1, len(times))])
    h, joint = 0, 1
    rows = []
    for b, x in reps.items():
        first = f(sample(x, times))
        step = (1 << m) + P*b
        assert step == f(sample(x+(1 << m), times))-first
        h += joint*(((first-h)*pow(joint, -1, step)) % step)
        joint *= step
        rows.append((x, first, step))
    h += joint*(1+max(row[1] for row in rows)//joint)
    values = set()
    for x, first, step in rows:
        shift, rem = divmod(h-first, step)
        assert rem == 0 and shift >= 0
        values.add(x+(shift << m))
    assert len(values) == lower and all(f(sample(u, times)) == h for u in values)
    print(f"dates={times} common fiber at least {lower}, target bits={h.bit_length()}")



if __name__ == "__main__":
    common_fiber((0, 2, 5))
    common_fiber((0, 1, 2, 3, 4))
    checked = 0
    for dates in ((0, 3), (0, 1, 3), (0, 2, 4)):
        weights = (3, 1, 7)[:len(dates)]
        for f in [linear(weights), nonlinear]:
            for h in [1, 27, f(sample(3, dates)), f(sample(7, dates))]:
                expected = {x for x in range(1, h+1) if f(sample(x, dates)) == h}
                assert invert(dates, f, h) == expected
                checked += 1
                if f != nonlinear:
                    assert invert(dates, f, h, weights) == expected
                    checked += 1
    print(f"checked {checked} observation fibers")
