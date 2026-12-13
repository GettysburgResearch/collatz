"""Finite exact identities behind BURN and INTERIOR."""

from collections import Counter
from fractions import Fraction as F
from itertools import product

from check_jets import need, terms


def run(x, t):
    out = []
    for _ in range(t):
        e = x % 2
        out.append(e)
        x = (3**e * x + e) // 2
    return tuple(out), x


def prefix_crt(t, modulus):
    for word in product((0, 1), repeat=t):
        _, d = run_forced(word)
        grade = sum(word)
        inv = F(1 << t, 3**grade)
        step = 3**grade * modulus
        for a in range(modulus):
            xs = [x for x in range(1, 3 * (modulus << t) + 1)
                  if x % modulus == a and run(x, t)[0] == word]
            ys = [run(x, t)[1] for x in xs]
            need(len(ys) == 3 and d < ys[0] <= d + step)
            need(ys == [ys[0] + i * step for i in range(3)])
            need(all(y - x / inv == d for x, y in zip(xs, ys)))
    return (1 << t) * modulus


def run_forced(word):
    x = F(0)
    for e in word:
        x = (3**e * x + e) / 2
    return sum(word), x


def marked_split(z, n, cut):
    """Compare full marked cells with the last-boundary decomposition."""
    mask = {0, 1, n // 2, n - 2, n - 1}

    def label(x, k, disp, word):
        need(len(word) == n and sum(word) == k)
        return x % 9, k, disp, tuple(word[i] for i in sorted(mask))

    direct = Counter(label(x, k, b, run(x, n)[0])
                     for x, k, inv, b in terms(n, z))
    split = Counter()
    for s in range(cut + 1):
        for d in range(cut - s + 1, n - s + 1):
            t = n - s - d
            for y, v, c, b in terms(t, z):
                tail, end = run(y, t)
                need(end == z)
                for w, u, a, f in terms(d, y, primitive=True):
                    bridge, end = run(w, d)
                    need(end == y)
                    for x, j, r, e in terms(s, w):
                        first, end = run(x, s)
                        need(end == w)
                        disp = b + (f + e / a) / c
                        need(disp == z - x / (r * a * c))
                        split[label(x, j + u + v, disp, first + bridge + tail)] += 1
    need(split == direct)
    return sum(split.values())


if __name__ == "__main__":
    classes = sum(prefix_crt(t, m) for t in range(7) for m in (1, 3, 5, 9))
    splits = sum(marked_split(z, n, cut) for z in range(1, 10)
                 for n in range(4, 11) for cut in range(n))
    need(classes > 0 and splits > 0)
    print("Initial classes and exact marked splits", classes, splits)
