"""Finite part of the signed potential certificate in First.md."""

import sys

from signed_potential import Potential, require


M, D = 195045, 117733
ANCHORS = {1188133: 26, 652933: 19}
LIMIT = 4203037


def step(x):
    return (3*x - D)//2 if x % 2 else x//2


def check_paths():
    # grade = 7 * length - 11 * multiplications
    for c in ANCHORS:
        y, grade = c, 0
        for _ in range(1000):
            grade += 7 - 11 * (y % 2)
            y = step(y)
            if y in ANCHORS:
                break
        require(y == c and grade == 0)

    x, grade = M, 0
    bits = []
    for j in range(42):
        if j == 20:
            old_state = x, grade
        if j == 0:  # no edit
            y, g = x, grade
        else:  # edit at date j+1
            y, g = 9*x - 4*D, grade - 22
        for _ in range(1000):
            if y in ANCHORS:
                break
            require(y > D)
            g += 7 - 11 * (y % 2)
            y = step(y)
        require(y in ANCHORS and g == -ANCHORS[y])

        bits.append(str(x % 2))
        grade += 7 - 11 * (x % 2)
        x = step(x)
    require((x, grade) == old_state)
    require("1"*10 not in "".join(bits + bits[20:]))
    print("Ordinary parities", "".join(bits[:20]), "".join(bits[20:]))

    require((D*2559 + M) % 8192 == 0)
    width, y = 8192*9, 9*2559+4
    for _ in range(13):
        require(width % 2 == 0)
        if y % 2:
            width, y = 3*width, 3*y+1
        width, y = width//2, y//2
    require((width, y) == (6561, 2050))


def check_potential():
    require((3*LIMIT - D)**7 >= 2**11 * LIMIT**7)
    # Ascending enumeration. A smaller value not in the table has
    # already been proved unable to reach either anchor.
    table = ANCHORS.copy()
    for x in range(D+1, LIMIT+1):
        y, g = x, 0
        seen = set()
        while y >= x and y not in table and y not in seen:
            require(len(seen) < 1000)
            seen.add(y)
            g += 7 - 11 * (y % 2)
            y = step(y)
        if y in table:
            w = g + table[y]
            require(w >= 0 and x**7 <= M**7 << w)
            table[x] = w
        else:
            require(y < x or y in seen)
    require(table[M] == 0)
    print("Checked through", LIMIT, "with", len(table), "states reaching anchors")


if __name__ == "__main__":
    check_paths()
    Potential(D, 7, 11, M, LIMIT, ANCHORS).check(12)
    if "--exhaustive" in sys.argv:
        check_potential()
