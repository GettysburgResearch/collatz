"""Exact finite diagnostics for Orders.md and ShortAdjustment.md."""

from collections import defaultdict
from functools import lru_cache
from math import gcd, isqrt, lcm


def require(condition, label):
    if not condition:
        raise ValueError(label)


@lru_cache(None)
def divisors(n):
    return sorted({y for i in range(1, isqrt(n) + 1) if n % i == 0
                   for y in (i, n // i)})


@lru_cache(None)
def order(n):
    v = 1
    for d in range(1, n + 1):
        v = 2 * v % n
        if v == 1 % n:
            return d
    raise ValueError("even modulus")


def split_order(n):
    # alpha=3/5 throughout this finite test.
    u = 3
    while True:
        d = order(u)
        require(d**5 <= 2**5 * u**3, "low-order bound")
        ell = next((ell for ell in divisors(n // u) if ell != 1
                    and (order(u * ell) // d) ** 5 <= ell**3), None)
        if ell is None:
            return u, n // u, d
        u *= ell


def orbit(u, ell):
    d = order(u)
    period = order(u * ell) // d
    out = []
    w = 1
    for _ in range(period):
        require(w % u == 1, "orbit inside one congruence class")
        out.append((w - 1) // u)
        w = w * pow(2, d, u * ell) % (u * ell)
    require(w == 1 and len(set(out)) == period, "period")
    return out


def check_orders():
    categories = defaultdict(int)
    seen = set()
    for n in range(3, 6000, 6):
        u, v, d = split_order(n)
        for ell in divisors(v)[1:]:
            if (u, ell) in seen:
                continue
            seen.add((u, ell))
            f = orbit(u, ell)
            p = len(f)
            require(ell**3 < p**5 and p <= ell, "remaining order")
            # Isolate every prime of ell that also divides u.
            b = ell
            while gcd(b, u) > 1:
                b //= gcd(b, u)
            a = ell // b
            pb = order(u * b) // d
            require(p == lcm(a, pb), "shared period")
            require(len({x % a for x in f}) == a, "shared permutation")
            if pb % a:
                categories["vanishing"] += 1
                prime = next(h for h in divisors(a // gcd(a, pb)) if h > 1)
                step = p // prime
                for h in range(step):
                    fiber = {f[t] for t in range(h, p, step)}
                    require(len(fiber) == prime, "fiber cardinality")
                    require(len({x % (ell // prime) for x in fiber}) == 1,
                            "full lifts for exact cancellation")
            else:
                categories["shared twist" if a > 1 else "unit twist"] += 1
                require(b > 1 and p == pb, "complete twist period")
                # Distinct orbit positions are precisely the input used by
                # the Parseval calculation for every character twist.
                require(len({pow(2, d * h, b) for h in range(pb)}) == pb,
                        "distinct unit orbit")
    require(len(categories) == 3, "all overlap cases")
    return dict(categories)


def ternary_sums():
    tests = 0
    for t in range(1, 6):
        L = 2 * 3 ** (t - 1)
        for j in range(1, 7):
            P = 3**j
            F = [(pow(2, L * h, 3**t * P) - 1) // 3**t for h in range(P)]
            require(sorted(F) == list(range(P)), "ternary permutation")
            nonzero = 0
            for ell in range(P):
                diffs = [(F[(h + ell) % P] - F[h]) % P for h in range(P)]
                g = gcd(P, 3**t * F[ell])
                # All cosets of length >1 cancel against a primitive
                # character, independently of the linear twisting term.
                require(len(set(diffs)) == P // g, "difference image")
                require(all((d - F[ell]) % g == 0 for d in diffs), "shift")
                if g == P:
                    nonzero += 1
                else:
                    counts = defaultdict(int)
                    for d in diffs:
                        counts[d] += 1
                    require(set(counts.values()) == {g}, "equal fibers")
            require(nonzero == 3 ** min(j, t), "Gauss square bound")
            tests += 1
    return tests


def late_block(M, s, K, *, negative=False):
    m, odd = 0, M
    while odd % 2 == 0:
        odd //= 2
        m += 1
    q, v = odd, 0
    while q % 3 == 0:
        q //= 3
        v += 1
    target, p = s, 0
    for _ in range(m):
        p += target % 2
        target = (3 * target + 1 if target % 2 else target) // 2
    N = 3 ** (p + v + K) * q
    U, V, D = split_order(N)
    F = orbit(U, V)
    T = len(F)
    A0 = p + 12
    H = K * D * (A0 + T)
    # Use one complete period at each position. These smaller K and T
    # are experimental for the displayed inputs. Test support directly.
    sums = {0: []}
    for i in range(1, K):
        base = (K - i) * (A0 + T)
        next_sums = {}
        for h in range(base, base + T):
            for r, word in sums.items():
                out = (r + 3 ** (i - 1) * F[h % T]) % V
                if out not in next_sums:
                    next_sums[out] = word + [D * h]
            if len(next_sums) == V:
                break
        sums = next_sums
    if negative:
        require(len(sums) < V, "expected a missed quotient at K=3")
        return 0
    require(len(sums) == V, f"test support at {M},{s},{K}")
    center = 3**K * target + (3**K - 1) // 2
    a = center % U
    a += U if a % 2 == 0 else 0
    for end in (a, a + 10 * U, a + 28 * U):
        num = (end << H) - center
        require(num % U == 0, "initial low-order target")
        E = [H] + sums[(num // U) % V] + [0]
        gaps = [x - y for x, y in zip(E, E[1:])]
        require(min(gaps) >= A0 and sum(gaps) == H, "reserved clock")
        u = end
        for g in gaps:
            u, rem = divmod((u << g) - 1, 3)
            require(not rem and u % 2 == 1, "actual inversion")
        require((u - target) % (3 ** (p + v) * q) == 0, "final congruence")
        w = s + (((u - target) // (3**p)) << m)
        require(w > 0 and w % M == s, "ordinary launch")
        for _ in range(m):
            w = (3 * w + 1 if w % 2 else w) // 2
        require(w == u, "ordinary prefix")
        for g in reversed(gaps):
            require(w % 2 == 1, "ordinary odd")
            y = (3 * w + 1) >> g
            require(y << g == 3 * w + 1, "ordinary shortcut")
            w = y
        require(w == end, "ordinary endpoint")
    return V


def main():
    print("Mixed orders", check_orders())
    print("Ternary autocorrelations", ternary_sums())
    cases = [(1, 0), (2, 1), (5, 3), (7, 1), (8, 7), (11, 3), (13, 6),
             (18, 0), (19, 8), (20, 11), (27, 19), (31, 1), (37, 2),
             (55, 3), (64, 35), (90, 34), (91, 1), (133, 4)]
    for M in [11, 55]:
        late_block(M, 3, 3, negative=True)
    covered = sum(late_block(M, s, 4 if M in (11, 55) else 3) for M, s in cases)
    print(f"{covered} quotient targets, {3 * len(cases)} actual late paths")


if __name__ == "__main__":
    main()
