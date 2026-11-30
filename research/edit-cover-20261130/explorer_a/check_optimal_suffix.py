"""Independent inverse-tree and one-edit replay for the suffix-source theorems."""

from collections import Counter
from functools import lru_cache
from itertools import product
import json


def require(ok, name):
    if not ok:
        raise ValueError(name)


def parity_path_source(w, target=1):
    y = target
    for bit in reversed(w):
        if bit == "1":
            if y % 3 != 2:
                return None
            y = (2 * y - 1) // 3
        else:
            y *= 2
    return y


def all_paths(max_length):
    rows = [("", 1)]
    cases = list(rows)
    for _ in range(max_length):
        rows = [(bit + w, source) for w, y in rows
                for bit, source in (("0", 2*y), ("1", (2*y-1)//3))
                if bit == "0" or y % 3 == 2]
        cases.extend(rows)
    return cases


def edits(a, b):
    row = list(range(len(b) + 1))
    for i, p in enumerate(a, 1):
        nxt = [i]
        for j, q in enumerate(b, 1):
            nxt.append(min(row[j]+1, nxt[-1]+1, row[j-1]+(p != q)))
        row = nxt
    return row[-1]


def one_ball(w):
    result = {w}
    for i in range(len(w) + 1):
        for bit in "01":
            result.add(w[:i] + bit + w[i:])
        if i < len(w):
            result.add(w[:i] + w[i+1:])
            result.add(w[:i] + ("1" if w[i] == "0" else "0") + w[i+1:])
    return result


@lru_cache(None)
def real_orbit(y):
    states = [y]
    while states[-1] != 1 and len(states) <= 1000:
        n = states[-1]
        states.append((3*n+1)//2 if n % 2 else n//2)
    require(states[-1] == 1, "finite standard fixture")
    return tuple(states)


def inverse_ray(z, n):
    reverse_bits = []
    while len(reverse_bits) < n:
        e = next(e for e in range(1, 5) if 2**e*z % 9 in (4, 7))
        reverse_bits.extend("0"*(e-1)+"1")
        z = (2**e*z-1)//3
    return "".join(reverse_bits[:n][::-1])


def main():
    counts = Counter()
    depth = 7
    # The empty word gives D(w) <= |w|. All paths of cost <= D(w)+1
    # have length <= 2|w|+1, covered by this exact finite enumeration.
    paths = all_paths(2*depth + 1)
    tables = {}
    for n in range(depth + 1):
        for letters in product("01", repeat=n):
            w = "".join(letters)
            by_cost = {}
            for v, y in paths:
                if len(v) > 2*n+1:
                    continue
                d = edits(w, v)
                if d <= n+1:
                    by_cost.setdefault(d, set()).add(y)
            d = min(by_cost)
            a = by_cost[d]
            near = a | by_cost.get(d+1, set())
            tables[w] = d, a, near
            require(any(z % 3 and 2*z in near for z in near), "both unit classes in near layer")
            counts["complete_word_optima"] += 1
    for w, (d, a, near) in tables.items():
        if len(w) >= depth:
            continue
        zd, za, _ = tables["0"+w]
        require((zd, za) == (d, {2*v for v in a}), "exact even update")
        od, oa, _ = tables["1"+w]
        lawful = {(2*v-1)//3 for v in a if v % 3 == 2}
        if lawful:
            require((od, oa) == (d, lawful), "free odd update")
            counts["free_odd_updates"] += 1
        else:
            expected = a | {2*v for v in a} | {(2*v-1)//3 for v in near if v % 3 == 2}
            require((od, oa) == (d+1, expected), "charged odd update")
            counts["charged_odd_updates"] += 1
    for m in range(18, 217, 18):
        w = "1"+"0"*m
        require(parity_path_source(w) is None, "positive suffix cost")
        a = {y for v in one_ball(w) if (y := parity_path_source(v)) is not None}
        counts["width_fixture_suffixes"] += 1
        counts["width_fixture_optimal_sources"] += len(a)
        for i in range(5, m, 18):
            z = (2**(m+2)-2**(i+1)-3)//9
            v = "1"+"0"*i+"1"+"0"*(m-i)
            require(z in a and z % 3 == 2 and parity_path_source(v) == z, "private unit")
            oz = set(real_orbit(z))
            require(len(real_orbit(z))-1 == m+2, "private first hit")
            for y in a - {z}:
                require(y not in oz and z not in real_orbit(y), "private incomparability")
                counts["private_against_other_source"] += 1
            u = inverse_ray(z, 180)
            require("0000" not in u and parity_path_source(u, z) is not None, "bounded-zero ray")
            require(parity_path_source(u+v) is not None, "cost-one extended witness")
            counts["private_roots"] += 1
    print(json.dumps(dict(sorted(counts.items())), indent=2))


if __name__ == "__main__":
    main()
