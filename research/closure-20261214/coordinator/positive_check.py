"""Finite checks for POSITIVE.md. Python 3.10+."""
from affine_check import construct


def check_lifts():
    P = {1}
    tested = 0
    for j in range(1, 28):
        prev, P = P, set()
        for m in prev:
            y = 2*m
            P.add(y)
            while y % 3 == 1:
                y = (2*y+1)//3
                P.add(y)
        if j > 1:
            assert {x for x in prev if x + 2**(j-1) in P} == {2**(j-1)}
            tested += len(prev)
    print("Checked", tested, "first visits through 26 even departures.")


def rows():
    A = construct(6, "tree")
    specs = {
        50: {(38, 1, 1): 1, (10, 1, 3): 1, (2, 1, 6): -1},
        38: {},
        10: {(8, 1, 1): 1},
        8: {(14, 3, 1): 1, (4, 3, 3): 1},
        14: {},
        4: {(2, 1, 2): 1},
        2: {(2, 1, 1): 1},
    }
    for x, answers in specs.items():
        s = {}
        y, i = x, 0
        while y % 2 == 0:
            y = 3*y//2
            i += 1
            assert y <= 75
            for j in range(1, 7):
                for w, c in A[j].items():
                    d, r = divmod(y+w, 2**j)
                    if not r and not d % 2 and d % 3:
                        s[d, i, j] = c
        assert s == answers, (x, s)
    for h in range(1, 201):
        for t in (6, 12, 198):
            x = 50 + (t << (2*h+5))
            y, r = divmod(3*x + 2*53, 2**7)
            assert not r and y >= 3 and y % 6 == 2
            for _ in range(1, h):
                y, r = divmod(3*y+2, 4)
                assert not r and y >= 3 and y % 6 == 2
            assert y == 2 + t*3**h
    print("Verified seven signed rows and 600 lifted paths.")


if __name__ == "__main__":
    check_lifts()
    rows()
