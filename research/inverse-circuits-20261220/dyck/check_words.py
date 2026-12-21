"""Independent checks for the Catalan, Fourier and gap-count identities."""
from collections import Counter
from fractions import Fraction
from math import comb, pi, sin, tan

def step(z, sign=1):
    return (3*z+sign)//2 if z % 2 else z//2


def residue(word):
    n = 1 << len(word)
    j = 0
    v = 0
    for i, odd in enumerate(word):
        if odd:
            j += 1
            v -= (1 << i)*pow(3, -j, n)
    return v % n


def direct(t, sign):
    # Read launches in increasing order. Use their actual parity up to t.
    result = set()
    for x in range(1, 1 << t):
        z = x
        level = 0
        word = []
        for i in range(t):
            odd = z & 1
            word.append(odd)
            level += 2*odd - 1
            z = step(z, sign)
            if level == 1:
                if i+1 == t:
                    assert (sign*residue(word)) % (1 << t) == x
                    result.add(x)
                break
    return result


def kernel(l, n, x):
    u = pi*x/n
    return pi/n*(1/tan(u)-sin(2*l*u)/(2*l*sin(u)**2))


def run(t):
    n = 2**t
    q = (t+1)//2
    plus, minus = direct(t, 1), direct(t, -1)
    assert {n-x for x in plus} == minus
    assert len(plus)*t == comb(t, q)
    if t <= 9:
        for x in plus:
            for l in (3**q, n):
                a = 2*pi/n*sum((1-j/l)*sin(2*pi*j*x/n) for j in range(1, l))
                assert abs(kernel(l, n, x)-a) < 1e-9
    return (len(plus), sum(2**80//x for x in plus), sum(2**80//x for x in minus))


def gap_check():
    comparisons = 0
    for source in range(3, 2000):
        x = source
        score = peak = 0
        positions = []
        for t in range(1, 50):
            if x & 1:
                positions.append(t-1)
            x = step(x)
            if x <= 2:
                break
            j = len(positions)
            score = 11*t-20*j
            if j and x & 1:
                gaps = [u-v for u, v in zip(positions[1:]+[t], positions)]
                valid = all(11*sum(gaps[-i:]) > 20*i for i in range(1, j+1))
                assert valid == (score > peak)
                if valid:
                    p = Fraction(11, 21)
                    row = (2*p)**j * (2*(1-p))**(t-j) * Fraction(3**j, 2**t)
                    product = (1-p)**positions[0]
                    for length in gaps:
                        product *= 3*p*(1-p)**(length-1)
                    assert row == product
                    comparisons += 1
            peak = max(peak, score)
    return comparisons


if __name__ == "__main__":
    for t in range(3, 18, 2):
        print(t, *run(t))
    print("gap cone and weight checks", gap_check())
