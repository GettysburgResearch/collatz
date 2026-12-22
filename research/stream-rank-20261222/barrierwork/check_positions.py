"""Finite checks for Positions.md. Python 3.10+, no third-party dependencies."""
from itertools import product

A, P = "100110", "11111000100110"


def rows(w, d):
    for _ in range(d):
        w = "".join(str((110 >> int(w[i:i+3], 2)) & 1) for i in range(len(w)-2))
    return w


def counts(w):
    return w.count("0"), w.count("1")


def det(a, b):
    return a[0]*b[1] - a[1]*b[0]


def check():
    for b in product("01", repeat=6):
        u = "".join(b)
        assert rows("0"+u, 3) == rows("1"+u, 3)
    for x, y in product((A, P), repeat=2):
        assert rows(x+y, 3) == (x+y)[1:-5]
    for c in "01":
        assert rows("110111"+c+"100010", 3) == "1011111"
    assert rows("011010", 1) == rows("010110", 1)
    assert (counts(A), counts(P), counts(A+P)) == ((3, 3), (6, 8), (9, 11))
    print("64 ignored inputs, four tile identities and both silent changes passed")
    for Z in (A, P):
        Y = A+P+Z
        H = Y*1000
        w = H+A+P+H
        v = H+P+A+H
        assert counts(w) == counts(v)
        j = len(H+A)+3
        assert w[j-6:j+7] == "1101111100010"
        t = w[:j]+"0"+w[j+1:]
        assert rows(t, 3) == rows(w, 3) == w[1:-5]
        u = w[:len(Y)-2]+"01"+w[len(Y):]
        assert u != w and counts(w) == counts(u)
        assert rows(u, 1) == rows(w, 1)
        a, b = counts(A+P), counts(Z)
        assert abs(det(a, b)) == 6
        for z in product(range(-40, 41), repeat=2):
            assert abs(det(a, z)) < 200*6 and abs(det(z, b)) < 200*6
        print("Macro length", len(w), "silent index", j, "counts", counts(w),
              "and 6561 perturbations passed")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions must be enabled")
    check()
