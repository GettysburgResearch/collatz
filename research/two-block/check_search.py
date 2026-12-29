"""Independent small-box checks for binary.cpp, using exact residues at final depth."""
import argparse
import bisect
import collections
import os
import subprocess


def reference(h, n):
    # Construct the two lists directly at n. No projecting, four-list
    # arithmetic, extension test or C++ data structures used.
    modulus = 8**n
    coeff = [pow(8, i, modulus) * pow(9, -i-1, modulus) % modulus for i in range(n)]

    def sums(seq):
        a = [0]
        for t in seq:
            a += [(u+t) % modulus for u in a]
        return a

    right = sorted(sums(coeff[n//2:]))
    lift = right + [u+modulus for u in right]
    out = collections.defaultdict(list)
    for u in sums(coeff[:n//2]):
        lo = (-u) % modulus
        a = bisect.bisect_left(lift, lo)
        b = bisect.bisect_left(lift, lo + (1 << h))
        for v in lift[a:b]:
            m = v-lo
            if m < 2:
                continue
            z = m
            length = 0
            while z % 8 < 2:
                z = (9*z - z%8)//8
                length += 1
                if length == 10000:
                    raise RuntimeError((m, length))
            assert length >= n
            out[length].append(m)
    return {k: (len(v), min(v)) for k, v in out.items()}


def actual(path, h, k, p, layout):
    raw = subprocess.check_output([path, str(h), str(k), str(p), str(layout)],
                                  env=dict(os.environ, OMP_NUM_THREADS="2"), text=True)
    lines = raw.strip().splitlines()
    assert lines[-1] == "complete" and lines[2] == "run_length count min_M"
    got = {}
    for line in lines[3:-1]:
        length, count, m = map(int, line.split())
        got[length] = (count, m)
    return got


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("executable", help="path of compiled binary.cpp")
    args = parser.parse_args()
    for h, k, p in [(46, 16, 1), (49, 18, 3), (58, 21, 2),
                    (68, 24, 3), (72, 28, 5), (76, 30, 4), (80, 31, 6)]:
        expected = reference(h, k+6)
        for layout in range(3):
            result = actual(args.executable, h, k, p, layout)
            assert result == expected, (h, k, layout, result, expected)
        print(h, k, "all three layouts match", sum(x[0] for x in expected.values()))
