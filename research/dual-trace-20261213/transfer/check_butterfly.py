"""Integer checks for BUTTERFLY, including nonzero lattice translates."""


def check(ok):
    if not ok:
        raise ArithmeticError("two-step Fourier check failed")


def grid_test(M, B, t, m):
    # beta=B/4, eta=h/R, xi=x/(4*M*R), r=r0/(4*M).
    R = 3**m
    N = 2**t
    L = 4*M*N
    inv = pow(N, -1, R)
    seen = {}
    small = 0
    for h in range(R):
        if m and h % 3 == 0:
            continue
        u = h*inv % R
        # M*(xi-eta)=j+B/4. Only |4*M*R*xi|<L/4 is needed.
        root = -(B*R+4*M*h)//(4*R)
        radius = L//(16*R)+3
        for j in range(root-radius, root+radius+1):
            x = (4*j+B)*R+4*M*h
            if abs(x) < 4*M:
                small += 1
            if not (L <= 8*abs(x) and 4*abs(x) < L):
                continue
            r0, rem = divmod(x-L*u, R)
            r0 %= L
            check(rem == 0 and r0 % 4 == B)
            check(r0 not in seen)
            seen[r0] = (x, h)
            check((r0*R-x) % L == 0)
            # 3^m times the phase is away from 0 and the half-integer.
            turns = (r0*R) % L
            check(8*min(turns, L-turns) >= L)
            check(4*abs(2*turns-L) >= L)
    check(small <= 2*(M+3))
    return len(seen)


def words(n):
    # Evaluate each word directly in the outermost-first convention.
    out = []
    for w in range(2**n):
        q = c = 0
        for i in range(n):
            if w >> i & 1:
                c += 3**q * 2**(n-1-i)
                q += 1
        out.append((q, c))
    return out


def add(poly, m, q, j, weight):
    # Work in Z[Z]/(Z^m+1), grade by grade.
    j %= 2*m
    if j >= m:
        weight = -weight
        j -= m
    poly[q, j] = poly.get((q, j), 0) + weight


def identities(t):
    # r=b/4, Z a primitive root of order 4*2^t.
    m = 2**(t+1)
    top, prev = words(t), words(t-1)
    for b in range(2*m):
        plus, minus, shared = {}, {}, {}
        for q, c in top:
            add(plus, m, q, c*b, 1)
            add(plus, m, q, c*(b+m), 1)
            add(minus, m, q, c*b, 1)
            add(minus, m, q, c*(b+m), -1)
        for q, c in prev:
            add(plus, m, q, 2*c*b, -2)
            add(minus, m, q+1, 2*c*b+b*3**q, -2)
            # a_j-a'_j=z_j²(a_{j-1}+a'_{j-1}).
            add(shared, m, q, 2*c*b, 1)
            add(shared, m, q, 2*c*(b+m//2), -1)
            add(shared, m, q+1, 2*c*b+2*b*3**q, -1)
            add(shared, m, q+1, 2*c*(b+m//2)+2*b*3**q, -1)
        check(not any(plus.values()))
        check(not any(minus.values()))
        check(not any(shared.values()))


if __name__ == "__main__":
    for t in range(2, 9):
        identities(t)
    checks = sum(grid_test(M, B, t, m)
                 for M in (1, 2, 3, 5, 12) for B in range(4)
                 for t in range(3, 10) for m in range(8))
    print(f"Exact two-step identities through depth 8, {checks} lattice points.")
