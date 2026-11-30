"""Check time-shifted edge factors and truncate at actual same-clock mergers."""

from functools import cache


def require(test, label):
    if not test:
        raise ArithmeticError(label)


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


@cache
def word(n):
    if n == 1:
        return ()
    return (n % 2,) + word(step(n))


def schedule(date):
    # A compactly supported integral triangle with discrete Lipschitz bound one.
    return max(0, 31 - abs(45 - date))


def phase(bits, j):
    return sum(schedule(j + i) * (2 * bit - 1) for i, bit in enumerate(bits))


def run():
    edges = merged = 0
    max_distance = 0
    for n in range(2, 2050):
        a = word(n)
        for j in (0, 5, 37, 82):
            require(phase(a, j) == schedule(j) * (2 * (n % 2) - 1)
                    + phase(word(step(n)), j + 1), 'dated first edge')
            edges += 1
        for gap in (1, 3, 7, 13):
            m = n + gap
            b = word(m)
            x, y, delta = n, m, 0
            for t in range(min(len(a), len(b)) + 1):
                if x == y and delta == 0:
                    require(a[t:] == b[t:], 'common true suffix')
                    for j in (0, 5, 37):
                        exact = phase(a, j) - phase(b, j)
                        require(exact == 2 * sum(
                            (schedule(j + i) - schedule(j)) * (a[i] - b[i])
                            for i in range(t)), 'frozen grade cancellation')
                        require(abs(exact) <= t * (t - 1), 'Lipschitz prefix error')
                    merged += 1
                    max_distance = max(max_distance, t)
                    break
                if t < min(len(a), len(b)):
                    delta += a[t] - b[t]
                    x, y = step(x), step(y)
    print(f'dated first-edge identities: {edges}')
    print(f'counted pairs merged before first minima: {merged}')
    print(f'largest checked first-merger raw date: {max_distance}')


if __name__ == '__main__':
    run()
