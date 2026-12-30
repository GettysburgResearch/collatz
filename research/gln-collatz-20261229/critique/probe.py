"""Optional finite probes in Routes.md. Python 3.10+, no packages."""
from fractions import Fraction
from math import log2


def column(level):
    """Exact unnormalized column in the two-lift basis of Inverse.md."""
    q = 1 << level
    half = q//2
    x = [0]*q
    x[1], x[1+half] = 1, -1
    for i in reversed(range(2, level)):
        shift = 1 << i
        out = [0]*q
        for start in (1, 5):
            j, h = start, 0
            # Solve out[U(j)] + out[j] = 2*x[U(j)] on half an orbit
            # with opposite values after the half turn.
            for _ in range(q//8):
                h = x[j]-h
                j = (3*j+shift)%q
            assert j == start+half
            j = start
            for k in range(q//8):
                h = 2*x[j]+h if not k else 2*x[j]-h
                out[j] = h
                out[j ^ half] = -h
                j = (3*j+shift)%q
        for j in range(1, q, 2):
            a = (3*j+shift)%q
            assert out[j]+out[a] == 2*x[a]
        x = out
    return Fraction(sum(map(abs, x)), 2**(level-1))


def biased(level):
    """Bernoulli(.63) parities. Apply Omega then the normalized P_i."""
    q = 1 << level
    w = [63**j*37**(level-j) for j in range(level+1)]
    x = [0]*q
    for v in range(q):
        y, grade = v, 0
        for _ in range(level):
            if y & 1:
                grade += 1
                y = 3*y+1
            y //= 2
        x[(v if v & 1 else 3*v+1)%q] += w[grade]
    for i in range(1, level):
        out = x.copy()
        for v in range(1, q, 2):
            out[(3*v+(1 << i)) % q] += x[v]
        x = out
    total = 100**level * (q//2)
    assert sum(x) == total
    return Fraction(sum(abs(x[v]-x[v+q//2]) for v in range(q//2)), total)


def negative():
    rows = []
    for x in (-1, -2, -8, -116, -78848):
        u, r = x, 0
        for _ in range(100):
            if u == -1:
                break
            if u & 1:
                u = 3*u+1
            else:
                r += 1
            u //= 2
        assert u == -1
        for previous, trits in rows:
            assert (x-previous) % 3**trits == 0
        rows.append((x, r))
    outputs = [(119-2*x)//3**r for x, r in rows[:3]]
    assert outputs == [121, 41, 5]
    print("negative chain", rows, "first three outputs", outputs)


def array(depth=9):
    # Unnormalized parity law from weights 3,2.  Divide by 5^level.
    last = [1]
    for level in range(1, depth+1):
        size, half = 2**level, 2**(level-1)
        grades = []
        for x in range(size):
            y, grade = x, 0
            for _ in range(level):
                if y & 1:
                    grade += 1
                    y = 3*y+1
                y //= 2
            grades.append(grade)
        mass = [3**g * 2**(level-g) for g in grades]
        out = [0]*size
        for x, g in enumerate(grades):
            for y, value in enumerate(mass):
                out[(3**g*(y-x))%size] += value
        assert sum(out) == size * 5**level
        for a in range(half):
            assert out[2*a] == 5*last[a]
            assert out[a]+out[a+half] == 5*(last[a]+last[a*pow(3,-1,half)%half])
        last = out
    print("two refinement formulas through", depth)


if __name__ == "__main__":
    negative()
    array()
    for level in (8, 12, 16, 18):
        print("column log", level, log2(column(level)), flush=True)
    for level in (8, 12, 16, 20):
        print("biased lift difference", level, float(biased(level)), flush=True)
