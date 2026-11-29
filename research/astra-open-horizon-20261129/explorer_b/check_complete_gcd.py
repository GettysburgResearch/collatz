"""Check the complete gcd distribution and Möbius inversion on relation rows."""
from collections import Counter
from itertools import combinations
from math import gcd


def divisors(n):
    small, large = [], []
    i = 1
    while i*i <= n:
        if n % i == 0:
            small.append(i)
            if i*i != n:
                large.append(n//i)
        i += 1
    return small+large[::-1]


def phi(n):
    ans, rest, p = n, n, 2
    while p*p <= rest:
        if rest % p == 0:
            ans -= ans//p
            while rest % p == 0:
                rest //= p
        p += 1
    return ans - ans//rest if rest > 1 else ans


def main():
    rows = words = tests = 0
    for n in range(2, 17):
        for k in range(1, n):
            d = 2**n-3**k
            if d <= 0:
                continue
            nums = [sum(2**j*3**(k-1-i) for i, j in enumerate(ones))
                    for ones in combinations(range(n), k)]
            assert len(set(nums)) == len(nums)
            ds = divisors(d)
            actual = Counter(gcd(v, d) for v in nums)
            uniform = {v: phi(d//v) for v in ds}
            assert sum(uniform.values()) == d
            counts = {v: sum(number for z, number in actual.items() if z % v == 0) for v in ds}
            assert all(sum(num for z, num in uniform.items() if z % v == 0) == d//v for v in ds)
            for target in ds:
                # Invert the bounded test f(z) = 1[z=target].
                coeff = {}
                for v in ds:
                    coeff[v] = int(v == target) - sum(c for z, c in coeff.items() if v % z == 0)
                assert sum(c*counts[v] for v,c in coeff.items()) == actual[target]
                assert sum(c*(d//v) for v,c in coeff.items()) == uniform[target]
                tests += 1
            rows += 1
            words += len(nums)
    print(f"{rows} positive relation rows, {words} numerators, {tests} exact gcd atom inversions")


if __name__ == "__main__":
    main()
