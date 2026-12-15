"""Exact finite checks for LANDINGS, including independent inverse enumeration."""
from fractions import Fraction as F
from collections import Counter


def log_bounds(x, n=64):
    r = (x - 1)/(x + 1)
    assert 0 <= r < 1
    lo = 2*sum(r**(2*i+1)/(2*i+1) for i in range(n))
    return lo, lo+2*r**(2*n+1)/(1-r*r)


lo2, hi2 = log_bounds(F(2))
lo3, hi3 = log_bounds(F(3))
beta = F(6309, 10000)
assert F(22, 35) < beta < lo2/hi3
entropy_upper = (beta*log_bounds(1/beta)[1]+(1-beta)*log_bounds(1/(1-beta))[1])/lo2
assert 20*(1-entropy_upper) > F(10004, 10000)
# At all the test floors the strict-cone suffix multiplier is separated.
# The coarse estimate C_beta <= 1/(1-2^{-epsilon}) <= 2/(epsilon ln 2)
# suffices, using the actual bound 1/[2(1-2^{-epsilon})].
eps = 1-beta*hi3/lo2
c = 1/(eps*lo2)
assert (1+eps*lo2)*(10**12-c) > 10**12


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def check(a, limit, depth):
    # Compare pairs (ordinary launch, actual cut) using two different enumerations.
    direct, inverse = {}, {}
    for x in range(a+1, limit+1):
        z, score, high, cut = x, 0, 0, x
        for n in range(depth):
            if z <= a:
                break
            if score > high:
                high, cut = score, z
            score += 6309-10000*(z % 2)
            z = step(z)
        if z <= a and z % 3:
            direct[x] = (z, cut)
    counts = Counter()
    targets = range(a//2+1, a+1)
    if a > 10**6:
        # At the large floor select a small explicit set of targets.
        targets = set(range(a//2+1,a//2+17)) | set(range(3*a//4,3*a//4+16))
        direct = {x:pair for x,pair in direct.items() if pair[0] in targets}
    for y in targets:
        if y % 3 == 0:
            continue
        # Inverse path states exclude the final landing y. A prefix in
        # this reading order has positive score up to and including the
        # end of the strict cone in forward time, after the residual.
        stack = [([2*y], [0])]
        while stack:
            path, score = stack.pop()
            x, n = path[-1], len(path)
            if x <= limit:
                compatible = []
                for i, u in enumerate(path):
                    # path[i] is a residual start. All its forward prefixes
                    # through 2y have score <= 0. All inverse extensions to
                    # earlier starts inside its strict cone gain strictly.
                    if max(score[i]-s for s in score[:i+1]) > 0:
                        continue
                    if any(s <= score[i] for s in score[i+1:]):
                        continue
                    compatible.append(u)
                assert len(compatible) == 1
                assert x not in inverse
                inverse[x] = (y, compatible[0])
                counts[compatible[0] != 2*y] += 1
            if n < depth:
                # Keep the actual first descent constraint independently.
                parents = [2*x]
                if x % 3 == 2:
                    parents.append((2*x-1)//3)
                for w in parents:
                    if w > a:
                        stack.append((path+[w], score+[score[-1]+6309-10000*(w % 2)]))
    assert direct == inverse
    assert counts[False] and counts[True]
    return len(direct), counts[True]


if __name__ == "__main__":
    print("rational logarithm inequalities passed")
    for floor in [17, 113, 10**12 + 1]:
        print(floor, check(floor, floor+100000, 16))

