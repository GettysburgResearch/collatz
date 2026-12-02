"""Verify two positive ordinary counterexamples to the finite-word floors in 277/v1."""
from fractions import Fraction


def require(ok, description):
    if not ok:
        raise ArithmeticError(description)


def forward_step(x):
    value = 3*x + 1
    exponent = (value & -value).bit_length() - 1
    return exponent, value >> exponent


def inverse_step(y):
    e = {1: 2, 2: 1}.get(y % 3)
    require(e is not None, "no restricted predecessor at a requested step")
    x = ((1 << e)*y - 1)//3
    require(x > 0 and forward_step(x) == (e,y), "positive exact odd inverse")
    return e, x


def forward_runs(q, depth):
    y = q
    counts = []
    troughs = []
    product = Fraction(1)
    for _ in range(depth):
        u = v = 0
        while True:
            e, nxt = forward_step(y)
            if e != 1:
                break
            y = nxt
            u += 1
        while True:
            e, nxt = forward_step(y)
            if e != 2:
                break
            y = nxt
            v += 1
        require(u and v and e == 1, "complete restricted forward run")
        product *= Fraction(3**(u+v), 2**(u+2*v))
        require(product > 1 and y > q, "forward slope or height")
        counts.append((u,v))
        troughs.append(y)
    return counts, troughs


def backward_runs(q, depth):
    y = q
    counts = []
    troughs = []
    product = Fraction(1)
    for _ in range(depth):
        u = v = 0
        while y % 3 == 1:
            _, y = inverse_step(y)
            v += 1
        while y % 3 == 2:
            _, y = inverse_step(y)
            u += 1
        require(u and v and y % 3 == 1 and y % 4 == 3, "complete restricted backward run")
        product *= Fraction(2**(u+2*v), 3**(u+v))
        require(product > 1 and y > q, "backward slope or height")
        counts.append((u,v))
        troughs.append(y)
    return counts, troughs


def reaches_one(q):
    x = q
    for t in range(10000):
        if x == 1:
            return t
        x = x//2 if x%2 == 0 else (3*x+1)//2
    raise ArithmeticError("failed to verify separate convergence check")


def check():
    for q, depth, rate, two_sided in (
        (80651954708327886099547, 33, Fraction(26,5), False),
        (22703495949542087251687, 17, Fraction(27), True),
    ):
        require(q >= 2**74 and q < rate**(depth-1), "proposed floor")
        require(q % 4 == 3 and inverse_step(q)[0] == 2, "two physical entrance edges")
        forward, after = forward_runs(q, depth)
        backward, before = backward_runs(q, depth) if two_sided else ([],[])
        require(len(set([q,*after,*before])) == 1+len(after)+len(before), "distinct troughs")
        # Replay the entire segment from its leftmost trough using only forward arithmetic.
        if two_sided:
            replay, ends = forward_runs_unanchored(before[-1], 2*depth)
            require(replay == backward[::-1]+forward, "whole native word")
            require(ends == before[-2::-1]+[q]+after, "all physical troughs")
        print(q, "forward/backward runs", len(forward),len(backward), "raw shortcuts to one", reaches_one(q))
        print("forward", ' '.join(f"{u}/{v}" for u,v in forward))
        if two_sided:
            print("backward from centre", ' '.join(f"{u}/{v}" for u,v in backward))


def forward_runs_unanchored(x, count):
    word = []
    sites = []
    for _ in range(count):
        u = v = 0
        while x % 4 == 3:
            e,x = forward_step(x)
            require(e == 1, "run rise")
            u += 1
        while x % 4 == 1:
            e,x = forward_step(x)
            require(e == 2, "run fall")
            v += 1
        require(u and v, "nonempty run on replay")
        word.append((u,v))
        sites.append(x)
    return word,sites


if __name__ == "__main__":
    check()
