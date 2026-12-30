"""Exact small tests of the deterministic construction, VisitorRate section 4."""
from fractions import Fraction


def require(value):
    if not value:
        raise AssertionError


def advance(x, t):
    q = 0
    for _ in range(t):
        q += x & 1
        x = (3*x+1)//2 if x & 1 else x//2
    return q, x


def preimages(y, length):
    # Record the entire inverse tree including repeated arrivals.
    active = [(y, 0)]
    for j in range(length+1):
        yield active
        active = [(2*s, r) for s, r in active] + [
            ((2*s-1)//3, r+1) for s, r in active if s % 3 == 2]


def minimum(y, clock):
    """Forward-only bounded-clock minimum from section 6."""
    candidates = set(range(1, clock + 1))
    for length in range(clock + 1):
        for r in range(length + 1):
            hi = (y << length) // (3**r)
            candidates.update(range(max(1, hi-clock), hi+1))
    for x in sorted(candidates):
        v = x
        for _ in range(clock+1):
            if v == y:
                return x
            v = step(v)
    raise AssertionError("missing empty word")


def step(x):
    return (3*x+1)//2 if x&1 else x//2


def check(x, t):
    q, y = advance(x, t)
    a = (1 + 2**t * 3**(2*t))*x
    Y = y+3**(q+2*t)*x
    require(advance(a, t) == (q, Y))
    best = a
    cutoff = 2*t
    g = Fraction(3**q, 2**t)
    num = 0
    winner = (Fraction(1), y)
    for length, (base, lift) in enumerate(zip(
            preimages(y, cutoff), preimages(Y, cutoff))):
        pred = sorted((s + 2**length*3**(q+2*t-r)*x, r) for s, r in base)
        require(pred == sorted(lift))
        winner = min(winner, min((Fraction(2**length, 3**r), s) for s, r in base))
        num += len(lift)
        best = min(best, min(z[0] for z in lift))
    require((a-x)*g/y <= best <= min(a, Y))
    require(best == winner[1] + (a-x)*g*winner[0])
    require((best-1) % (3**q * x) + 1 == winner[1])
    if x <= 4:
        require(minimum(Y, cutoff) == best)
    if t <= 3:
        # Independent exhaustive forward search up to the candidate minimum.
        def reaches(s):
            for _ in range(2*t+1):
                if s == Y:
                    return True
                s = (3*s+1)//2 if s & 1 else s//2
            return False
        require(next(s for s in range(1, best+1) if reaches(s)) == best)
    return num


if __name__ == "__main__":
    data = [(x, t) for t in range(1, 13)
            for x in (range(1, 6) if t <= 3 else range(1, 97))]
    for y in range(1, 201):
        best = y
        for j, layer in enumerate(preimages(y, 12)):
            best = min(best, min(x for x, _ in layer))
            require(minimum(y, j) == best)
    print("target and clock pairs:", 200*13)
    print("base and clock pairs:", len(data))
    print("inverse nodes including repeated visits:", sum(check(x, t) for x, t in data))
