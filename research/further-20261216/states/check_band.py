"""Exact replay for BAND.md. Keep check_odd.py and check_cube.py alongside."""
from itertools import combinations, combinations_with_replacement
from math import gcd
from pathlib import Path
import json

from check_odd import I, Z, column
from check_cube import verify


def cases():
    for mask in range(2, 16, 2):
        if mask == 8:
            yield mask, "early"
            yield mask, "late"
        elif mask < 8:
            yield mask, "impossible"
        else:
            for target in ("d0", "d1", "d2", "d1min", "loop", "q1", "q2"):
                yield mask, target


def characteristic_zero(d, m, q, mask, target):
    rows = column("xxx", d, m)
    for i in I:
        rows[f"S{i}"] = [(d[i-1] if i else 0)-d[i]]
    for i, j in combinations(I, 2):
        for k in range(1, 5):
            w = 2*q[i][j]+q[i][i]-2*d[i]+m[i]
            rows[f"G{i}{j}{k}"] = [m[j]-k*m[i]] + [
                w-h+l for h in (k*d[i], d[j]) for l in ((k+1)*m[i], m[j])
            ]
    if mask == 8:
        interval = (200, 300) if target == "early" else (300, 317)
        for i in I:
            rows[f"T{i}"] = [200*d[i]-interval[1]*m[i]]
            for j in range(i):
                rows[f"T{j}{i}"] = [200*(d[i]-d[j])-interval[1]*(m[i]-m[j])]
                rows[f"J{j}{i}"] = [
                    z*(d[i]-m[i])+(317-z)*(m[j]+q[j][i])-117*(d[i]-d[j])
                    for z in interval
                ]
    if mask > 8:
        rows["test"] = [{
            "d0": d[3]-4*d[0], "d1": d[3]-2*d[1], "d2": 8*d[2]-d[3],
            "d1min": 12*d[1]-d[3], "loop": 8*q[3][3]-d[3],
            "q1": 4*q[1][3]-d[1], "q2": 3*q[2][3]-d[2],
        }[target]]
    return rows


def residue_rows(d, m, q, active, r, s, y):
    # r and s are twice the orders and degrees of the residue square roots.
    rows = {"first": [2*m[0]-r[active[0]]]}
    for i in active:
        rows[f"min{i}"] = [m[i]-r[i]]
        rows[f"max{i}"] = [r[i]-s[i]]
        for e, p in enumerate((r[i], s[i])):
            rows[f"Y{i}{e}0"] = [p-2*d[0], 4*m[0]-p, 2*m[1]-p]
    for mask in range(16):
        if not (mask >> active[0]) & 1 or any(mask >> i & 1 for i in I if i not in active):
            continue
        rows[f"height{mask}"] = [
            r[active[0]]-2*sum(y[i][j] for i, j in combinations_with_replacement(active, 2)
                              if (mask >> i & 1) == (mask >> j & 1) == side)
            for side in (0, 1)
        ]
    for i, j in combinations(active, 2):
        w = y[i][j]
        for u in range(1, 6):
            for v in range(1, u+1):
                if gcd(u, v) > 1:
                    continue
                key = f"{i}{j}{u}{v}"
                gaps = [a-b for a in (u*r[i], v*r[j]) for b in (u*s[i], v*s[j])]
                power = [w+h for h in gaps]
                exact = [u*r[i]-v*r[j], v*r[j]-u*r[i], u*s[i]-v*s[j],
                         v*s[j]-u*s[i], v*w-s[i]]
                if u == 1:
                    rows["L"+key] = [w+r[i]-s[j]]
                else:
                    for k, x in enumerate(exact):
                        rows["L"+key+str(k)] = power+[x]
                if u % 2 == 0 or v % 2 == 0:
                    a = j if u % 2 == 0 else i
                    for k, p in enumerate((r[a], s[a])):
                        rows["N"+key+str(k)] = power+[p-2*d[0], 2*m[1]-p]
                rows["R"+key] = [
                    r[i]-2*d[0], 2*m[1]-s[i], v*r[j]-(u+1)*r[i],
                    *((u+1)*r[i]-h-s[i]+2*w for h in (u*s[i], v*s[j]))
                ]
    return rows


def band_columns(mask, target):
    active = [i for i in I if mask >> i & 1]
    # The edge and loop counts split into parts off and on the first circle.
    outside = [(i, j, None, None, 0) for i, j in combinations_with_replacement(I, 2)]
    inside = [(i, j, None, None, 1) for i, j in combinations_with_replacement(active, 2)]
    orders = [(None, None, i, None, 0) for i in I] + [
        (None, None, None, i, 0) for i in active
    ]
    for a, b, c, e, face in outside+inside+orders:
        d = tuple((a == i)+(b == i) for i in I)
        m = tuple(int(c == i) for i in I)
        r = tuple(int(e == i) for i in I)
        s = tuple(face*h for h in d)
        q = [[int((a, b) == (min(i, j), max(i, j))) for j in I] for i in I]
        y = q if face else [Z]*4
        rows = characteristic_zero(d, m, q, mask, target)
        rows.update(residue_rows(d, m, q, active, r, s, y))
        yield rows


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    proofs = json.loads(Path(__file__).with_name("band_weights.json").read_text())
    leaves = 0
    count = 0
    for mask, target in cases():
        proof = proofs[f"{mask}:{target}"]
        leaves += verify(list(band_columns(mask, target)), proof, {})
        count += 1
    print(f"Verified {count} cases and {leaves} nonnegative integer row sums.")
