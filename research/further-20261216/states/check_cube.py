"""Integer verifier for CUBE.md. Keep check_odd.py in the same directory."""
from itertools import product
from pathlib import Path
import json

from check_odd import I, Z, column, dot


def small_atoms(b):
    for a in product(range(4), repeat=4):
        if 2 <= sum(a) <= 3 and dot(a, b) % 3 == 0:
            yield a


def series_rows(d, m, a):
    """Additional rows for the +++ case when labels 1,2,3 are active."""
    u = int(sum(a) == 3 and a[3] == 0)
    v = int(a[3] == 3)
    rows = {}
    rows["R"] = [m[2] - 3*v - a[1]]
    rows["N"] = [m[2] - 3*d[0], 9*m[0] - a[2], 2*m[1] - a[2]]
    rows["J"] = [m[2] - 3*d[0], 9*m[0] - a[2], 3*m[1] - a[2],
                 2*m[1] - 3*v, 2*m[1] - 3*u - a[1]]
    rows["L"] = [m[3] - 2*a[1], 3*m[1] - 2*a[1],
                 9*m[0] - 2*a[1], 6*m[0] - a[2]]
    rows["Z"] = [m[3] - 2*a[1], 3*m[1] - 3*v, 9*m[0] - 3*v,
                 3*m[1] - 3*u - a[2], 9*m[0] - 3*u - a[2], 2*m[1] - a[2]]

    # The two support gaps in row B.
    lo = [3*m[1], m[1] + m[2]]
    early = [3*v, 3*u + 6*d[0], 3*u + a[2]]
    late = [3*u + 9*d[0], 3*u + 3*d[0] + a[2]]
    hi = [4*m[1], 2*m[1] + m[2], 2*m[2], m[3]]
    rows["B"] = ([9*m[0] - a[1], 2*m[1] - a[1]]
                 + [x - y for x in lo for y in early]
                 + [x - y for x in hi for y in late]
                 + [m[3] - 2*a[2]])
    return rows


def cube_columns(c, mask):
    b = tuple(1 if x == "+" else -1 for x in c) + (-1,)
    active = [i for i in I if mask & (1 << i)]
    keys = [(d, Z) for d in small_atoms(b)]
    keys.extend((Z, tuple(int(i == j) for j in I)) for i in I)
    for d, m in keys:
        rows = column("xxx", d, m)
        for i in I:
            rows[f"S{i}"] = [(d[i - 1] if i else 0) - d[i]]
        a = d if all(i in active or d[i] == 0 for i in I) else Z
        for i in active:
            rows[f"A{i}"] = [m[i] - a[i]]
        rows["K"] = [3*m[0] - a[active[0]]]
        if mask == 14 and c == "+++":
            q = min(d[2], d[3])
            w = 2*q - d[2] - (d[2] - m[2])
            rows["G"] = [m[3] - 2*m[2]] + [
                w - h + l for h in (2*d[2], d[3]) for l in (m[3], 3*m[2])
            ]
            rows.update(series_rows(d, m, a))
        yield rows


def verify(cols, proof, choices):
    if isinstance(proof, list):
        name, branches = proof
        assert name not in choices
        assert len(branches) == len(cols[0][name]) > 1
        return sum(verify(cols, q, {**choices, name: k}) for k, q in enumerate(branches))
    for name, weight in proof.items():
        assert type(weight) is int and weight > 0
        assert name in choices or len(cols[0][name]) == 1
    assert any(name.startswith("S") for name in proof)
    for rows in cols:
        assert sum(w * rows[n][choices.get(n, 0)] for n, w in proof.items()) >= 0
    return 1


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    certificates = json.loads(Path(__file__).with_name("cube_weights.json").read_text())
    leaves = 0
    cases = 0
    for chars in product("+-", repeat=3):
        c = "".join(chars)
        for mask in range(2, 16, 2):
            proof = certificates[c][str(mask)]
            leaves += verify(list(cube_columns(c, mask)), proof, {})
            cases += 1
    print(f"Verified {cases} cases and {leaves} nonnegative integer row sums.")
