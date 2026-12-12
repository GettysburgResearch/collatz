"""Reconstruct all 80-bit uphill maximizers from the recorded tie transcript.

For a complete enumeration, pass --source to produce the instrumented C on
stdout and rerun the same join as described in GROWTH.md. No argument only
checks the transcript and witnesses.
"""
from pathlib import Path
import re
from sys import argv

from check_growth import check, check_witness

HERE = Path(__file__).parent


def instrument(src):
    before = "if (head<14 && p+k+head<=s->max_len)"
    after = "if (head<14 && p+k+head<174 && p+k+head<=s->max_len)"
    begin = "            if (s->max_len<p+k+add) {"
    trace = r'''            if (p+k+add>=174) {
                fprintf(stderr,"tie p=%u q=%u exit=%llu,%llu,%llu,%llu len=%u\n",p,q,(unsigned long long)(z>>192),(unsigned long long)(z>>128),(unsigned long long)(z>>64),(unsigned long long)z,p+k+add);
            }
'''
    assert src.count(before) == src.count(begin) == 1
    return src.replace(before, after).replace(begin, trace+begin)


def invert(z, n):
    while n:
        assert n > 0
        if z % 3 == 0:
            z, n = 2*z//3, n-1
        else:
            assert z % 9 == 8
            z, n = (8*z-1)//9, n-3
    return z


def first_mark(x):
    a = []
    for _ in range(181):
        a.append(x % 2)
        x = (3*x+1 if x % 2 else x)//2
    return next(i for i in range(179) if a[i] == 0 and 0 in a[i+1:i+3])


def review():
    with (HERE / "growth80.txt").open() as f:
        assert check(f)[:2] == (80, 174)
    hits = []
    for line in (HERE / "ties80.txt").read_text().splitlines():
        p, q, aa, bb, cc, dd, n = map(int, re.fullmatch(
            r"tie p=(\d+) q=(\d+) exit=(\d+),(\d+),(\d+),(\d+) len=(\d+)", line
        ).groups())
        assert all(0 <= x < 2**64 for x in (aa,bb,cc,dd))
        z = (aa << 192) + (bb << 128) + (cc << 64) + dd
        u = invert(z, n)
        assert (p, q) in [(51, 41), (51, 39)] and n == 174
        check_witness(u, z, 51, p, q, 55 if q == 41 else 54, n, 80)
        hits.append(u)
    assert sorted(hits) == [260480571520609270144063, 847434199170829174735420]
    assert all((16*u-5) % 3 != 0 for u in hits)
    x = 8*min(hits)-2
    assert 0 < x < 2**82 and first_mark(x) == 177
    print("two maximizers in recorded 80-bit tie list, first mark at 177 for", x)


if __name__ == "__main__":
    if argv[1:] == ["--source"]:
        print(instrument((HERE / "growth.c").read_text()), end="")
    else:
        assert len(argv) == 1
        review()
