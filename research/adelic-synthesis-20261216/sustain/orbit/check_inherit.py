"""Test both next-trit frequency families from exact center-count rows."""
from argparse import ArgumentParser
from pathlib import Path
from sys import path

path.insert(0, str(Path(__file__).resolve().parents[1] / "dual"))
from check_reciprocity import stream


def vanishes(row, n, sign):
    # The primitive roots of order n times sign have order n or 2n.
    folded = [sum(sign**j * row[i+j*n] for j in range(6))
              for i in range(n)]
    if sign == -1:
        folded = [(-1)**i * x for i, x in enumerate(folded)]
    p = n//3
    return folded[:p] == folded[p:2*p] == folded[2*p:]


def check_level(q):
    n = 3**(q-2)
    columns = [c for _, c in stream(q, 6*n, False)]
    absent = [[], []]
    for z in range(9*n):
        if z % 3:
            row = [c[z] for c in columns]
            for j, sign in enumerate((1, -1)):
                if vanishes(row, n, sign):
                    absent[j].append(z)
    assert not absent[1]
    if q >= 4:
        assert not absent[0]
    else:
        assert 4 in absent[0]
    print(f"q={q}, units={6*n}, absent at orders {n} and {2*n}: {absent}")


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--depth", type=int, default=6)
    for level in range(3, parser.parse_args().depth+1):
        check_level(level)
