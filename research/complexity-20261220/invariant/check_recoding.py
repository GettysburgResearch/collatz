"""Finite checks for the arithmetic radix, exact output and cyclic phase code."""
import argparse
from itertools import combinations

from check_transition import landing, rational_steps, transform


def frequencies(k, d):
    """Nearest integer rounds half-integers up. Return the signed error code."""
    prev, word, x, y = k, [], k, 1
    for _ in range(d):
        x, y = 3*x, 4*y
        cur = (2*x+y)//(2*y)
        err = 3*prev-4*cur
        assert abs(err) <= 3
        if err:
            assert 7*abs(x-y*cur) >= y or 7*abs(x//3-y//4*prev) >= y//4
        word.append(err)
        prev = cur
    return word


def pair_degree(row, d):
    energy = [e*e for e in transform(row)]
    weighted = sum(e * sum(bool((k >> (2*j)) & 3) for j in range(d))
                   for k, e in enumerate(energy))
    moved = sum((row[k] - row[k ^ (a << (2*j))])**2
                for j in range(d) for k in range(4**d) for a in range(4))
    assert 8*weighted == len(row)*moved


def run(d):
    n, N = 2*d, 4**d
    weights = [4**j * 3**(d-j) for j in range(d)]
    source = [sum(((k >> (2*j)) & 3) * weights[j] for j in range(d)) % N
              for k in range(N)]
    assert sorted(source) == list(range(N))
    for k in range(N):
        code = frequencies(k, d)
        assert (sum(e * weights[j]//3 for j, e in enumerate(code)) - 3**d*k) % N == 0
    data = [(landing(m, d), rational_steps(m, d, n)[0]) for m in range(N, 2*N)]
    new = [data[v] for v in source]
    for row in (data, new):
        pair_degree([int(q >= d) for _, q in row], d)
        pair_degree([int(y == 1) for y, _ in row], d)
    one = 0
    for j, b in enumerate(weights):
        moved = bad = 0
        for k, r in enumerate(source):
            for target in range(4):
                a = target - ((k >> (2*j)) & 3)
                kp = k+a*4**j
                assert source[kp] == (r+a*b) % N
                moved += new[kp] != new[k]
            bad += sum(data[(r+a*b) % N] != data[r] for a in range(-3, 4))
        assert moved <= bad
        one += moved
    two = 0
    for i, j in combinations(range(d), 2):
        for k in range(N):
            two += sum(new[k] != new[k ^ (a << (2*i)) ^ (b << (2*j))]
                       for a in range(4) for b in range(4))
    assert two <= 4*(d-1)*one
    print(f"{d:2}  {N:6}    {len(set(data)):5}    {one/(4*d*N):.6f}"
          f"    {two/(8*d*(d-1)*N):.6f}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--depth", type=int, default=6)
    args = parser.parse_args()
    print(" d     N    outputs   one hole    two holes")
    for d in range(2, args.depth+1):
        run(d)


if __name__ == "__main__":
    main()
