"""Enumerate ties in just the groups attaining the 86-bit maximum.

With --source, instrument growth.c for the restricted repeat. With no
argument, verify the recorded ties, their witnesses and the physical bound.
"""
from pathlib import Path
import re
from sys import argv

from check_growth import check, check_witness
from check_ties import invert

HERE = Path(__file__).parent
TRANSCRIPT = HERE / "growth86.txt"


def groups():
    with TRANSCRIPT.open() as f:
        k, best, _ = check(f)
    assert k == 86 and best == 196
    lines = TRANSCRIPT.read_text().splitlines()
    assert lines[0] == "K 86 P 51 extra 0"
    winning = {}
    for line in lines[1:-1]:
        p, q, _, target, *rest = map(int, line.split())
        # Neither a failed prefix nor the short-tail pruning can skip a tie.
        assert p + target + 2 + 13 < best
        if rest[-3] == best:
            winning[p, q] = (target, line)
    return best, winning


def instrument():
    best, winning = groups()
    src = (HERE / "growth.c").read_text()
    keep = " || ".join(f"(p=={p} && q=={q})" for p, q in winning)
    select = "            W n=choose[a+b-tail][a];"
    begin = "            if (s->max_len<p+k+add) {"
    finish = "    ensure(all_entries==suffix_count[P] && total.zeros==1);"
    trace = r'''            if (p+k+add>=THRESHOLD) {
                fprintf(stderr,"tie p=%u q=%u exit=%llu,%llu,%llu,%llu len=%u\n",p,q,(unsigned long long)(z>>192),(unsigned long long)(z>>128),(unsigned long long)(z>>64),(unsigned long long)z,p+k+add);
            }
'''.replace("THRESHOLD", str(best))
    assert src.count(select) == src.count(begin) == src.count(finish) == 1
    src = src.replace(select, f"            if (!({keep})) continue;\n" + select)
    src = src.replace(begin, trace + begin)
    # The full-run count would no longer apply after selecting groups.
    return src.replace(finish, "    ensure(total.max_len==%d);" % best)


def review():
    best, winning = groups()
    hits = []
    for line in (HERE / "ties86.txt").read_text().splitlines():
        p, q, aa, bb, cc, dd, n = map(int, re.fullmatch(
            r"tie p=(\d+) q=(\d+) exit=(\d+),(\d+),(\d+),(\d+) len=(\d+)", line
        ).groups())
        assert n == best and all(0 <= d < 2**64 for d in (aa, bb, cc, dd))
        z = (aa << 192) + (bb << 128) + (cc << 64) + dd
        u = invert(z, n)
        target, _ = winning[p, q]
        check_witness(u, z, 51, p, q, target, n, 86)
        hits.append(u)
    assert sorted(hits) == [29254970568851687660263687]
    assert all((16*u-5) % 3 != 0 for u in hits)
    x = 8*min(hits)-2
    assert 0 < x < 2**88
    parity = []
    y = x
    for _ in range(best+6):
        parity.append(y % 2)
        y = (3*y+1 if y % 2 else y)//2
    first = next(i for i in range(best+4)
                 if parity[i] == 0 and 0 in parity[i+1:i+3])
    assert first == best + 3 == 199
    print("86-bit maximizing starts", sorted(hits))
    print("first mark at", first, "for", x)


if __name__ == "__main__":
    if argv[1:] == ["--source"]:
        print(instrument(), end="")
    elif argv[1:] == ["--rows"]:
        for _, line in groups()[1].values():
            print(line)
    else:
        assert len(argv) == 1
        review()
