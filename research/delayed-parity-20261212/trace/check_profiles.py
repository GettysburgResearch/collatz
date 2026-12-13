"""Exact small cyclic checks for TERMINAL, MASS, SHIFTS and CONDITIONAL.

All transforms are unnormalized integer polynomials. The canonical basis
is 1, z, ..., z^(2^n - 1) for a primitive 2^(n+1)-th root of unity z.
No floating point or numerical tolerance enters the comparisons.
"""

from collections import Counter
from itertools import product
from math import comb


def require(test, tag, *indices):
    if not test:
        raise ArithmeticError((tag, *indices))


def add_term(vec, exponent, scale=1):
    sign, index = divmod(exponent, len(vec))
    vec[index] += -scale if sign % 2 else scale


def absolute_square(vec):
    terms = [(i, a) for i, a in enumerate(vec) if a]
    result = [0] * len(vec)
    for i, a in terms:
        for j, b in terms:
            add_term(result, i - j, a * b)
    return result


def word_intercepts(n):
    by_grade = [[] for _ in range(n+1)]
    for word in product((0, 1), repeat=n):
        x = 0
        for i, bit in enumerate(word):
            if bit:
                x = 3*x + (1 << i)
        by_grade[sum(word)].append(x)
    return by_grade


def orbit(x, n):
    q = 0
    for _ in range(n):
        bit = x % 2
        q += bit
        x = ((1+2*bit)*x + bit) // 2
    return q, (-1)**(x % 2)


def finite_rows(n, counts):
    size = 1 << n
    mod = 2 * size
    ary = [orbit(x, n) for x in range(mod)]
    signs = [sgn for _, sgn in ary]
    agreements = [
        sum(signs[x] * signs[(x+b) % mod] for x in range(mod))
        for b in range(mod)
    ]
    require(all(agreements[b+size] == -agreements[b] for b in range(size)),
            "martingale", n)
    words = word_intercepts(n)
    data = {}
    for h in range(mod):
        masks = [[0]*size for _ in range(n+1)]
        transform = [0]*size
        for x, (q, sgn) in enumerate(ary):
            add_term(masks[q], -h*x, sgn)
            add_term(transform, -h*x, sgn)
        for q, row in enumerate(masks):
            test = [0]*size
            if h % 2:
                r = h * pow(3, -q, mod) % mod
                for c in words[q]:
                    add_term(test, r*c)
                data[r, q] = test
            require(row == [2*t for t in test], "masked", n, h, q)
            counts["masked"] += 1
        tmp = [0]*size
        for b, val in enumerate(agreements):
            add_term(tmp, -h*b, val)
        require(tmp == absolute_square(transform), "translation", n, h)
        counts["translation"] += 1
    return data


def check_composition(n, rows, counts):
    # Prefix m, suffix l. Keep the full denominator on the prefix.
    # Only the suffix phase admits a power-of-two embedding.
    words = word_intercepts(n)
    for l in range(1, n+1):
        m = n-l
        prefixes = word_intercepts(m)
        suffixes = word_intercepts(l)
        for (r, q), target in rows[n].items():
            combined = [0]*(1 << n)
            for j in range(max(0, q-m), min(l, q)+1):
                left = [0]*(1 << n)
                for c in prefixes[q-j]:
                    add_term(left, r*3**j*c)
                right = rows[l][r % (2 << l), j]
                for a, x in enumerate(left):
                    if x:
                        for b, y in enumerate(right):
                            if y:
                                add_term(combined, a+(b << m), x*y)
            require(combined == target, "split", n, l, r, q)
            counts["split"] += 1
            # The defect term in TERMINAL (9) *does* have the prefix
            # denominator. Its other factor is the first suffix sign.
            if r >= (2 << m):
                continue
            direct = [0]*(1 << m)
            predicted = [0]*(1 << m)
            for c in words[q]:
                add_term(direct, r*c)
            for j in range(max(0, q-m), min(l, q)+1):
                signs = sum((-1)**c for c in suffixes[j])
                left = rows[m][r*3**j % (2 << m), q-j]
                for a, x in enumerate(left):
                    predicted[a] += signs*x
            require(direct == predicted, "defect", n, l, r, q)
            counts["defect"] += 1


def check_projection(v, squares, counts):
    # Multiply MASS (3) by 4^v. The left data are unnormalized, and
    # after this scaling the binomial coefficients on the right carry
    # one extra factor of 2^(v-u).
    for u in range(v+1):
        m = v-u
        for q in range(v+1):
            for r in range(1, 2 << u, 2):
                lhs = [0]*(1 << v)
                for lifted in range(r, 2 << v, 2 << u):
                    for i, a in enumerate(squares[v][lifted, q]):
                        lhs[i] += a
                rhs = [0]*(1 << v)
                for j in range(max(0, q-u), min(q, m)+1):
                    for i, a in enumerate(squares[u][r, q-j]):
                        rhs[i << m] += (comb(m, j)*a) << m
                require(lhs == rhs, "projection", u, v, q, r)
                counts["projection"] += 1


def main():
    counts = Counter()
    rows = []
    squares = []
    for n in range(8):
        rows.append(finite_rows(n, counts))
        squares.append({key: absolute_square(vec) for key, vec in rows[n].items()})
        check_composition(n, rows, counts)
        check_projection(n, squares, counts)
    for a in range(3, 17):
        vals = {pow(3, k, 1 << a) for k in range(1 << (a-2))}
        require(len(vals) == 1 << (a-2) and pow(3, 1 << (a-2), 1 << a) == 1,
                "period", a)
        require(all(((-v) % (1 << a)) not in vals for v in vals),
                "signed classes", a)
        counts["period"] += 1
    print("Cyclotomic coefficients and signed classes", dict(counts))


if __name__ == "__main__":
    main()
