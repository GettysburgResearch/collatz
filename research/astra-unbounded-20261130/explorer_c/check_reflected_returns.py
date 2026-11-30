"""Exact raw inverse-affine census for the reflected positive deadline."""
import json
from fractions import Fraction


def shortcut(n):
    return n // 2 if n % 2 == 0 else (3*n+1) // 2


def main():
    n = -97
    grades = []
    q = k = t = 0
    endpoint = None
    while n != -1:
        if len(grades) < 13:
            q += n % 2
            grades.append(q)
        k += int(n % 2 == 0)
        t += 1
        n = shortcut(n)
        if t == 13:
            endpoint = n
    assert endpoint == -230 and k == 13
    assert all(3**q > 2**t for t, q in enumerate(grades, 1))
    nodes = 0
    equalities = []
    for base in range(2, 83):
        root = 8192*base-97
        state = 19683*base-230
        frontier = [(state, 81*19683)]
        for t in range(14):
            for value, slope in frontier:
                assert value >= root and slope >= 81*8192
                if value == root:
                    equalities.append(t)
            nodes += len(frontier)
            if t == 13:
                break
            children = []
            for value, slope in frontier:
                # Eligible or ineligible for every h>=0 after this base.
                assert slope % 3 == 0
                children.append((2*value, 2*slope))
                if value % 3 == 2:
                    children.append(((2*value-1)//3, 2*slope//3))
            frontier = children
    assert equalities == [13]*81
    assert (Fraction(5, 4)**4)*5 < Fraction(15, 8)**4
    assert 2**4 * Fraction(3, 4) < Fraction(15, 8)**4
    return {"signed_start": -97, "signed_even_count": k, "signed_endpoint": endpoint,
            "raw_grades": grades, "parameter_classes": 81, "full_inverse_nodes": nodes,
            "equal_to_source_at_deadline": len(equalities), "positive_progression": "8192*c-97, c>=2"}


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
