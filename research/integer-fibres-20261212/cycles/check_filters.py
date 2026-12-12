"""Finite checks for FILTERS.md. Python 3, no external dependencies."""


def require(condition):
    if not condition:
        raise ArithmeticError("failed integer identity")


def F(t):
    return (3 ** t).bit_length() - 1


def odd_chain(x, steps):
    values = [x]
    for _ in range(steps):
        y = 3 * x + 1
        x = y // (y & -y)
        values.append(x)
    return values


def fold(values):
    X = max(values)
    c, Y = [], []
    for x in values:
        v = 1
        while v * x < X:
            v *= 2
        require(X <= v * x < 2 * X)
        c.append(v)
        Y.append(v * x)
    B = [0]
    for i in range(len(values) - 1):
        num = 3 * Y[i] + c[i]
        q, r = divmod(num, Y[i+1])
        require(r == 0 and q in (2, 4))
        B.append(B[-1] + q.bit_length() - 1)
    return c, Y, B


def filter_checks():
    windows = 0
    steps = 42
    for seed in range(1, 129):
        x = (1 << 100) + 2 * ((seed * 475839571) ** 3 % (1 << 96)) + 1
        c, Y, B = fold(odd_chain(x, steps))

        def lift(i, k):
            delta = B[i+k] - B[i] - F(k)
            require(0 <= delta <= 2)
            return 1 << delta

        def Z(i, k):
            return Y[i+k] * lift(i, k)

        def U(i, k):
            return c[i+k] * lift(i, k)

        for i in range(steps):
            for k in range(steps-i):
                num = 3 * Z(i, k) + U(i, k)
                require(num == Z(i+1, k) << (B[i+1]-B[i]))
                require(num == Z(i, k+1) << (F(k+1)-F(k)))
        for L in (1, 5, 9, 17):
            mask = 1 | ((seed * 6435491) % (1 << L))
            active = [k for k in range(L) if (mask >> k) & 1]
            M = [sum(Z(i, k) for k in active) for i in range(steps-L+2)]
            V = [sum(U(i, k) for k in active) for i in range(steps-L+1)]
            for i in range(12):
                for a in range(7):
                    D = 0
                    for m in range(1, 8):
                        b = a + m
                        r = i + b - 1
                        D = 3*D + (V[r] << (B[r] - B[i+a]))
                        cuts = B[i+b] - B[i+a]
                        require(D + (3**m) * M[i+a] == M[i+b] << cuts)
                        trits, bits = 3**m, 2**F(m)
                        left = D * pow(-trits, -1, bits) % bits
                        right = D * pow(1 << cuts, -1, trits) % trits
                        require((lift(i, a)*(left-M[i+a])) % bits == 0)
                        require((lift(i, b)*(right-M[i+b])) % trits == 0)
                        windows += 1
    return windows


def lists(a, n):
    if a == n:
        yield ()
        return
    yield from lists(a+1, n)
    for b in range(a+1, n+1):
        m = b - a
        for modulus, e in ((3**m, F(b)), (2**F(m), F(a)+F(m))):
            for tail in lists(b, n):
                yield ((a, modulus, e),) + tail


def mixed_check(n):
    count, total = 0, 0
    for test in lists(0, n):
        count += 1
        sums = {0}
        for a, modulus, e in test:
            base = (3**a) << (F(n)-e)
            old = sums
            sums = {s + base*d for s in old for d in range(modulus)}
            require(len(sums) == len(old)*modulus)
        total += len(sums)
    return count, total


def recovery_check():
    count = 0
    for n in range(1, 10):
        for mask in range(1 << n):
            clocks = [1 + ((mask >> k) & 1) for k in range(n)]
            v0 = 1 << sum(clocks)
            for q in range(-5, 6):
                v = q*v0
                for a in clocks:
                    require((3*v) % (1 << a) == 0)
                    v = 3*v // (1 << a)
                require(v == (3**n)*q)
                require((abs(q*v0) < v0) == (q == 0))
                count += 1
    return count


if __name__ == "__main__":
    print("carry windows", filter_checks())
    print("tests and mixed frequencies", *mixed_check(6))
    print("homogeneous comparisons", recovery_check())
