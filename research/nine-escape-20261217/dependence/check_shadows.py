"""Exact finite checks of D1's arithmetic interfaces. Run with python3 -B."""
from dataclasses import dataclass
from fractions import Fraction as F
from itertools import combinations
from random import Random


def check(condition, context):
    if not condition:
        raise ArithmeticError(context)


def v(number, prime):
    value = F(number)
    check(value != 0, "order of zero")
    answer = 0
    a, b = abs(value.numerator), value.denominator
    while a % prime == 0:
        a //= prime
        answer += 1
    while b % prime == 0:
        b //= prime
        answer -= 1
    return answer


@dataclass(frozen=True)
class Hit:
    start: int
    end: int
    p: int
    last: int
    q: int
    clipped: bool = False


def trajectory(launch, n):
    x, clock, s, a = [launch], [0], [F(1)], []
    for _ in range(n + 1):
        y = 3 * x[-1] + 1
        a.append(v(y, 2))
        x.append(y >> a[-1])
        clock.append(clock[-1] + a[-1])
        s.append(F(1 << clock[-1], 3 ** (len(clock) - 1)))
    return x, clock, s, a


def agreements(data, n):
    x, clock, s, a = data
    hits = []
    for i in range(n):
        for q in (1, 3, 5, 9, 15):
            for p in range(-15, 16, 2):
                if p == q * x[i]:
                    continue
                u, b = i, p
                while u < n and 3*b+q and v(3*b+q, 2) == a[u]:
                    b = (3*b+q) >> a[u]
                    u += 1
                if u == i:
                    continue
                mismatch = not (3*b+q) or v(3*b+q, 2) != a[u]
                if mismatch or p == -1 and q == 1 and u == n:
                    hits.append(Hit(i, u, p, b, q, not mismatch))
    return hits


def local(data, hit):
    x, clock, s, a = data
    i, j, p, c, q = hit.start, hit.end, hit.p, hit.last, hit.q
    first = s[i]*(q*x[i]-p)
    last = s[j]*(q*x[j]-c)
    check(first == last and last, hit)
    check(v(last, 3) >= -i, hit)
    check(v(last, 2) >= clock[j] + 1, hit)
    if not hit.clipped:
        check(v(last, 2) <= clock[j+1], hit)
        check(not (3*c+q) or v(3*c+q, 2) != a[j], hit)
    else:
        check(c == p == -1 and q == 1, hit)
    check(1 << a[i] <= 3*abs(p) + q, hit)
    return first


def packed(data, hits):
    x, clock, s, a = data
    r = len(hits)
    cap = max(max(abs(h.p), abs(h.last), h.q) for h in hits)
    product, charge = F(1), F(1)
    for t, h in enumerate(hits):
        i, j = h.start, h.end
        y = local(data, h)
        if t:
            old = hits[t-1]
            check(old.end <= i, (old, h))
            prev = local(data, old)
            diff = abs(old.q*y - h.q*prev)
            check(diff <= 2*cap**2*F(3, 2)**(i-old.end)*s[i],
                  (old, h, diff))
            check(v(y, 2) - v(prev, 2) >= clock[j] - clock[i] - a[i] + 1,
                  (old, h))
        else:
            diff = abs(y)
            check(diff <= cap*(x[0]+1)*F(3, 2)**i*s[i], h)
        product *= diff * F(1, 2)**v(y, 2) * F(1, 3)**v(y, 3)
        charge *= (1 << (clock[j] - clock[i])) * F(3, 2)**(j-i)
    check(product*charge <= (x[0]+1)*(2*cap**2)**r * F(3, 2)**hits[-1].end,
          (hits, product, charge))
    if r == 1:
        check(product >= 1, hits)


def main():
    rng = Random(741901)
    count = clipped = zero = pairs = groups = 0
    launches = [*range(1, 64, 2), 127, 255, 511, 1023, 2**31-1, 2**63-1]
    n = 17
    for launch in launches:
        data = trajectory(launch, n)
        hits = agreements(data, n)
        for h in hits:
            packed(data, [h])
            count += 1
            clipped += int(h.clipped)
            zero += int(3*h.last + h.q == 0)
        for _ in range(30):
            sample = sorted(rng.sample(hits, min(12, len(hits))),
                            key=lambda h: h.start)
            for a, b in combinations(sample, 2):
                if a.end <= b.start:
                    packed(data, [a,b])
                    pairs += 1
            group = []
            for h in sample:
                if not group or group[-1].end <= h.start:
                    group.append(h)
            if len(group) >= 3:
                packed(data, group)
                groups += 1
    check(min(clipped, zero, pairs, groups) > 0, "missing case")
    print(f"launches={len(launches)} single={count} clipped={clipped} "
          f"zero_next={zero} pairs={pairs} longer={groups}")


if __name__ == "__main__":
    main()
