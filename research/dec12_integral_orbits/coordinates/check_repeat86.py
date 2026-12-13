"""Compare both complete 86-bit searches, with different split points.

Pass --source to reproduce the fully instrumented translation unit
for the second run. With no arguments, verify both stored transcripts,
all group maxima and reconstructed winners. This replay alone does not
recompute the group joins.
"""
from pathlib import Path
import re
import sys

from check_growth import check, check_witness
from check_ties import instrument, invert

HERE = Path(__file__).parent


def source():
    text = instrument((HERE / "growth.c").read_text())
    old = "p+k+head<174 && p+k+head<=s->max_len"
    last = "ensure(all_entries==suffix_count[P] && total.zeros==1);"
    assert text.count(old) == text.count(last) == 1
    return (text.replace(old, "p+k+head<s->max_len")
            .replace("p+k+add>=174", "p+k+add>=196")
            .replace(last, last[:-2] + " && total.max_len==196);"))


def read_run(name, ties, split, extra):
    path = HERE / name
    with path.open() as f:
        k, best, winner = check(f)
    assert (k, best) == (86, 196)
    lines = path.read_text().splitlines()
    assert lines[0] == f"K {k} P {split} extra {extra}"
    table = {}
    for row in lines[1:-1]:
        p, q, _, target, *rest = map(int, row.split())
        assert p + target + 2 + 13 < best
        if rest[-3] == best:
            table[p, q] = target
    hits = []
    for line in (HERE / ties).read_text().splitlines():
        m = re.fullmatch(
            r"tie p=(\d+) q=(\d+) exit=(\d+),(\d+),(\d+),(\d+) len=(\d+)", line)
        assert m
        p, q, *limbs, n = map(int, m.groups())
        assert n == best and all(0 <= d < 2**64 for d in limbs)
        z = sum(d << (64*i) for i, d in enumerate(reversed(limbs)))
        u = invert(z, n)
        check_witness(u, z, split, p, q, table[p, q], n, k)
        hits.append((u, z))
    assert len(table) == 1 and len(hits) == 1 and hits[0][0] == winner
    return hits


if __name__ == "__main__":
    if sys.argv[1:] == ["--source"]:
        print(source(), end="")
    else:
        assert len(sys.argv) == 1
        first = read_run("growth86.txt", "ties86.txt", 51, 0)
        second = read_run("growth86_alt.txt", "ties86_alt.txt", 50, -1)
        assert first == second
        print("86-bit repeats agree on the unique start and exit", second[0])
