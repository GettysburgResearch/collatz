"""Finite integer certificate used for the right endpoint in PINCH.md."""

from fractions import Fraction


def verify():
    a, b = 17, 25
    length, cutoff = 3**5, 25
    scale = b**cutoff
    rows = []
    for x in range(3*length):
        row = []
        for k in range(cutoff+1):
            y, leftover = divmod((x << (k+1))-1, 3)
            if leftover == 0:
                row.append((a**k * b**(cutoff-k), y % length))
        rows.append(row)

    def step(v):
        t = [sum(c*v[i] for c, i in row) for row in rows]
        return [min(t[x::length]) for x in range(length)]

    v = [int(x % 3 != 0) for x in range(length)]
    for _ in range(15):
        v = step(v)
    w = step(v)
    units = [x for x in range(length) if x % 3]
    for x in range(length):
        if x % 3 == 0:
            if v[x] != 0 or w[x] != 0:
                raise AssertionError("support outside the units")
        elif not (v[x] > 0 and 1000*w[x] >= 1002*scale*v[x]):
            raise AssertionError(("failed lower bound", x))
    rate = min(Fraction(w[x], scale*v[x]) for x in units)
    # Decimal shown only after the exact integer comparison.
    print("unit classes", len(units), "lifted unit classes", 3*len(units))
    print("minimum ratio rounded for display", round(float(rate), 9))


if __name__ == "__main__":
    verify()

