"""Replay positive witnesses for the ternary-cylinder and two-shadow theorems."""


def require(test, message):
    if not test:
        raise ValueError(message)


def T(x):
    return (3*x + 1)//2 if x % 2 else x//2


def iterate(x, n):
    for _ in range(n):
        x = T(x)
    return x


def cylinder(s, r, factor):
    q0 = r if r % 2 else r + 3**s
    k = s + 2
    z = (9*q0 + 1)//2
    gaps = []
    for i in range(k):
        for e in range(1, 5):
            a = (1 << e)*z-1
            if a % 3 == 0 and (i == k-1 or a % 9 != 0):
                gaps.append(e)
                z = a//3
                break
        else:
            raise ValueError("no unit-preserving ternary gap")
    E = sum(gaps)
    h = 1
    while 2*factor * (1 << (E+h)) > 3**(k+h):
        h += 1
    u = ((-1-z)*pow(2**E, -1, 3**h)) % 3**h
    residue = (q0 + 2*3**s*u) % 3**(s+h)
    return residue, s+h, gaps, h


def replay(q, gaps, h, factor):
    M = 3*q
    y = T(M)
    z = y
    for e in gaps:
        a = 2**e*z - 1
        require(a % 3 == 0, "nonintegral inverse")
        z = a//3
    require((z+1) % 3**h == 0, "missing terminal digits")
    w = 2**h*((z+1)//3**h)-1
    require(0 < factor*w < M, "missing strict smaller representative")
    require(iterate(w, sum(gaps)+h) == y, "ordinary path failed")


def v2(n):
    return (n & -n).bit_length()-1


def shadow(x):
    m = v2(x+1)
    b = 3**m*((x+1)//2**m)
    if b % 4 == 1:
        y = (x-1)//2
        require(iterate(x, m+2) == iterate(y, m+1), "lower shadow mismatch")
    else:
        y = 2*x+1
        require(iterate(x, m+2) == iterate(y, m+3), "upper shadow mismatch")
    return y


def two_shadow(M):
    D = 27*2187**14
    P = 32*2048**14
    require(2*P < D, "upper contraction")
    y = shadow(M)
    if y == 2*M+1:
        z = -21 + P*((y+17)//D)
        require(iterate(z, 159) == y, "upper ordinary path")
    else:
        w = -5 + 8*((y+5)//9)
        require(T(T(T(w))) == y, "lower ordinary path")
        z = shadow(w)
    require(0 < z < M and z % 3 == 0, "smaller multiple missing")
    return y == 2*M+1


def run():
    count = 0
    for s in range(7):
        for r in range(3**s):
            for factor in (2, 3, 23, 490):
                result, depth, gaps, h = cylinder(s, r, factor)
                require(result % 3**s == r, "incorrect base class")
                odd = result if result % 2 else result + 3**depth
                for q in (odd, odd+2*3**depth):
                    replay(q, gaps, h, factor)
                    count += 1
    M0 = 3**102
    outcomes = {two_shadow(j*M0-9) for j in range(2, 258, 2)}
    require(len(outcomes) == 2, "one shadow missing")
    print(f"{count} ordinary ternary path checks; 128 selected-class lifts spanning both exits.")


if __name__ == "__main__":
    run()
