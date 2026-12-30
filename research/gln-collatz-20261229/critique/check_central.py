"""Check the complete odd-gap dictionary in Central.md."""
from collections import Counter


def compositions(s):
    if not s:
        yield ()
        return
    for g in range(1, s+1):
        for more in compositions(s-g):
            yield (g,)+more


def forward(x, s):
    y = x
    chronological = []
    for _ in range(s):
        if y % 2:
            chronological.append(0)
            y = 3*y+1
        chronological[-1] += 1
        y //= 2
    return y, tuple(reversed(chronological))


def run(maximum=16):
    cases = Counter()
    for s in range(1, maximum+1):
        size = 1 << s
        exact = set()
        for gaps in compositions(s):
            n = len(gaps)
            p = 3**n
            b = 0
            r = s
            for j, g in enumerate(gaps):
                r -= g
                b += 3**j << r
            x = (size-b)*pow(p, -1, 2*size) % (2*size)
            assert x % 2 and x not in exact
            y, backward = forward(x, s)
            assert y % 2 and y*size == p*x+b and backward == gaps
            even, same = forward((x+size) % (2*size), s)
            assert even % 2 == 0 and same == gaps
            exact.add(x)
            cases[p*x <= size] += 1
            assert p*x <= size or p*x > 4*size
        assert exact == {x for x in range(1, 2*size, 2) if forward(x, s)[0] % 2}
    print("through length", maximum, "nominal <=1", cases[True], ">4", cases[False])


if __name__ == "__main__":
    run()
