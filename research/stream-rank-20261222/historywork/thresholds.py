"""Decode Q_4 from four two-record suffixes and compile parity of Q_4.

A direct test of the ordinary trajectories at both binary deadlines.
Use Python 3.10 or later, with assertions enabled.
"""
from replay import (adjacent_tables, clock, launch, nand_parts, normalize,
                    run, wire_tables, wrappers)


# (date, high word), indexed by threshold minus one.
PROBES = ((19, 307200), (21, 170896), (41, 1387181787264), (21, 478640))


def threshold_rows(index, negate=False):
    t, base = PROBES[index - 1]
    assert 0 < base < (1 << t) and base % 16 == 0
    outcomes = [run(base + z, t) for z in range(16)]
    a, b = sorted(set(outcomes), key=lambda r: r[1])
    assert a[1] < b[1]
    labels = [int(r == b) for r in outcomes]
    assert labels == [int(run(z, 4)[1] >= index) for z in range(16)]
    k, q, word, anchor = normalize(t, base, [b, a] if negate else [a, b])
    for z, bit in enumerate(labels):
        assert run(word + z, k) == (anchor - (bit ^ negate), q)
    print("Q_4 threshold", index, "date", t, "records", a, b,
          "normalized clock and count", k, q)
    return [[(k, q, word + z, anchor)] for z in range(16)], labels


def main():
    if not __debug__:
        raise RuntimeError("Run without -O to enable the checks.")
    wires, triples = wire_tables(), adjacent_tables()
    groups = [threshold_rows(i, i == 4) for i in range(1, 5)]
    for z in range(16):
        assert sum(labels[z] for _, labels in groups) == run(z, 4)[1]

    # c4 = NOT b4. Then cj = NAND(c{j+1}, bj).
    # This is 1-b1+b1*b2-b1*b2*b3+b1*b2*b3*b4, the even-count test.
    total = groups[3][0]
    for label_rows, _ in reversed(groups[:3]):
        head, tail = nand_parts(*clock(label_rows[0]), wires, triples)
        total = [left + head + right + tail
                 for left, right in zip(total, label_rows)]

    k, q = clock(total[0])
    assert all(clock(rows) == (k, q) for rows in total)
    # Check that only the scalar z is needed to specialize each launch.
    for terminal, extra in [(0, 1), (1, 8 * (k + 2))]:
        modulus = 1 << (k + extra)
        base, next_value = [launch(rows, terminal, extra) for rows in total[:2]]
        coefficient = next_value - base
        for z, rows in enumerate(total):
            assert launch(rows, terminal, extra) == (base + z * coefficient) % modulus
    for z, rows in enumerate(total):
        # 16+z is a positive lift and has the same first four parities.
        ans = int(run(16 + z, 4)[1] % 2 == 0)
        wrappers(rows, ans)
    print("All 16 counts, affine launches and both binary deadlines passed.",
          "Clean clock and count", k, q)


if __name__ == "__main__":
    main()
