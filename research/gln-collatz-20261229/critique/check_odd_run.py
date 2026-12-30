"""Exact finite projections of the periodic signed example in Folding."""
from collections import Counter


def projection(bits, n):
    """Invert a length n parity word modulo 2^n."""
    modulus = 2**n
    inv3 = pow(3, -1, modulus)
    x = 0
    for e in reversed(bits):
        x = ((2*x-1)*inv3 if e else 2*x) % modulus
    return x


def run():
    periods = 0
    for n in range(2, 12):
        law = Counter()
        size = 2*n + 1
        for u in range(2**n):
            tail = [(u >> i) % 2 for i in range(n)]
            word = [1]*n + [0] + tail
            doubled = word*2
            for k in range(size):
                x = projection(doubled[k:k+n], n)
                law[x] += 1 - 2*tail[0]
            periods += 1
        for j in range(n, 1, -1):
            m = 2**j
            folded, lower = Counter(), Counter()
            for x, v in law.items():
                y = x if x % 2 else 3*x+1
                folded[y % m] += v
                folded[(3*y+2) % m] += v
                lower[x % (m//2)] += v
            assert sum(map(abs, folded.values())) == 2**(n+1)
            assert sum(map(abs, law.values())) == (j-1)*2**n + 2**(n+1-j)
            law = lower
    print(periods, "periodic words checked through N = 11")


if __name__ == "__main__":
    run()
