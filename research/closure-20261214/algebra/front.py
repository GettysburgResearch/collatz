"""Exact finite checks of FRONT.md. Run with Python 3.11+, no packages."""
from collections import Counter
from math import comb
import sys


def queue(rows, H):
    """Return best gap clock and numerator for each unit modulo 3H."""
    assert len(rows) == 2 * H // 3
    out = {}
    limits = {r: 0 for r in rows}
    z = 1
    keys = []
    for j in range(1, H + 1):
        z = 4*z % (3*H)
        r = (z - 1) // 3
        if r % 3:
            t, c = rows[r]
            keys.append((t+2*j, -(3*c+(1 << t)), j, r))
        else:
            keys.append(None)
    assert z == 1
    # Scan two consecutive periods backwards to initialize the suffix minimum.
    best = None
    inv4 = pow(4, -1, 3*H)
    for i in range(2*H - 1, -1, -1):
        z = z*inv4 % (3*H)
        k = keys[i % H]
        if k:
            t, c, j, r = k
            k = (t+2*(i//H)*H, c, j+(i//H)*H, r)
            if best is None or k[:2] < best[:2]:
                best = k
            else:
                assert k[:2] != best[:2]
        if i < H:
            a, b, j, r = best
            out[z] = (a-2*i, -b)
            out[2*z % (3*H)] = (a-2*i-1, -b)
            limits[r] += 1
    assert len(out) == 2*H and sum(limits.values()) == H
    return out, limits


def brute(rows, H, h):
    out = {}
    for y in range(1, 3*H):
        if y % 3:
            choices = []
            for a in range(1, 4*h+3):
                if ((y << a) - 1) % 3:
                    continue
                r = (((y << a)-1)//3) % H
                if r in rows:
                    t, c = rows[r]
                    choices.append((t+a, -(3*c+(1 << t))))
            t, c = min(choices)
            out[y] = (t, -c)
    return out


def qy(H, rows):
    for r, (t, c) in rows.items():
        y = r if r & 1 else r+H
        q, rem = divmod((y << t)-c, H)
        assert not rem and 0 < q < 2 << t and q & 1
        yield r, t, q, y


def verify(hmax=10):
    H = 3
    rows = {1: (2, 1), 2: (1, 1)}
    minimum = 1
    for h in range(1, hmax+1):
        tmax = max(t for t, c in rows.values())
        weights = Counter(t for t, c in rows.values())
        assert all(cnt <= comb(t-1, h-1) for t, cnt in weights.items())
        new = min(q for r, t, q, y in qy(H, rows))
        assert new >= minimum
        minimum = new
        nxt, limits = queue(rows, H)
        if h <= 7:
            assert nxt == brute(rows, H, h)
        active = sum(bool(d) for d in limits.values())
        print(h, len(rows), tmax, minimum, active, max(limits.values()))
        size = max(t+2*limits[r] for r, (t, c) in rows.items())
        # Exact sum of surviving dyadic masses.
        assert sum(1 << (size-t) for t, c in nxt.values()) == sum(
            (1 << (size-t)) - (1 << (size-t-2*limits[r]))
            for r, (t, c) in rows.items())
        for r, t, q, y in qy(H, rows):
            d = limits[r]
            if d:
                assert (2*y) % (3*H) != 0
            for a in range(1, 2*d+1):
                z = ((1 << (a-1)) - (3*y+1)//2)*pow(3*H, -1, 1 << a) % (1 << a)
                X = q + (z << (t+1))
                Y = (3*(y+2*H*z)+1) >> a
                assert Y & 1 and 0 < Y < 6*H and Y % 3
                assert nxt[Y % (3*H)] == (t+a, (Y << (t+a))-3*H*X)
        rows, H = nxt, 3*H


if __name__ == "__main__":
    verify(int(sys.argv[1]) if len(sys.argv) > 1 else 10)
