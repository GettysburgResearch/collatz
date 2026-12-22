"""Check the extra finite row selector and literal windows from TAGS.md."""
from itertools import product
from launch import Row, alphabet, normalize, small, sum_clock, tr


def choices():
    out = {}
    B = 64
    for q in range(1, 6):
        M = 3**q
        for a, b in product(alphabet(6, q), repeat=2):
            if (b-a) % M == 0:
                continue
            e = (a-b)*pow(M, -1, B) % B
            if e % 2:
                out.setdefault((e, a % 2), (q, a, b))
    assert len(out) == 64
    return out


def first_rows(d, seed, table):
    u = (abs(d) & -abs(d)).bit_length()-1
    assert u >= 2
    x, q = tr(seed, u)
    rows = [Row(u, q, (x << u)-3**q*seed)]
    e = (d >> u)*3**q
    t, a, b = table[e % 64, x % 2]
    v, rem = divmod(3**t*e + b-a, 64)
    assert not rem and v
    rows.append(Row(6, t, a))
    k0, q0 = sum_clock(small(abs(v)))
    rows += normalize(v, k0+8, q0+3)
    # At this point the difference is one. Add loops before merging.
    return rows


def marker(d, seed, table, P):
    rows = first_rows(d, seed, table)
    a, b = sum_clock(rows)
    assert a <= P
    e = P-a+2*b
    f = 5*P-b-2*e
    assert min(e, f) >= 0
    rows += [Row(5, 2, 5)]*e + [Row(2, 1, 1)]*f
    rows.append(Row(4, 2, 14))
    k, q = sum_clock(rows)
    assert (k, q) == (11*P+4, 5*P+2)
    c = i = 0
    for z in rows:
        c = c*3**z.q + (z.c << i)
        i += z.k
    L = 1 << k
    x = (-c*pow(3, -q, L)) % L + L
    y = x+d
    assert tr(x, k) == tr(y, k)
    u = (abs(d) & -abs(d)).bit_length()-1
    assert x % (2 << u) == seed % (2 << u)


if __name__ == "__main__":
    table = choices()
    tests = 0
    for h in range(1, 13):
        for odd in (-17, -3, -1, 1, 3, 17):
            d = odd << (h+1)
            for seed in range(8):
                marker(d, seed, table, P=200)
                tests += 1
    for s in range(2, 12):
        for z in range(2**(s-1), 3*2**(s-2)):
            for err in range(-(2**s//64), 2**s//64+1):
                for bit in (0, 1):
                    assert ((z+err+(bit << s)) >> s) & 1 == bit
    print("6-step choices:", len(table), "markers:", tests, "window checks passed")
