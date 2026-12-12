"""Finite reflection and 3x-1 first arrivals in the clock counting evens."""
from collections import defaultdict


def step(a, x):
    return (3*x+a)//2 if x % 2 else x//2


def run(a, n, x):
    k = 0
    for _ in range(n):
        k += int(x % 2 == 0)
        x = step(a, x)
    return x, k


def inverse(a, n, y):
    result = {y: 0}
    for _ in range(n):
        previous = {}
        for z, k in result.items():
            previous[2*z] = k + 1
            if (2*z-a) % 3 == 0:
                previous[(2*z-a)//3] = k
        result = previous
    return result


def shells(limit):
    yield {1}
    layer = {1}
    for _ in range(limit):
        new = set()
        for x in layer:
            u = 2*x
            while True:
                assert u > 1 and u not in new
                new.add(u)
                if (2*u+1) % 3:
                    break
                u = (2*u+1)//3
        layer = new
        yield new


def reflected_checks():
    checked = 0
    for a in (1, 3, 5, 7, 11):
        for n in range(16):
            for b in (1+a//2**n, 13+a):
                x = 2**n*b-a
                target = 3**n*b-a
                assert run(a, n, x) == (target, 0)
                originals = inverse(a, n, target)
                reflected = inverse(-a, n, a)
                assert originals == {3**k*(x+a)-u: k
                                     for u, k in reflected.items()}
                for u, k in reflected.items():
                    assert a <= u <= 2**k*a
                    checked += 1
    return checked


def timing_checks():
    by_grade = list(shells(22))
    for k, layer in enumerate(by_grade):
        for u in layer:
            assert 1 <= u <= 2**k
            assert run(-1, 4*k, u) == (1, k)
    for n in range(17):
        dated = defaultdict(set)
        for u, k in inverse(-1, n, 1).items():
            dated[k].add(u)
        for k in range(n//4+1):
            assert dated[k] == by_grade[k]
    return [len(layer) for layer in by_grade]


if __name__ == "__main__":
    print("matched signed predecessors", reflected_checks())
    print("first-hit sizes at even counts 0 through 22", timing_checks())
