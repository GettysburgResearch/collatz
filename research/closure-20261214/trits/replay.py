"""Exact finite checks of the single clock criterion in Crossing.lean.

By the positive inverse argument in README.md, odd sources 1 <= x < g
exhaust all possible words in the window, with no duplication.
"""
from __future__ import annotations

from dataclasses import dataclass


@dataclass(frozen=True)
class Hit:
    x: int
    y: int
    t: int


def hits(g: int) -> list[Hit]:
    """Relax only the cutoff g >= 64 to allow the small obstruction at 32."""
    assert g >= 32 and not (g & (g - 1))
    q = pow(3, g)
    found = []
    for x in range(1, g, 2):
        y = x
        t = 0
        charge = 0
        for _ in range(g):
            if y == 1:  # Stays at 1, below the endpoint cutoff.
                break
            z = 3 * y + 1
            a = (z & -z).bit_length() - 1
            y = z >> a
            charge = 3 * charge + (1 << t)
            t += a
        else:
            assert (y << t) == x * q + charge
            assert y & 1 and g <= t
            if g < 4 * y and g * q < (y << (t + 1)) < 2 * g * q:
                assert y < q and (1 << t) < 4 * q
                found.append(Hit(x, y, t))
    return found


if __name__ == "__main__":
    assert __debug__, "please replay with assertions enabled"
    assert hits(32) == [Hit(27, 3077, 44)]
    print("g=32 (relaxed): x=27, y=3077, t=44")
    for e in range(6, 13):
        g = 1 << e
        assert hits(g) == []
        print(f"g={g}: all {g // 2} odd sources checked, no hits")
