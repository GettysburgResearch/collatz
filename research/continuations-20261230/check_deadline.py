"""Small exact tests for the elementary one-deadline argument."""
from itertools import combinations
from math import comb


def require(b):
    if not b:
        raise AssertionError


def step(x):
    return (3*x + 1)//2 if x % 2 else x//2


def endpoint(x, k):
    q = 0
    for _ in range(k):
        q += x % 2
        x = step(x)
    return q, x


def hits(x, t):
    for _ in range(t + 1):
        if x == 1:
            return True
        x = step(x)
    return False


def automaton_test(max_l=14, excess=8):
    # Enumerate the displayed sparse equations, without using a Collatz
    # simulation to generate the left side of the comparison.
    total = 0
    for L in range(max_l + 1):
        P = 1 << L
        success = set()
        for d in range(excess + 1):
            t = L+d
            for q in range(t+1):
                if 3**q > (1 << d):
                    break
                total += comb(t, q)
                for bits in combinations(range(t), q):
                    v = (1 << t) - sum(3**(q-i-1) << b for i, b in enumerate(bits))
                    x, rem = divmod(v, 3**q)
                    if not rem and P <= x < 2*P:
                        success.add(x)
            truth = {x for x in range(P, 2*P) if hits(x, t)}
            require(truth == success)
    return total


def tie_test():
    # Exceptional tie, and reversal in each of finitely many actual lifts.
    for n in range(64):
        x = 16*n+12
        a, u = endpoint(x, 4)
        b, v = endpoint(3*x+1, 4)
        require(a == b+1 and u == v+1)
        y = 64*n+48
        a, u = endpoint(y, 6)
        b, v = endpoint(y+1, 6)
        require(a == b == 2 and u == v+1)
    tested = 0
    for s in range(1, 33):
        e = ((3**s-1) & -(3**s-1)).bit_length()-1
        for c in range(-256, 257):
            d = c
            for _ in range(e):
                if d & 1:
                    break
                if d % (1 << (e+1)) == 0:
                    d = (3*d+1-3**s)//2
                else:
                    d //= 2
            require(d & 1)
            tested += 1
    return tested


def margin_test():
    tested = 0
    # Select the exponent using the two independent congruences. The
    # test of the lower bound uses integer arithmetic, no floating logs.
    for a in range(1, 5):
        modulus = 3**a
        period = 2*3**(a-1)
        for i in range(period):
            u = pow(2, i, modulus)
            for j in range(5, 12):
                ell = i+period*((2**j-i+period-1)//period)
                target = -5 if i & 1 else -7
                for _ in range(1 << (j-2)):
                    if (pow(3, ell, 2**j)-target) % 2**j == 0:
                        break
                    ell += period
                else:
                    raise AssertionError
                require(ell >= 1 << j and pow(2, ell, modulus) == u)
                q, val = endpoint(3**ell-1, j)
                require(q >= j-3 and (val << j) >= (3**ell-1)*3**q)
                tested += 1
    return tested


if __name__ == "__main__":
    print("sparse equations tested:", automaton_test())
    print("level and offset pairs:", tie_test())
    print("simultaneous exponent classes:", margin_test())
