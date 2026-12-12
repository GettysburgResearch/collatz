"""Exact arithmetic controls for SPAN.md and SHARP.md."""

from math import gcd

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def valuation(n):
    assert n > 0
    return (n & -n).bit_length() - 1


def local_bound(m):
    order = 1
    while pow(2, order, m) != 1:
        order += 1
    t0 = valuation(m + 1)
    best = max(order + t0, 2 * t0)
    for t in range(1, best // 2 + 1):
        u = -pow(m, -1, 2**t) % 2**t
        if valuation(m * u + 1) != t:
            continue
        for e in range(1, order + 1):
            if (2**e * u - 1) % m == 0:
                best = min(best, max(e + t, 2*t))
    return best


def signed_cycle(q, start, m=3):
    nums, es = [], [0]
    x = start
    while True:
        nums.append(x)
        assert x % 2 and gcd(q, x) == 1
        y = m * x + q
        a = valuation(abs(y))
        es.append(es[-1] + a)
        x = y >> a
        if x == start:
            break
        assert len(nums) <= 4096
    p, A = len(nums), es[-1]
    g = gcd(p, A)
    P, B = p // g, A // g
    h = next(j for j in range(1, g+1)
             if (pow(m, P*j, q) - pow(2, B*j, q)) % q == 0)
    assert g % h == 0
    H = [p * es[i] - A * i for i in range(p)]
    D = max(H) - min(H)
    if h < g:
        assert D >= min(2*A, A + p * valuation(m+1))
        assert D >= min(2*A, p * local_bound(m))
        if m == 3 and D < 4*p:
            pos = {x:i for i,x in enumerate(nums)}
            anchors = 0
            for i,x in enumerate(nums):
                j = pos.get(8*x + q)
                if j is None or (i-j) % (h*P):
                    continue
                assert nums[(j+1) % p] == 6*x + q
                assert nums[(j+2) % p] == 9*x + 2*q
                if H[i] - H[(j+2) % p] == 2*A:
                    anchors += 1
            assert anchors >= g//h - 1
    return p, A, g, h, D


# The two template endpoints and the common internal state.
START = (3, 0, 1)
END = (0, 3, -1)
K = (2, 2, -8)
LEFT = "2122121"
RIGHT = "22121212212122121"
PREFIX = [(2, 0, -1), (2, 0, -3), (2, 0, -3), (2, 0, -3), (2, 1, -6),
          (1, 0, -5), K]
SUFFIX = [(1, 2, -6), (1, 1, -4)] * 4 + [(0, 1, -3), (1, 1, -4)] * 2 + [
    (0, 1, -3), (1, 2, -2), (1, 2, -2), (0, 1, -1), END]


def edge(v, b, w):
    e,f,d = v
    j,k,z = w
    return b+j > e and b+k > f and 2**b*z == 3*d + 2**f - 2**e


def loops(block):
    paths = [[K]]
    for b in map(int, block):
        new = []
        for path in paths:
            e,f,d = path[-1]
            z,r = divmod(3*d + 2**f - 2**e, 2**b)
            if r:
                continue
            for j in range(3):
                for k in range(3):
                    if (z + 2**j - 2**k) % (2**(min(j,k) + 1)):
                        continue
                    v = j,k,z
                    if edge(path[-1], b, v):
                        new.append(path + [v])
        paths = new
    return [p[1:] for p in paths if p[-1] == K]


BLOCKS = {w:loops(w) for w in ("22121", "2212121")}


def construct(P, B, pattern):
    # Use the same winding in the two halves, then cross at the seam.
    F = [3 - ((2-i)*B // P) for i in range(P+1)]
    b = [F[i+1] - F[i] for i in range(P)]
    w = "".join(map(str,b))
    assert w.startswith(LEFT) and w.endswith(RIGHT)
    path = [START] + PREFIX
    middle = w[len(LEFT):-len(RIGHT)]
    while middle:
        j = middle.find("22", 1)
        block = middle if j < 0 else middle[:j]
        choices = BLOCKS[block]
        path += choices[pattern % len(choices)]
        middle = middle[len(block):]
    path += SUFFIX
    assert len(path) == P+1
    assert all(edge(path[i], b[i], path[i+1]) for i in range(P))
    # Construct the primitive rational word from its unreduced carry.
    e = [u for u,v,d in path[:-1]] + [v for u,v,d in path]
    a = [b[i % P] + e[i+1] - e[i] for i in range(2*P)]
    C = 0
    E = 0
    for count in a:
        assert count >= 1
        C = 3*C + 2**E
        E += count
    assert E == 2*B
    M = 2**(2*B) - 3**(2*P)
    g0 = gcd(C,M)
    n,q = C//g0, M//g0
    assert (2**B - 3**P) % q == 0
    assert signed_cycle(q,n) == (2*P, 2*B, 2, 1, 4*B)
    return n,q


def main():
    values = [local_bound(m) for m in range(3, 24, 2)]
    assert values == [4,5,6,7,9,9,8,9,10,7,10]
    print("L(m) for odd m from 3 through 23", values)
    for q,x in [(295,797),(139,-2647),(233,1015),(269,223),
                (893,715),(13,179),(139,-14797),(233,647)]:
        print("q, x numerator, p, A, g, h, pD", q, x, *signed_cycle(q,x))
    assert list(map(len, BLOCKS.values())) == [3,6]
    count = slopes = 0
    for P in range(25, 401):
        for B in range(19*P//12+1, (27*P+16)//17):
            if gcd(B,P) > 1 or 2**B < 3**P:
                continue
            starts = {construct(P,B,j) for j in range(3)}
            assert len(starts) == 3
            slopes += 1
            count += len(starts)
    print("Reduced slopes and primitive rational constructions", slopes, count)


if __name__ == "__main__":
    main()
