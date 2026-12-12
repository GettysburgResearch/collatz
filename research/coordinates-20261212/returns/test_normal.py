"""Cross-check NORMAL.md §4 over integer trajectories."""

from itertools import product

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def compose(word):
    A = C = 0
    for a in word:
        C = 3*C + 2**A
        A += a
    return A, C


def realize(word):
    A, C = compose(word)
    q = 2**(A+1)
    x = (pow(3, -len(word), q) * (2**A - C)) % q + q
    states = [x]
    for a in word:
        x, u = divmod(3*x+1, 2**a)
        assert not u and x % 2
        states.append(x)
    return states


def trial(a, w, b, k, m):
    h, l, d = len(a), len(w), len(b)
    states = realize(a + w + b)
    z, x, y, z2 = states[0], states[h], states[h+l], states[-1]
    A, C = compose(a)
    E, F = compose(w)
    B, D = compose(b)
    assert k <= A and k+m <= A+E
    mod = 2**(k+m)
    U = (-pow(3, -h, mod)*C % mod) >> k
    V = (z >> k) % 2**m
    t = -pow(3, -l, 2**E)*F % 2**E
    assert x % 2**E == t
    move = pow(3, -h, 2**m) * 2**(A-k) * t
    assert V == (U + move) % 2**m
    mod = 3**(d+l)
    U = (pow(2, -B, mod)*D % mod) // 3**d
    V = (z2 // 3**d) % 3**l
    t = pow(2, -E, 3**l)*F % 3**l
    assert y % 3**l == t
    move = pow(2, -B, 3**l)*t
    assert V == (U + move) % 3**l


def main():
    runs = 0
    for word in product((1, 2, 4), repeat=8):
        a, w, b = word[:2], word[2:5], word[5:]
        for shift in (0, 1, sum(a)):
            trial(a, w, b, sum(a)-shift, sum(w)+shift)
            runs += 1
    print("Two-sided translations", runs)


if __name__ == "__main__":
    main()
