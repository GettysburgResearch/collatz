"""Two-step grade gain through a multiple of 2^13, despite one forced bit."""
from functools import lru_cache


@lru_cache(None)
def win(r, b, k, available):
    if r <= -2:
        return True
    if k < r + 2:
        return False
    m = 1 << k
    if b % 2:
        # Lower-count arm even, then lower-count arm odd.
        children = ((r + 1, 3*b + 1), (r - 1, b - pow(3, r - 1, m)))
    else:
        children = ((r, b), (r, 3*b + 1 - pow(3, r, m)))
    states = [(s, (z % m)//2, k - 1) for s, z in children]
    if available and not all(win(*v, False) for v in states):
        return False
    return any(win(*v, available) for v in states)


if __name__ == "__main__":
    if pow(3, 2**13, 2**15) != 1:
        raise RuntimeError("unexpected order")
    for k in (14, 15):
        bad = [b for b in range(1, 1 << k, 2) if not win(0, b, k, True)]
        print(k, len(bad), bad[:10])
        if k == 15 and bad:
            raise RuntimeError("two-step gain failed")
