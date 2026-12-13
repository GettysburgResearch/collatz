"""Integer certificates for BRIDGE.md. No external dependencies."""
from itertools import combinations


def constant(word):
    value = 0
    for j, bit in enumerate(word):
        if bit == '1':
            value = 3 * value + (1 << j)
    return value


def constants(n, a):
    for places in combinations(range(n), a):
        digits = ['0'] * n
        for j in places:
            digits[j] = '1'
        yield constant(digits)


def edges(ns):
    # For fixed n,a and second constant, the first constant is determined
    # modulo 2^n. Index its possible values without a quadratic scan.
    for n in ns:
        for a in range(n + 1):
            vals = list(constants(n, a))
            indexed = {c % (1 << n): c for c in vals}
            assert len(indexed) == len(vals)
            yield n, 3**a, vals, indexed


def targets(d, tables):
    for n, power, vals, indexed in tables:
        for c in vals:
            offset = power * d - 13 * c
            b = indexed.get(-offset % (1 << n))
            if b is not None:
                assert (offset + b) % (1 << n) == 0
                yield (offset + b) >> n


def check():
    tables = list(edges(range(1, 12)))
    known = {0}
    domain = set(range(-26, 27))
    rounds = 0
    while known != domain:
        more = {d for d in domain - known
                if any(e in known for e in targets(d, tables))}
        assert more
        known.update(more)
        rounds += 1
    print('[-26,26] to zero in at most', rounds, 'blocks')
    assert set(range(-27, 1)) <= set(targets(0, tables))
    choices = {}
    vals = list(constants(11, 7))
    for b in vals:
        for c in vals:
            v = 13 * c - b
            if v > 0:
                r = v % 2187
                choices[r] = min(choices.get(r, v), v)
    assert len(choices) == 2187 and max(choices.values()) == 71087
    for m in range(28, 35):
        assert choices[(2048 * m) % 2187] <= 2048 * m
    print('all 2187 residues, maximum least positive difference 71087')
    for d, e, u, v in [
        (0, 1, '11000000111', '11110100000'),
        (1, 15, '000001011111111', '110111001110100'),
        (15, 12, '010101110111101', '111111011100100'),
        (12, 12, '1', '1'),
        (12, 0, '00001', '00100'),
    ]:
        a = u.count('1')
        assert a == v.count('1') and len(u) == len(v)
        assert 3**a * d + constant(u) - 13 * constant(v) == e << len(u)
    for y in (1, 2):
        x = 13 * y + 12
        for _ in range(50):
            if x == 1:
                break
            x = (3 * x + 1) // 2 if x % 2 else x // 2
        assert x == 1
    print('boundary connectors and terminal starts 25, 38 checked')


if __name__ == '__main__':
    check()
