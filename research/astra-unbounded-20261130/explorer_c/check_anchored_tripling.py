"""Compare whole positive tripling meetings, including independent cycle laps."""

from fractions import Fraction
import json


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def trace(n):
    positions = {}
    t = q = 0
    while n not in positions:
        assert t < 100000
        positions[n] = (t, q)
        q += n % 2
        n = step(n)
        t += 1
    assert n in (1, 2)
    return positions


def first_hit(start, target):
    t = q = 0
    seen = set()
    while start != target:
        assert start not in seen
        seen.add(start)
        q += start % 2
        start = step(start)
        t += 1
    return t, q


def min_lap_norm(d, g):
    baseline = max(abs(d), abs(g))
    # |g+k|>baseline outside this interval, so no minimizer was lost.
    return min(max(abs(d + 2 * k), abs(g + k))
               for k in range(-baseline - abs(g), baseline + abs(g) + 1))


def main():
    rows = []
    for a in (1, 2, 5, 7, 31):
        t0, e0 = first_hit(a, 1)
        for h in range(4, 26):
            if (2**h * a - 1) % 3:
                continue
            x = (2**h * a - 1) // 3
            z = 3 * x
            y = 3**h * a - 1
            assert first_hit(x, a) == (h, 1)
            assert first_hit(z, y) == (h, h)
            t, e = first_hit(y, 1)
            expected = t0 - t - 2 * (1 + e0 - h - e)
            left, right = trace(x), trace(z)
            noncyclic = []
            cyclic = []
            for site in left.keys() & right.keys():
                u, p = left[site]
                v, q = right[site]
                d, g = u - v, p - q
                assert d - 2 * g == expected
                if site in (1, 2):
                    cyclic.append(min_lap_norm(d, g))
                else:
                    noncyclic.append(max(abs(d), abs(g)))
            best = min(noncyclic + cyclic)
            assert Fraction(abs(expected), 3) <= best <= Fraction(abs(expected), 3) + 1
            rows.append({
                "A": a, "h": h, "x": x, "z": z, "Y": y,
                "Y_first_time_to_1": t, "Y_first_odd_count": e,
                "clock_minus_twice_odd_discrepancy": expected,
                "minimum_joint_discrepancy": best,
                "noncycle_common_states": len(noncyclic),
            })
    return {"cycle": [1, 2], "number_of_towers": 5, "number_of_rows": len(rows),
            "rows": rows}


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
