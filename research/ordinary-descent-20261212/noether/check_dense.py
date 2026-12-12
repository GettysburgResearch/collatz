"""Check the clipped small-residue vectors of DENSE.md on manufactured births.

Only finite arithmetic is tested. No numerical threshold for the Subspace
Theorem is assumed or inferred.
"""
from math import prod
from random import Random
from check_runs import lower, runs, lifetime, changes


def inspect(k, v, s, A, J):
    depth = A*J
    width = 8*depth
    u = lower(s)
    z = (k << v)+s
    assert k % 2 and k % 3 and z % 2
    vectors = []
    for h in range(1, depth+1):
        assert z % 3 == 0
        z //= 3
        row, _ = runs(z, z.bit_length())
        for start in range(u+1, v-2*depth-width+1, width):
            end = start+width
            pieces = []
            short_clips = 0
            seen = sum(changes(z) >> j & 1 for j in range(start, end))
            for a, b, j, r in row:
                size = min(end, b)-max(start, a)
                if size <= 0:
                    continue
                seen += size
                alive = lifetime(b, r)
                assert b < v and alive < h
                if alive <= J:
                    continue
                if 2*size < J:
                    short_clips += 1
                    assert a < start or end < b
                    continue
                y = (k << (v-b))-j*3**h
                assert (y << b) == (3**h)*r-s
                assert (abs(y) << size) <= 3**h and y % 3
                assert (2*abs(r) << size) <= (1 << b)
                assert (2*abs(s) << size) <= (1 << b)
                pieces.append((b, y, size))
            assert seen == width and short_clips <= 2
            if not pieces:
                continue
            b0 = pieces[0][0]
            assert len(pieces) <= 16*A and pieces[-1][0]-b0 <= 10*depth
            vec = [(y << (b-b0)) for b, y, _ in pieces]
            for l, ((b, y, size), x) in enumerate(zip(pieces, vec)):
                assert (x-(k << (v-b0))) % 3**h == 0
                for x2 in vec[l+1:]:
                    assert x != x2 and (x-x2) % (3**h << (b-b0)) == 0
                    assert abs(x)*(1 << size) <= abs(x2)+abs(x)
            total = sum(size for _, _, size in pieces)
            assert (prod(abs(y) for _, y, _ in pieces) << total) <= 3**(h*len(pieces))
            vectors.append((len(pieces), total))
    return vectors


def main():
    rng = Random(3225)
    count = 0
    hist = []
    for A in (1, 2, 4, 6):
        for J in (1, 2, 3, 5, 8, 11):
            q = 3**(A*J)
            v = 18*A*J+40
            for s in (1, -1, 3, 5, -5, 125, -255):
                if s % 3 == 0:
                    continue
                k = (-s*pow(2, -v, q)) % q
                if k % 2 == 0:
                    k += q
                k += 2*q*rng.randrange(8)
                hist += inspect(k, v, s, A, J)
                count += 1
    print("Manufactured births", count, "nonempty clipped vectors", len(hist),
          "maximum dimension", max(n for n, _ in hist),
          "nonsingleton vectors", sum(n > 1 for n, _ in hist))


if __name__ == "__main__":
    main()
