"""Exact finite checks for ESCAPE, ANCHOR and FIXED. Python 3.11+, no imports.

This compares the ternary recursion to inverses at genuine large binary
lifts. It does not assume that any positive escaping start exists.
"""


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def path(x, n):
    yield x, 0
    q = 0
    for _ in range(n):
        q += x & 1
        x = step(x)
        yield x, q


def small():
    dates = [next(i for i, (y, _) in enumerate(path(x, 70)) if y == 1)
             for x in range(1, 32)]
    assert max(dates) == 70
    print("positive launches through 31, maximum hit date", max(dates))


def physical(m, v, t, h):
    """Use integer inverse paths only, carrying the excess above the real mark."""
    x = m + (v << t)
    plain = False
    affine = False
    marks = set()
    cycling = False
    for i, ((y, q), (Y, Q)) in enumerate(zip(path(m, t), path(x, t))):
        assert q == Q and Y-y == (v << (t-i))*3**q
        cycling |= y in marks
        marks.add(y)
        if i != t and (cycling or affine):
            continue
        todo = [(Y, Y-y, 1, 0, not cycling and not affine)]
        while todo:
            a, sub, den, d, live = todo.pop()
            if i == t and a < x:
                plain = True
            if live:
                projected = a*den-sub
                if projected < m*den:
                    affine = True
                    live = False
                elif d and any(projected == z*den for z in marks):
                    live = False
            if d == h or (not live and (i < t or plain)):
                continue
            todo.append((2*a, 2*sub, den, d+1, live))
            if a % 3 == 2:
                todo.append(((2*a-1)//3, 2*sub, 3*den, d+1, live))
    return plain, affine


def tape(m, r, t, h):
    """Use a ternary residue r of the launch. Inverse eligibility depends
    only on this residue modulo 3**h, with no large binary lift supplied.
    """
    plain = False
    affine = False
    marks = set()
    cycling = False
    mod = 3**h
    for i, (y, q) in enumerate(path(m, t)):
        cycling |= y in marks
        marks.add(y)
        if i != t and (cycling or affine):
            continue
        u = (y + (r-m)*3**q*pow(2, -i, mod)) % mod
        todo = [(u, y, 1, 0, not cycling and not affine)]
        while todo:
            b, num, den, d, live = todo.pop()
            if i == t:
                # Inverse start = num/den + 2**(d-i)*3**q/den*(X-m).
                lhs, rhs = 2**d * 3**q, 2**i * den
                if lhs < rhs or (lhs == rhs and num < m*den):
                    plain = True
            if live:
                if num < m*den:
                    affine = True
                    live = False
                elif d and num % den == 0 and num//den in marks:
                    live = False
            if d == h or (not live and (i < t or plain)):
                continue
            todo.append((2*b, 2*num, den, d+1, live))
            if b % 3 == 2:
                todo.append(((2*b-1)//3, 2*num-den, 3*den, d+1, live))
    return plain, affine


def comparison():
    counts = [[0, 0], [0, 0]]
    for m in (32, 33, 41, 47, 63, 127, 159, 255, 447, 703, 1023):
        for t in (4, 7, 10):
            h = 2*t
            for v in range(2**(20*t), 2**(20*t)+128):
                r = (m + (v << t)) % 3**h
                a, b = tape(m, r, t, h)
                assert (a, b) == physical(m, v, t, h)
                if r % 3 == 2:
                    assert a and b
                counts[a][b] += 1
    assert counts[0][0] and counts[1][1]
    print("pairs by ordinary loss then affine hit", counts)


def multiplicity():
    """Check the at-most-two mark assertion including a periodic tail."""
    checked = 0
    maximum = 0
    for m in range(32, 256):
        marks = {}
        for i, (y, _) in enumerate(path(m, 200)):
            if y in marks:
                break
            marks[y] = i
        for a in range(1, 256):
            seen = set()
            earliest = len(marks)
            count = 0
            for z, _ in path(a, 200):
                if z in seen:
                    break
                seen.add(z)
                if z in marks and marks[z] < earliest:
                    count += 1
                    earliest = marks[z]
            assert count <= 2
            maximum = max(maximum, count)
            checked += 1
    print("mark pairs checked, maximum records", checked, maximum)


if __name__ == "__main__":
    assert __debug__
    small()
    comparison()
    multiplicity()
