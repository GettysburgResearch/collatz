"""Integer proof for FOURTH.md. Keep check_odd.py and check_cube.py alongside."""
from itertools import product
from pathlib import Path
import json

from check_odd import I, Z, column, dot
from check_cube import verify


def cases():
    for signs in product("+-", repeat=3):
        c = "".join(signs)
        for k in ((1, 2, 3) if c == "+++" else (0,)):
            yield c, k


def atoms(b):
    for a in product(range(5), repeat=4):
        if sum(a) == 2 and dot(b, a) == 0:
            yield a
        if sum(a) == 4 and abs(dot(b, a)) == 4:
            yield a


def fourth_columns(c, k):
    b = tuple(1 if t == "+" else -1 for t in c) + (-1,)
    variables = [(a, Z) for a in atoms(b)]
    variables.extend((Z, tuple(int(i == j) for j in I)) for i in I)
    for d, m in variables:
        rows = column("xxx", d, m)
        for i in I:
            rows[f"S{i}"] = [(d[i - 1] if i else 0) - d[i]]
        if k == 1:
            rows["K"] = [4 * m[0] - d[1]]
        if k == 2:
            rows["A2"] = [m[2] - (d[2] if sum(d) == d[2] else 0)]
        if k == 3:
            rows["A3"] = [m[3] - (d[3] if d[0] == d[1] == 0 else 0)]
        yield rows


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    w = json.loads(Path(__file__).with_name("fourth_weights.json").read_text())
    leaves = 0
    count = 0
    for c, k in cases():
        leaves += verify(list(fourth_columns(c, k)), w[f"{c}:{k}"], {})
        count += 1
    print(f"Verified {count} cases and {leaves} nonnegative integer row sums.")
