"""Replay using a local copy of the pinned CSV. No network, no external code."""
import ast
from hashlib import sha256
from itertools import permutations, product
from pathlib import Path
import sys

import check_collatz_descent as cd


def replay(path):
    data = Path(path).read_text(encoding='utf8').strip()
    print("Normalized table checksum", sha256(data.encode()).hexdigest())
    rows = []
    for line in data.splitlines()[1:]:
        g, r, w = line.split(';')
        rows.append((tuple(ast.literal_eval(g)), int(r), int(w)))
    expected = {p for p in permutations(range(5)) if
                sum(x > y for i, x in enumerate(p) for y in p[i+1:]) % 2 == 0}
    assert len(rows) == 60 and {r[0] for r in rows} == expected
    cd.G, cd.R, cd.W = zip(*rows)
    for g, r, w in rows:
        assert 0 <= r < cd.B
        for i, delta in enumerate(cd.D):
            y, odd = r + delta, 0
            for _ in range(59):
                odd += y & 1
                y = cd.T(y)
            assert odd == 34 and y == w + cd.D[g[i]]
    assert len(set(cd.R)) == 60
    assert all((r-s) % cd.B > 2**22 for r in cd.R for s in cd.R if r != s)
    print("Checked all 300 transitions")
    words = [word for m in (1, 2) for word in product(range(60), repeat=m)]
    for ordinary in (False, True):
        results = [cd.run(w, ordinary) for w in words]
        print("ordinary" if ordinary else "shortcut", results.count(0), results.count(1))
        assert results.count(0) == results.count(1) == 732


if __name__ == "__main__":
    replay(sys.argv[1])
