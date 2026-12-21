"""Separate finite checks for SURVIVORS.md, using exact integers.

Small starts test the merger argument (including unlimited partner clocks).
A scaled program example tests the shared ternary lift and descent readout.
The huge example does not test absence of smaller partners.
"""
from collections import Counter, defaultdict
import sys
sys.dont_write_bytecode = True

from check_communication import run, step
from check_cut import H, WITNESSES, low_input
from check_gap import A, B, local_sum, schedule


def ternary_histories(n):
    # For each count and endpoint residue, keep the shortest eligible
    # history, breaking ties by larger numerator. Enumerate all words.
    powers = [3**q for q in range(n+1)]
    best = [{} for _ in powers]
    nodes = [(0, 0)]
    for length in range(n+1):
        inverses = [pow(2, -length, z) for z in powers]
        new = []
        for q, D in nodes:
            c = (D*inverses[q]) % powers[q]
            best[q][c] = max(best[q].get(c, (-length, D)), (-length, D))
            if length < n:
                new.append((q, D))
                new.append((q+1, 3*D+(1 << length)))
        nodes = new
    return powers, best


def good(x, r, K, ternary):
    powers, best = ternary
    y, q = run(x, r)
    D = (y << r)-powers[q]*x
    for a in range(min(q+K+1, len(powers))):
        competitor = best[a].get(y % powers[a])
        if competitor is None:
            continue
        neg, C = competitor
        if (powers[a] << r, C) > (powers[q] << (-neg), D):
            return False
    return True


def path_to_one(x):
    # Exhaust the entire forward orbit outside {1,2}.
    path = [x]
    while path[-1] != 1:
        assert len(path) < 1000
        path.append(step(path[-1]))
    return path


def eligible_shape(x, n, b, r):
    odd = 0
    z = x
    for i in range(1, n-b+1):
        odd += z & 1
        z = step(z)
        if 3**odd <= (1 << i):
            return False
        if i >= n-r and 3**(5*odd) < (1 << (5*i+b)):
            return False
    return True


def K_budget(b):
    # K=floor(.99*b/log2(3)).
    lo, hi = 0, b+1
    while hi-lo > 1:
        m = (lo+hi)//2
        if (3**(100*m)).bit_length() <= 99*b:
            lo = m
        else:
            hi = m
    return lo


def mergers(n):
    r, b = n-n//3, n//6
    t, K = n-b, K_budget(b)
    N = n+n//6
    assert 2*b <= n-r and t+n-r >= N
    ternary = ternary_histories(n)
    first, latest = {}, {}
    assignments = defaultdict(list)
    totals = Counter()
    for x in range(1, 1 << n):
        path = path_to_one(x)
        if (x >= (1 << (n-1)) and eligible_shape(x, n, b, r)
                and good(x, r, K, ternary)):
            assert len(path) > t and min(path[1:t+1]) > x
            totals["checked"] += 1
            bounded, other = [], []
            for i in range(r+1):
                y = path[i]
                if y not in first:
                    continue
                j, z = first[y]
                assert z < x and run(z, j)[0] == y
                u = j-i
                if j <= n and u <= r:
                    bounded.append((i, j, z))
                    e = run(z, j)[1]-run(x, i)[1]
                    if u <= b:
                        assert e > K
                        l = t+u
                        assert run(z, l)[0] == path[t]
                    else:
                        l = n
                        assert run(z, l)[0] == path[n-u]
                    q = run(z, l)[1]
                    # S_l >= .19b+(n-l)-2.
                    assert 3**(100*q) >= (1 << (100*(n-2)+19*b))
                clock, launch = latest[y]
                other.append((clock, i, launch))
            # The unrestricted criterion reduces to the single endpoint.
            assert bool(other) == (path[r] in first)
            if bounded:
                totals["bounded"] += 1
            elif other:
                totals["long"] += 1
                j, i, z = max(other)
                before = path_to_one(z)
                index = max(a for a in range(j) if before[a] < x)
                w, j = before[index], j-index
                totals["restarted"] += int(index > 0)
                assert x <= 2*w < 2*x
                u = j-i
                assert (j > n or u > r) and u >= n-r
                endpoint = path_to_one(w)
                assert endpoint[j] == path[i]
                assert t+u >= N and len(endpoint) > t+u
                assert min(endpoint[1:t+u+1]) >= x
                assignments[w].append((u, i, x))
            else:
                totals["no partner"] += 1
        for j, y in enumerate(path):
            if y <= 2:
                continue
            if y not in first or j < first[y][0]:
                first[y] = (j, x)
            if y not in latest or j > latest[y][0]:
                latest[y] = (j, x)
    for w, cases in assignments.items():
        last = max(u for u, _, _ in cases)
        for u, i, x in cases:
            if u+N <= t+last:
                p = path_to_one(x)
                assert len(p) > N and 2*min(p[:N+1]) >= x
                totals["earlier assignment"] += 1
            else:
                assert 0 <= last-u < N-t
                assert run(w, i+u)[0] == run(x, i)[0]
    print("Toy mergers", n, dict(totals))
    return totals


