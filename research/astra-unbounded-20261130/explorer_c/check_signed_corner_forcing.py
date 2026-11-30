"""Exact signed collision certificates for the finite corner-return tree."""

from dataclasses import asdict, dataclass
from functools import cache
import json


CYCLES = {1: (1, 1), 5: (3, 2), 17: (11, 7)}


def minus_step(m):
    return (3 * m - 1) // 2 if m % 2 else m // 2


def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def advance(x, length):
    count = 0
    for _ in range(length):
        count += x % 2
        x = step(x)
    return x, count


@cache
def signed_landing(m):
    """Compute a first landing; unknown cycles are outside this finite proof."""
    original = m
    t = u = 0
    seen = set()
    while m not in CYCLES:
        assert m not in seen and len(seen) < 10000, original
        seen.add(m)
        u += m % 2
        m = minus_step(m)
        t += 1
    return m, t, u


@dataclass(frozen=True)
class Mark:
    # The ordinary source at old corner B is 2**(H+s) * B - m.
    s: int
    m: int
    side: str

    def signature(self):
        root, t, u = signed_landing(self.m)
        ell, q = CYCLES[root]
        return root, q * (self.s - t) + ell * u


def common_date(first, second):
    root, t1, u1 = signed_landing(first.m)
    root2, t2, u2 = signed_landing(second.m)
    assert root == root2 and first.signature() == second.signature()
    ell, q = CYCLES[root]
    l1, l2 = t1 - first.s, t2 - second.s
    assert (l1 - l2) % ell == 0
    L = max(l1, l2)
    assert u1 + (L - l1) // ell * q == u2 + (L - l2) // ell * q
    # Replay the actual signed phases and odd counts at the claimed times.
    a = advance(-first.m, L + first.s)
    b = advance(-second.m, L + second.s)
    assert a == b and a[0] == -root
    H = max(2, -first.s, -second.s, L)
    # Also check a physical positive lift at two different integer gate seeds.
    for seed in (3, 7):
        x = 2 ** (H + first.s) * seed - first.m
        y = 2 ** (H + second.s) * seed - second.m
        if min(x, y) <= 0:
            continue
        assert advance(x, L + first.s) == advance(y, L + second.s)
    return L


def check_gap(m, s, ledger, gap):
    updated = {key: list(values) for key, values in ledger.items()}
    for stage in range(1, gap + 1):
        s += 1
        midpoint = 2 * m + 1
        side = "left" if stage < gap else "right"
        mark = Mark(s, midpoint, side)
        key = mark.signature()
        rivals = [a for a in updated.get(key, []) if a.side != side]
        if key[0] == 1 and key[1] < 0 and side == "right":
            # The prior corner supplies 2**(H-d)*B-1 at left for every
            # 1 <= d <= H. At the certified gate H>=L>=d.
            rivals.append(Mark(key[1], 1, "left"))
        if rivals:
            deadline, rival = min(
                ((common_date(mark, a), a) for a in rivals), key=lambda pair: pair[0]
            )
            return None, {
                "stage_in_rejected_gap": stage,
                "signed_cycle_root": key[0],
                "signature": key[1],
                "minimum_sufficient_H_for_this_certificate": max(2, deadline, -rival.s),
                "first_mark": asdict(mark),
                "opposite_mark": asdict(rival),
                "common_adjusted_date": deadline,
            }
        updated.setdefault(key, []).append(mark)
        m = 2 * m if stage < gap else midpoint
    return (m, s, updated), None


def forcing_tree(depth):
    left, right = Mark(0, 2, "left"), Mark(0, 1, "right")
    ledger = {mark.signature(): [mark] for mark in (left, right)}
    live = {(): (1, 0, ledger)}
    rejected = []
    live_counts = []
    for _ in range(depth):
        following = {}
        for prefix, state in live.items():
            for gap in (2, 4):
                candidate = (*prefix, gap)
                successor, cert = check_gap(*state, gap)
                if cert is None:
                    following[candidate] = successor
                else:
                    rejected.append({"rejected_prefix": candidate, **cert})
        live = following
        live_counts.append(len(live))
    assert sum(2 ** (depth - len(x["rejected_prefix"])) for x in rejected) + len(live) == 2**depth
    return {
        "depth": depth,
        "alphabet": [2, 4],
        "surviving_prefixes_at_depth": list(live),
        "covered_full_words": 2**depth - len(live),
        "first_rejection_certificates": len(rejected),
        "uniform_sufficient_even_H": 2 * ((max(x["minimum_sufficient_H_for_this_certificate"]
                                                for x in rejected) + 1) // 2),
        "survivor_counts_by_depth": live_counts,
        "complete_first_rejection_tree": rejected,
    }


def main():
    for root, (ell, q) in CYCLES.items():
        assert advance(-root, ell) == (-root, q)
    repeat = []
    for half_gap in range(1, 7):
        gap = 2 * half_gap
        m = 1
        for j in range(1, 25):
            m = 2**gap * m + 1
            root, t, u = signed_landing(m)
            if root == 1:
                assert t - u > j * gap
                repeat.append({"gap": gap, "repeat_count": j, "m": m, "tau": t,
                               "even_count": t-u, "sufficient_H": t - j*gap})
                break
        else:
            raise AssertionError(gap)
    tree = forcing_tree(12)
    assert tree["surviving_prefixes_at_depth"] == [
        (2, 4, 4, 4, 4, 2, 2, 2, 4, 4, 2, 2)
    ]
    cover = forcing_tree(129)
    assert not cover["surviving_prefixes_at_depth"]
    return {"signed_cycles_length_and_odd_count": CYCLES,
            "fixed_following_gap_exclusions": repeat,
            "forced_prefix_tree": tree,
            "full_cover_tree": cover}


if __name__ == "__main__":
    print(json.dumps(main(), indent=2))
