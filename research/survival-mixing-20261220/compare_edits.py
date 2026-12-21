"""Two independent edit pairs on one common high word. See SWITCHES section 3."""
from random import Random
from check_spectrum import hit


def compare():
    rng = Random(40169)
    for n, k in [(256, 128), (1024, 256), (4096, 512)]:
        trials = 7000
        uniform = ordered = hits = 0
        for _ in range(trials):
            w = (1 << n) + rng.getrandbits(n)
            a, b = rng.randrange(k+1), rng.randrange(k+1)
            # Use the exact state after k shortcuts for the ordered-list pair.
            # No arrival at 5 can precede k since the start is at least 2**(n+k).
            starts = [(w << k) + rng.getrandbits(k), (w << k) + rng.getrandbits(k),
                      3**a*(w+1)-1, 3**b*(w+1)-1]
            x, y, u, v = [hit(t, 12*(n+k)) for t in starts]
            assert min(x, y, u, v) >= 0
            uniform += x != y
            ordered += u != v
            hits += x
        print(n, k, trials, uniform, ordered, hits, flush=True)


if __name__ == "__main__":
    print("high bits, low bits, trials, uniform splits, list splits, first hits")
    compare()
