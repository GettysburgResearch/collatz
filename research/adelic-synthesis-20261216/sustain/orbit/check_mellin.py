"""Direct finite controls for MELLIN using the exact excess counts."""
from argparse import ArgumentParser
from pathlib import Path
from sys import path

path.insert(0, str(Path(__file__).resolve().parents[1] / "dual"))
from check_reciprocity import stream


def check_level(q):
    depth = 3**q
    n = depth // 3
    m = 2*n
    ordinary = [0]*depth
    alternating = [0]*depth
    previous = None
    for k, (_, centered) in enumerate(stream(q, m+1, False)):
        if k == 0:
            first = centered
        elif k == m:
            assert centered == first
            assert previous == [0]*depth
            break
        previous = centered
        for z, v in enumerate(centered):
            ordinary[z] += v
            alternating[z] += (-1)**k * v
    assert all(v % n == 0 for v in ordinary + alternating)
    u = [(j*n-1)//2 for j in (1, 3, 5)]
    v = [j*n-1 for j in (1, 2, 3)]
    expected = dict(zip(u+v, [1, 0, -1, 1, -1, 0]))
    signed = dict(zip(u+v, [1, -2, 1, -1, -1, 2]))
    assert all(val == n*(-1)**q*expected.get(z, 0)
               for z, val in enumerate(ordinary))
    assert all(val == n*signed.get(z, 0)
               for z, val in enumerate(alternating))
    if q == 2:
        assert [(-1 if z % 3 == 1 else 1) + 2*ordinary[z]//n
                for z in range(depth) if z % 3] == [1, 3, -1, -1, -3, 1]
    print(f"q={q}, period={m}, doubled mean nonzero at "
          f"{[(z, x//n) for z, x in enumerate(ordinary) if x]}")


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--depth", type=int, default=6)
    for level in range(2, parser.parse_args().depth+1):
        check_level(level)
