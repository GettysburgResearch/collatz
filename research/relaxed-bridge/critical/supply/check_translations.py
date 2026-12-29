"""Exact finite translations and lifted fibers from Fibres.md and Translations.md."""


def rows(n):
    table = []
    for x in range(1 << n):
        v, q, D = x, 0, 0
        for j in range(n):
            b = v % 2
            q += b
            D = (3*D + (1 << j)) if b else D
            v = (3*v+1)//2 if b else v//2
        assert (v << n) == 3**q*x + D
        assert (-pow(3, -q, 1 << n)*D) % (1 << n) == x
        table.append((q, D))
    assert len(set(table)) == len(table)
    return table


def shifted(n, full, first, k, m):
    # Verify (3) and compare the two cutoff counts to exact intercept overlap.
    shift = m * 3**k
    images = set()
    targets = set(full)
    matches = sum((q, D+shift) in targets for q, D in full)
    short = 0
    for x, (q, D) in enumerate(full):
        r = shift * pow(3, -q, 1 << n)
        y = (x-r) % (1 << n)
        a, p = first[x % len(first)]
        b, t = first[y % len(first)]
        if a == b and (t-p)*3**q == 3**a*shift:
            short += 1
            assert full[y] == (q, D+shift)
        if full[y] == (q, D+shift):
            assert y not in images
            images.add(y)
    assert matches == len(images) and short <= matches
    return short, matches


if __name__ == "__main__":
    for n in (6, 9, 12, 15):
        full, first = rows(n), rows(n//2)
        data = [shifted(n, full, first, k, m) for k, m in
                [(n//4, 1), (n//2, 1), (n//2, -1), (n//2, 2), (3*n//5, 1)]]
        assert data[1] == data[2]
        print(f"n={n}, (half-clock matches, full matches) out of {1 << n}", data)