def lifted_matrix(after=False, residue=20261220):
    # Reuse the low-word witnesses from CUT. At this size h and d are
    # chosen separately. Extend Bob's digits to implement both CRT tests.
    ordinary, base_n, *words = WITNESSES[0]
    h, m = (940 if after else H-256), 13
    S, t, _ = schedule(base_n, ordinary)
    k, P = t-H, h-59*m
    t = k+h
    s = S-34*m
    b = 2340 if after else next(b for b in range(3150, 3300)
             if 3**(2*S+P+b-1) <= 1 << (2*(t+b)) <= 3**(2*S+P+b+1))
    n, K = t+b, K_budget(b)
    mod2, mod3 = 1 << h, 3**K
    M = mod2*mod3
    start = 1 << (h+b-1)
    assert start+M <= 2*start
    C = B*pow(A, -1, mod2) % mod2
    left, right = [], []
    for x, text in enumerate(words):
        dyck = [(int(text, 16) >> i) & 1 for i in range(H-1)]
        a, R = low_input(base_n, ordinary, H, dyck)
        f = local_sum([x], 0, C, m, h-1)-pow(C, m, mod2)
        if x == 0:
            translation = (R-f) % mod2
        assert (R-f) % mod2 == translation
        left.append(a)
    for y in (0, 1):
        g = local_sum([y], 1, C, m, h-1)
        q0 = pow(3, -s, mod2)*(g-translation) % mod2
        q = q0+mod2*((residue-q0)*pow(mod2, -1, mod3) % mod3)
        q = start+((q-start) % M)
        assert q % mod2 == q0 and q % mod3 == residue
        right.append(q)
    assert right[0] != right[1]
    horizon = n+(2300 if after else P//8)
    cut_values = set()
    observations = []
    for x, a in enumerate(left):
        for y, q in enumerate(right):
            X = a+(q << k)
            assert X.bit_length() == n
            assert (X-a-(residue << k)) % mod3 == 0
            z, odd, tail, tau = X, 0, 0, None
            for i in range(1, horizon+1):
                odd += z & 1
                if i > t:
                    tail += z & 1
                z = step(z)
                if after and i == k:
                    cut_values.add(z % (1 << (h+b+2300)))
                if i == t-P:
                    assert z % (1 << P) == (x*y-1) % (1 << P)
                if i == t:
                    assert odd == S+(1-x*y)*P
                if after:
                    if t < i:
                        assert abs(2*tail - (i-t)) <= 100
                    if i == n+1150:
                        if x*y:
                            assert (z << 30) < X
                        else:
                            assert z > (X << 30)
                elif t < i <= n:
                    assert abs(8*tail - 4*(i-t)) <= P
                if z < X and tau is None:
                    tau = i
            if after:
                if x*y:
                    assert tau is not None and n+100 < tau <= n+1000
                else:
                    assert tau is not None and n+1400 < tau <= n+2300
            elif x*y:
                assert tau is not None and t < tau <= n-P//8
            else:
                assert tau is None
            observations.append(tau if tau is not None else f">{horizon}")
    if after:
        assert len(cut_values) == 4
    print("Lifted IP1", "n", n, "K", K, "tail", b, "first descents", observations)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    totals = sum((mergers(n) for n in (9, 12, 15)), Counter())
    assert min(totals[k] for k in ("bounded", "long", "no partner")) > 0
    lifted_matrix()
    lifted_matrix(after=True)
