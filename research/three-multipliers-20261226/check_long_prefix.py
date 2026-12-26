"""Exact finite test of the two-phase scheduling in LongPrefix.md.

Uses actual ordinary words, a representative short terminal multiplier and
a short extra drain. These are finite pilot paths, not universal-machine runs.
"""

from check_sparse_merger import (
    C, D, END, F, K, KC, M3, Q, QC, U, W, center, check, inverse_word, step
)


def gap(n):
    # ceil(n^(9/10))
    low, high = 0, n + 1
    while high > low + 1:
        m = (high + low) // 2
        if m**10 >= n**9:
            high = m
        else:
            low = m
    return high


def schedule(p, s):
    J = 0
    while center(1, p - 1, J + 1):
        J += 1
    clock = KC * p + K * J
    for R in range(clock + 200 * K - 500, clock + (s - 1) * K):
        small = END[0] * pow(2, -R, 3**Q) % (3**Q)
        Z = small << R
        n = center(Z, -p, -J-s).bit_length()
        if n % KC != K-1 or not clock + 200 * K <= n < clock + s * K:
            continue
        if n + 2 * (KC+66) - gap(n) + 16 > clock:
            continue
        t = small
        for _ in range(10000):
            if t == 1:
                return Z, R, n, J, clock, small
            t = step(t)
    raise AssertionError("no timeline")


def marker_residues(stream, queries):
    # Use prefix sums of the inverse parity series. Only keep the requested
    # endpoints. Each position stores the sum and inverse 3-power.
    keep = {i for q in queries for i in q}
    M = max(keep) + len(F)
    base = 1 << M
    mask = base - 1
    sign = base % 3
    inv3, odd, total = 1, 0, 0
    snapshots = {}
    for pos in range(max(keep) + 1):
        if pos in keep:
            snapshots[pos] = total, inv3, odd
        if pos < len(stream) and stream[pos] == "1":
            inv3 = (inv3 + (-inv3 * sign % 3) * base) // 3
            odd += 1
            total = (total - (inv3 << pos)) & mask
    f = inverse_word(F)
    for left, right in queries:
        prefix, _, cnt = snapshots[left]
        end, inv, _ = snapshots[right]
        m = 1 << (right - left + len(F))
        diff = end + ((inv * f) << right) - prefix
        check(diff % (1 << left) == 0, "prefix difference")
        yield ((diff >> left) * pow(3, cnt, m)) % m


def test(p=5, s=300):
    Z, R, n, J, clock, small = schedule(p, s)
    pairs, edges, starts = {}, [], []
    for ans in (0, 1):
        seq = [(2, center(Z, t-p, -J-s)) for t in range(p)]
        seq.extend((0, center(Z, 0, -j-s)) for j in range(J, 0, -1))
        if ans:
            payload = 0b101101
            kind = 0
            for j in range(s, 0, -1):
                seq.append((kind, center(Z, 0, -j)))
                kind, payload = payload & 1, payload >> 1
        else:
            seq.extend((2, center(Z, t, -s)) for t in range((n-clock)//KC+3))
        stream = "".join(W[kind] for kind, _ in seq)
        stream += "0" * (2*n) if ans else C * n
        queries, pos = [], 0
        for i, (kind, A) in enumerate(seq):
            S = A.bit_length()
            L = S - gap(S) + 1
            queries.append((pos, pos+L))
            if i < 2:
                check(pos + L + 8 < clock, "no early exposure")
            pos += len(W[kind])

        states = []
        for i, ((kind, A), (left, right), res) in enumerate(zip(
                seq, queries, marker_residues(stream, queries))):
            L = right - left
            S = A.bit_length()
            record = (i << 3) + (kind << 1) + ans
            check(record < 2**32, "record length")
            a = res + (record << (L + len(F)))
            two = 1 << (L + len(F) + 32)
            modulus = M3 * two
            a += two * ((END[2] - a) * pow(two, -1, M3) % M3)
            x = A + (a - A) % modulus
            if A >= (3 << (S-2)) and x > A:
                x -= modulus
            check(S == x.bit_length(), "center length")
            if i in (0, p, p+J):
                y = x
                for b in stream[left:right] + F:
                    check(y % 2 == int(b), "lookahead or marker")
                    y = step(y)
            states.append(x)
        starts.append(states[0])
        if ans:
            states.append(Z)
        for i, (x, y) in enumerate(zip(states, states[1:])):
            kind = seq[i][0]
            length = len(W[kind])
            q = QC if kind == 2 else Q
            z, r = divmod(y - END[kind], 3**q)
            check(r == 0, "endpoint class")
            partner = U[kind] + (z << length)
            L = queries[i][1] - queries[i][0]
            check((partner-x) % (1 << L) == 0, "lookahead congruence")
            check(0 < abs(partner-x) < 2**(L+255), "size bound")
            check(x not in pairs and partner not in pairs, "involution")
            pairs[x] = partner
            pairs[partner] = x
            edges.append((x, y, kind))

    def modified(x):
        return step(pairs.get(x, x))

    for x, target, kind in edges:
        for b in W[kind]:
            check(x%2 == int(b), "ordinary bit")
            x = modified(x)
        check(x == target, "edge replay")

    h = n - gap(n)
    for ans, x in enumerate(starts):
        X = y = x
        drop = False
        for j in range(n):
            if j < h:
                check(y % 2 == x % 2, "preserved parity")
                y = step(y)
            x = modified(x)
            drop |= x < X
        check(drop == bool(ans), "descent deadline")
        check(x%2 == 1-ans, "parity deadline")
    print(f"P={p} preliminary D words={J}, answer time={clock}, R={R}, "
          f"terminal multiplier={small}")
    print(f"{len(edges)} swaps, first {h} ordinary parities retained on "
          f"both {n}-bit launches, both deadlines correct")


if __name__ == "__main__":
    test()
