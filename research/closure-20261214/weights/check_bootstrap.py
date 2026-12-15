"""Exact small instances of the identities in BOOTSTRAP."""

from fractions import Fraction as F
from itertools import product

from check_energy import residue
from check_packets import dyadic, intercept


def check_split(bits):
    x = residue(bits)
    n = len(bits)
    v = 2*(x % 11)-9
    for l in range(n+1):
        t = n-l
        pre, j = intercept(bits[:t][::-1])
        suf, q = intercept(bits[t:][::-1])
        # Graded packet with a suffix of length l.
        lhs = F(v*x, 2**n) % 1
        assert lhs == (dyadic(-v*pre/(3**j*2**l)) +
                       dyadic(-v*suf/3**(j+q))) % 1
        # Graded identity for f_p(3**k m) with a finite tail.
        full, _ = intercept(bits[::-1])
        for k in (-5, 0, 3):
            m = -7 if x % 2 else 5
            z = F(3)**k*m
            v0 = z*3**j
            # Here the outer t bits of the reversed series come
            # from a *separate* chronological prefix.
            joined, _ = intercept(bits[:t][::-1]+bits[t:][::-1])
            assert joined == pre + F(3**j, 2**t)*suf
            assert dyadic(-z*joined) == (
                dyadic(-v0*pre/3**j)+dyadic(-v0*suf/2**t)) % 1
            assert dyadic(-z*full) == (
                dyadic(-z*suf)+dyadic(-z*3**q*pre/2**l)) % 1


def square_cyclic(a):
    """Counts of sums modulo len(a) for two independent copies."""
    n = len(a)
    b = [0]*n
    for x, u in enumerate(a):
        for y, v in enumerate(a):
            b[(x+y) % n] += u*v
    return b


def check_collision(n):
    # Bias 1/3, weights scaled by 3**n. Fourth moments.
    size = 2**n
    words = [[0]*size for _ in range(n+1)]
    for bits in product(range(2), repeat=n):
        q = sum(bits)
        x = residue(bits)
        words[q][x] += 2**(n-q)
        check_split(bits)
    total = [sum(col) for col in zip(*words)]
    assert sum(total) == 3**n

    # Primitive transform fourth moment by orthogonality.
    def all_moment(a):
        return len(a)*sum(u*u for u in square_cyclic(a))

    def odd_moment(a):
        half = len(a)//2
        reduced = [a[i]+a[i+half] for i in range(half)]
        return all_moment(a)-all_moment(reduced)

    graded = sum(all_moment(a) for a in words)
    primitive = sum(odd_moment(a) for a in words)
    assert 0 <= primitive <= graded <= all_moment(total)
    # Independent count by differences of sources with prescribed grade.
    counts = [0]*size
    same_grade = 0
    for a in words:
        diff = [sum(u*a[(x-k) % size] for x, u in enumerate(a))
                for k in range(size)]
        same_grade += size*sum(u*u for u in diff)
        for k, u in enumerate(diff):
            counts[k] += u
    assert same_grade == graded <= size*sum(u*u for u in counts)


def main():
    for n in range(1, 8):
        check_collision(n)
    print("checked packet phases and graded fourth moments through 7 bits")


if __name__ == "__main__":
    main()

