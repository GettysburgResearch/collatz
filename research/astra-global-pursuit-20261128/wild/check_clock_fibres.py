"""Finite exact checks for fixed-calendar source rows and real cylinder gaps."""
from fractions import Fraction as Q
from itertools import combinations
import json


def require(ok, msg):
    if not ok:
        raise RuntimeError(msg)


def candidates(k, d):
    for split in combinations(range(1, d), k - 1):
        partial = split + (d,)
        beta = sum((Q(3 ** j, 2 ** t) for j, t in enumerate(partial)), Q(0))
        yield partial, beta


def multichild_controls():
    # Group a full eighth-depth population by the true target class and
    # a prescribed unit source residue, to include nontrivial crossings.
    k, d = 8, 16
    scale = Q(3**k, 2**d)
    modulus = 3**(k+1)
    F = Q(3)
    L = 2*F + 1
    groups = {}
    for times, beta in candidates(k, d):
        if beta > F:
            continue
        for v in (1, 2):
            value = beta + scale*v
            cls = value.numerator * pow(value.denominator, -1, modulus) % modulus
            groups.setdefault((cls, v), []).append(beta)
    counts = []
    for (cls, v), values in groups.items():
        target = cls if cls % 2 else cls + modulus
        # Keep target sufficiently large while preserving its odd class.
        target += 2 * modulus
        kept = []
        for beta in sorted(values):
            source = (target - beta) / scale
            require(source.denominator == 1 and source > 0 and source % 3 == v,
                    "prescribed positive source in eighth block")
            if not kept or beta - kept[-1] >= (L+1)*scale:
                kept.append(beta)
        require(all(vv - (uu + L*scale) >= scale for uu, vv in zip(kept, kept[1:])),
                "nontrivial separated children")
        counts.append(len(kept))
    require(max(counts) >= 3, "three separated genuine children")
    return {"multiple_child_rows": sum(c >= 2 for c in counts),
            "triple_child_rows": sum(c >= 3 for c in counts)}


def run():
    rows = addresses = intervals = 0
    nonempty_layers = 0
    # Finite F and calendar here illustrate the geometry only.
    F = Q(8)
    L = 2 * F + 1
    for k in (3, 4, 5, 6):
        d = 2 * k
        scale = Q(3 ** k, 2 ** d)
        words = tuple(candidates(k, d))
        for y in range(25, 90, 2):
            if y % 3 == 0:
                continue
            for target_residue in (1, 2):
                rows += 1
                entries = []
                for times, beta in words:
                    x = (y - beta) / scale
                    if x.denominator != 1 or x % 3 != target_residue or beta > F:
                        continue
                    source = int(x)
                    cur = source
                    gaps = []
                    for _ in range(k):
                        val = 3 * cur + 1
                        gap = (val & -val).bit_length() - 1
                        cur = val >> gap
                        gaps.append(gap)
                    expect = tuple(b-a for a, b in zip((0,) + times, times))
                    require(cur == y and tuple(reversed(gaps)) == expect, "physical clock")
                    require((y - F) <= scale*source <= y, "translated interval")
                    entries.append((beta, source))
                    addresses += 1
                entries.sort()
                require(all(b[0] - a[0] >= 6*scale for a, b in zip(entries, entries[1:])),
                        "fixed terminal residue spacing")
                kept = []
                for beta, source in entries:
                    if not kept or beta - kept[-1] >= (L+1)*scale:
                        kept.append(beta)
                if kept:
                    nonempty_layers += 1
                if scale < Q(1, 2):
                    require(all(0 <= t and t + L*scale <= L for t in kept), "nested")
                    require(all(v - (u + L*scale) >= scale for u, v in zip(kept, kept[1:])),
                            "strong separation")
                    intervals += len(kept)
    return {"exact_clock_residue_rows": rows, "checked_ordinary_addresses": addresses,
            "nonempty_finite_layers": nonempty_layers,
            "selected_separated_intervals": intervals}


if __name__ == "__main__":
    print(json.dumps(run() | multichild_controls(), sort_keys=True))
