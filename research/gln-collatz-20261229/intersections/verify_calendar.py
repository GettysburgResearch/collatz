"""Small rational checker using the precomputed rows from calendar.cpp."""
from fractions import Fraction as F
from pathlib import Path
from verify_pressure import logs
import sys


def main(path):
    coeffs = [F(1)]
    for s in [2]*11+[3]:
        t = coeffs[0]/s + sum(coeffs[1:])
        coeffs = [(1-t)/2, coeffs[0]/(2*s)] + [x/2 for x in coeffs[1:]]
    lines = iter(Path(path).read_text().splitlines())
    costs = []
    for expected in ["1ABAB 1 1 30", "1ABAB 1 2 30",
                     "1ABAB2ABABAB 1 1 4141","2ABAB2ABABAB 2 1 6766"]:
        assert next(lines) == expected
        rows = [list(map(int,next(lines).split())) for _ in coeffs]
        assert all(row[0] == i for i,row in enumerate(rows))
        assert all(y[1] == x[2] for x,y in zip(rows,rows[1:]))
        vals = [rows[0][1], rows[1][3]] + [r[2] for r in rows[2:]]
        upper = sum(w*logs(a)[1] for a,w in zip(vals,coeffs))
        costs.append(upper)
        print(expected, f"{float(upper):.9f}")
    assert not list(lines)
    # Rigorously enclosed type frequencies. lo/hi arrays each have four slots.
    gl,gh = logs(3)
    for ratio,target in [(F(45,8),F(498,1000)),(F(141,25),F(4998,10000))]:
        vl,vh = logs(ratio/4)
        ul,uh = 2-gh, 2-gl
        dl,dh = 2*gl-3, 2*gh-3
        al,ah = ul-2*dh, uh-2*dl
        el,eh = vl-uh-ah, vh-ul-al
        assert 0 < el <= eh < dl-2*ah and dh-2*al < al
        assert uh < vl <= vh < 1-uh
        freq = [dh-2*al-el, eh, ah-el, eh]
        total = sum(f*p for f,p in zip(freq,costs))/gl
        print(ratio, total, f"{float(total):.10f}", "<", float(target))
        assert total < target


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name("calendar.txt"))
