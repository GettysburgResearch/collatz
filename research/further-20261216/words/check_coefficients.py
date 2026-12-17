#!/usr/bin/env python3
"""Integer certificate for the last step of COEFFICIENTS.md.

Only the finite inequality check is implemented here. No solver or external
package is needed. Rows are keyed by case I-IV and by the two endpoint bits.
"""
from itertools import product

ROWS = {
    'I': (
        (0, 0,  9, 10,  0, 3,  2,  0),
        (0, 0, 14, 16,  1, 3,  2,  0),
        (0, 0, 17, 10,  1, 3,  2,  0),
        (0, 0, 22, 16,  2, 3,  2,  0),
    ),
    'II': (
        (0, 0,  3, 10,  1, 2,  2,  0),
        (0, 0,  5, 16, 10, 3,  2,  0),
        (0, 0,  9, 10,  1, 2,  2,  0),
        (0, 0, 13, 16, 11, 3,  2,  0),
    ),
    'III': (
        (1, 0,  4, 15,  2, 3,  3,  0),
        (3, 0,  0, 32,  5, 1,  4,  7),
        (1, 0, 42, 50,  0, 9, 10,  3),
        (4, 0,  4, 48,  4, 1,  6, 11),
    ),
    'IV': (
        (1, 0,  0, 10,  0, 1,  2,  2),
        (1, 0,  1,  8,  4, 1,  1,  2),
        (1, 0,  1, 10,  1, 1,  2,  3),
        (1, 0,  4,  8,  4, 1,  1,  3),
    ),
}


def allowed(kind, a, b, c):
    if kind == 'I':
        return a + b + c >= 3 or (a == 1 and b + c == 1)
    if kind == 'II':
        v = c - b
        if a == 0:
            return abs(v) not in (1, 2)
        if a == 1:
            return v not in (0, 1)
        if a == 2:
            return v != 0
        return True
    return abs(c - a - b) not in (1, 2)


def require(condition, *label):
    if not condition:
        raise ValueError(label)


def check():
    checked = 0
    for kind, rows in ROWS.items():
        for x, y in product(range(2), repeat=2):
            w = rows[2*x+y]
            label = (kind, x, y)
            require(min(w) >= 0, 'weight', label)
            f, g, h, i, j, k, l, m = w
            if kind in ('I', 'II'):
                require(m == 0, 'unused eighth weight', label)
            coefficients = (
                -8*f + 3*(1-x)*k + 3*m,
                h + j - (5+3*x)*k + 3*(1-y)*l,
                -8*g + i - (5+3*y)*l,
            )
            require(min(coefficients) >= 0, 'order coefficient', label)
            A = 5*f + 3*k
            B = (2+3*x)*k + 3*l
            C = 5*g + (2+3*y)*l
            require(min(A, B, C) >= 0, 'slope', label)
            if kind == 'III':
                require(C >= m, 'positive-part slope', label)
            if kind == 'IV':
                require(min(A, B) >= m, 'negative-part slope', label)
            for a, b, c in product(range(5), repeat=3):
                if not allowed(kind, a, b, c):
                    continue
                r = max(0, c-a-b) if kind == 'III' else max(0, a+b-c)
                charge = A*a + B*b + C*c - h*(b>0) - i*(c>0) - j*(b!=c) - m*r
                require(charge >= int(c > 0), 'root', label, (a, b, c), charge)
                checked += 1
    return checked


if __name__ == '__main__':
    print(f'Passed 16 rows and {check()} bounded root inequalities.')
