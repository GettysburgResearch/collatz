"""Reconstruct the two byte tables independently of Lean 4.36 and compare."""
from pathlib import Path
import re


def clear(i):
    return all((i >> j) % 4 != 3 for j in range(2, 8))


def table():
    allowed = [i for i in range(512) if clear(i)]
    caps = [2 * int(clear(i)) for i in range(512)]
    # Targets in each relevant congruence class. An edge with halving
    # multiplier a reads at most two classes from the three possible carries.
    edges = []
    for i in allowed:
        for a in (2, 4, 8, 16, 32, 64):
            residues = {((3 * i + c) % 512) // a for c in range(3)}
            for j in allowed:
                if j % (512 // a) in residues:
                    edges.append((i, a, j))
    # Least fixed point above the starting caps. All updates are monotone.
    while True:
        old = caps.copy()
        for i, a, j in edges:
            top = min(caps[i], (3 * i) % 512 + 3)
            caps[j] = max(caps[j], (3 * top + 3 + a - 1) // a)
            if caps[j] > 59:
                raise ValueError("cap bound exceeded")
        if old == caps:
            break
    lows = [255] * 512
    for a in (2, 4, 8, 16, 32, 64):
        size = 512 // a
        for i in allowed:
            k = size + i % size
            lows[k] = min(lows[k], caps[i])
    for i in allowed:
        v = (3 * i) % 512
        guard = (3 * v + 9 <= 512 or
                 512 + 3 * caps[i] <= 3 * v <= 1024 - 9 or
                 1024 + 3 * caps[i] <= 3 * v)
        if not (guard and caps[i] >= 2):
            raise ValueError("bad guard at %d" % i)
        for a in (2, 4, 8, 16, 32, 64):
            for c in range(3):
                k = 512 // a + ((3 * i + c) % 512) // a
                if 3 * min(caps[i], v + 3) + 3 > a * lows[k]:
                    raise ValueError("bad transfer at %d" % i)
    print(len(allowed), "clear slices,", len(edges), "candidate edges,",
          min(caps[i] for i in allowed), "through", max(caps), "cap range")
    return caps, lows


def main():
    path = Path(__file__).with_name("SevenBand.lean")
    encoded = re.findall(r"\(0x([a-f0-9]+) >>>", path.read_text(encoding="utf-8"))
    if [int(x, 16) for x in encoded] != [
        int.from_bytes(bytes(t), "little") for t in table()
    ]:
        raise ValueError("table bytes differ")
    print("Both byte tables match SevenBand.lean")


if __name__ == "__main__":
    main()
