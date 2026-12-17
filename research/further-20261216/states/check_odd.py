"""Exact integer verifier for ODD.md. No linear-programming library required."""
from itertools import combinations, product
from pathlib import Path
import json

Z = (0, 0, 0, 0)
I = range(4)


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def atoms(c):
    """The first three characters are 1, 2, or x (a different field element)."""
    cap = 4 if c == "111" else 3
    for a in product(range(2 * cap + 2), repeat=4):
        n = sum(a)
        if n > 2 * cap + 1 or n <= 1:
            continue
        if n <= cap:
            if max(a) == n:
                continue
            if a[3] == n - 1 and n <= 3:
                # A single earlier occurrence must have coefficient n - 1.
                j = next(i for i in range(3) if a[i])
                if c[j] != str(n - 1):
                    continue
            if not any(a[i] and c[i] == "x" for i in range(3)):
                b = tuple(int(u) for u in c.replace("x", "0")) + (-1,)
                if dot(a, b) not in (0, 5):
                    continue
        yield a


def column(c, d, m):
    """Coefficients of all rows in one column. A list denotes a disjunction."""
    rows = {}
    for i in I:
        rows[f"F{i}"] = [m[i] - d[i]]
        gap = d[i] - (d[i - 1] if i else 0)
        rows[f"E{i}"] = [5 * (d[i] - m[i]) - 2 * gap]
        rows[f"O{i}"] = [200 * d[i] - 317 * m[i]]
    for i, j in combinations(I, 2):
        q = min(d[i], d[j])
        g = d[j] - d[i]
        e = d[j] - m[j]
        rows[f"D{i}{j}"] = [200 * g - 317 * (m[j] - m[i])]
        rows[f"C{i}{j}"] = [317 * e - 117 * g, 200 * e - 117 * (g - m[i] - q)]
        rows[f"Q{i}{j}"] = [q - d[j] + m[i]]
        for u, v in ((2, 1), (3, 1), (3, 2)):
            rows[f"P{i}{j}{u}{v}"] = [
                q - h + l for h in (u * d[i], v * d[j]) for l in (u * m[i], v * m[j])
            ]
    for v in product((-1, 0, 1), repeat=4):
        if v == Z:
            continue
        j = next(i for i in I if v[i])
        if v[j] == 1:
            name = "W" + "".join("-0+"[t + 1] for t in v)
            rows[name] = [m[j] - int(dot(v, d) != 0)]
    if "x" not in c and c.count("1") >= 2:
        b = tuple(map(int, c)) + (-1,)
        rows["H"] = [5 * m[0] - max(s * dot(b, d), 0) for s in (1, -1)]
    return rows


def columns(c):
    for d in atoms(c):
        yield column(c, d, Z), d[3]
    for i in I:
        yield column(c, Z, tuple(int(i == j) for j in I)), 0


def verify(cols, proof, choices):
    if isinstance(proof, list):
        name, branches = proof
        assert name not in choices
        assert len(branches) == len(cols[0][0][name]) > 1
        return sum(verify(cols, q, {**choices, name: k}) for k, q in enumerate(branches))
    for name, weight in proof.items():
        assert type(weight) is int and weight > 0
        assert name in choices or len(cols[0][0][name]) == 1
    for rows, target in cols:
        s = sum(w * rows[n][choices.get(n, 0)] for n, w in proof.items())
        assert s >= target
    return 1


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    certificates = json.loads(Path(__file__).with_name("odd_weights.json").read_text())
    leaves = 0
    for chars in product("12x", repeat=3):
        c = "".join(chars)
        leaves += verify(list(columns(c)), certificates[c], {})
    print(f"Verified 27 coefficient cases and {leaves} nonnegative integer row sums.")
