"""Test the arithmetic of MACRO and propagation in BRANCHING.
No threshold for the Subspace Theorem is assumed.
"""
from collections import Counter
from itertools import combinations
from random import Random
from check_runs import lower, runs, changes


def labels(z, K):
    seq, clipped = runs(z, K)
    if clipped:
        v = K + 1
        k = (z + (1 << K)) >> v
        s = z - (k << v)
        seq.append((K-clipped, v, k, s))
    return {(v, k, s): min(v, K)-u for u, v, k, s in seq}


def check_chains(d, K, H):
    z, last = d, {}
    current = {}
    areas = Counter()
    origins = []
    for t in range(H+K):
        now = labels(z, K)
        active = {}
        for (v, k, s), l in now.items():
            if t and not k % 3:
                assert s % 3 == 0
                origin = current[v, k//3, s//3]
            else:
                origin = t, v, k, s, l
                if t < H:
                    origins.append(origin)
            active[v, k, s] = origin
            areas[origin] += l
            if t < H-1:
                assert l == min(v, K)-lower(s)
        for (v, k, s), l in last.items():
            next_length = max(0, min(v, K)-lower(3*s))
            assert max(0, l-2) <= next_length <= l-1
            assert now.get((v, 3*k, 3*s), 0) == next_length
        last, current = now, active
        z *= 3
    for origin in origins:
        l = origin[-1]
        assert l*l <= 4*areas[origin] <= 4*l*l
    assert sum(areas[o] for o in origins) <= (H+K)*K

    vec = []
    clips = 0
    for t, v, k, s, l in origins:
        if not t or l < 3:
            continue
        clips += (v == K+1)
        assert k % 3 and s % 3
        Z = 3**(H-t)*s
        assert (Z - 3**H*d) % (1 << v) == 0
        assert (abs(Z) << (l+1)) <= (3**(H-t) << v)
        vec.append((v, t, Z, l))
    for (v, t, Z, l), (w, a, Y, r) in combinations(sorted(vec), 2):
        modulus = 3**(H-max(t, a)) << v
        assert Z != Y and (Z-Y) % modulus == 0
        assert modulus <= abs(Z)+abs(Y)
        assert (abs(Z) << l) <= (abs(Z)+abs(Y))*3**abs(t-a)
        if 4*abs(t-a) <= min(l, r):
            assert (abs(Z) << (l//2)) <= abs(Z)+abs(Y)
    return len(vec), clips


def check_propagation(d, K, H):
    mask = (1 << K)-1
    E = [changes(d*3**i) & mask for i in range(H)]
    for L in (2, 4, 8, 16):
        def blocks(e):
            return {i//L for i in range(K) if (e >> i) & 1}
        counts = []
        for i in range(0, H-L+1, L):
            start = blocks(E[i])
            allowed = {j+r for j in start for r in range(3)}
            B = [blocks(e) for e in E[i:i+L]]
            assert all(b <= allowed for b in B)
            M = max(map(len, B))
            if counts:
                assert M <= 9*counts[-1][1]
            counts.append((M, min(map(len, B))))
        for i in range(H-L):
            allowed = E[i]
            for h in range(1, L+1):
                allowed |= (E[i] << (2*h)) | (E[i] << (2*h-1))
                assert (E[i+h] & ~allowed) == 0


def main():
    n = clips = total = 0
    rng = Random(1971)
    for K in (8, 24, 32, 64):
        H = 2*K
        d_list = [1, 3, (1 << K)-1, (1 << (K+1))+1]
        d_list.extend(rng.getrandbits(3*K) | 1 for _ in range(8))
        for d in d_list:
            z, c = check_chains(d, K, H)
            total += z
            clips += c
            n += 1
            check_propagation(d, K, H)
    print("Arrays", n, "long origins after time zero", total, "including clipped", clips)


if __name__ == "__main__":
    main()
