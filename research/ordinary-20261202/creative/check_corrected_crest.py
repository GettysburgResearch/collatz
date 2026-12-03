"""Exact corrected-label Sidon certificate for the 14/5 native crest threshold."""

from collections import defaultdict
from fractions import Fraction
from functools import cache
from itertools import combinations_with_replacement, product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "cycles"))
from check_isolated_ones import log_bounds, require

N = 8192
ALL = (1 << N) - 1
SCALE = 10**9
GAMMA = 1584962501
STEP = N * (GAMMA - SCALE) // SCALE
ARC = ((1 << 10) - 1) << 2614
CORRECTION = {4: 4, 5: 7, 9: 5, 10: 6, 11: 9, 18: 3, 19: 0}


def log_interval(value):
    lo, hi = log_bounds(Fraction(value))
    lo2, hi2 = log_bounds(Fraction(2))
    require(value >= 1, "positive log interval")
    lower, upper = SCALE*lo/hi2, SCALE*hi/lo2
    return lower.numerator // lower.denominator, -(-upper.numerator // upper.denominator)


def circular_bins(lo, hi):
    # Each genuine column's log angle is within one part per million
    # of the base fraction. Two full cells at either endpoint suffice.
    left = max(0, lo*N//SCALE - 2)
    right = min(N, -(-hi*N//SCALE) + 2)
    return ((1 << (right-left))-1) << left if right > left else 0


def rotate(mask, count):
    return ((mask << count) & ALL) | (mask >> (N-count))


def advance(mask):
    return rotate(mask, STEP) | rotate(mask, STEP+1)


def reverse(mask):
    return rotate(mask, N-STEP) | rotate(mask, N-STEP-1)


def histories():
    gamma_lo, gamma_hi = log_interval(3)
    require(GAMMA-1 <= gamma_lo and gamma_hi <= GAMMA+1, "surrogate rotation")
    require((GAMMA-SCALE-2)*N//SCALE == (GAMMA-SCALE+2)*N//SCALE == STEP,
            "actual shift lies between the two grid shifts")
    ceiling = log_interval(Fraction(16, 3))[1] + 4
    crest = log_interval(Fraction(30, 7))[0] - 4
    values = {0: (0, ceiling, 0)}
    for length in (1, 2):
        result = {}
        for word, (low, high, residue) in values.items():
            for e in (1, 2):
                next_word = word + ((e-1) << (length-1))
                suf_low, suf_high, _ = values[next_word >> 1]
                lo = max(0, suf_low, low + GAMMA - e*SCALE - 4)
                hi = min(ceiling, suf_high, high + GAMMA - e*SCALE + 4)
                if length == 2 and next_word == 0:
                    lo = max(lo, crest)
                modulus = 3**length
                result[next_word] = lo, hi, (3*residue+1)*pow(2, -e, modulus) % modulus
        values = result
    labels = {}
    l_lo, l_hi = log_interval(Fraction(15, 4))
    for w, (lo, hi, r) in values.items():
        for c in (1, 2, 4):
            offset = (c.bit_length()-1)*SCALE
            phase = circular_bins(lo + offset - l_hi, hi + offset - l_lo)
            if phase:
                labels[4*c+w] = phase, c*(r-1)*pow(4, -1, 9) % 9
    return labels


LABELS = histories()
WINDING = {1: circular_bins(0, 2*SCALE-GAMMA+2),
           2: circular_bins(2*SCALE-GAMMA-2, SCALE)}


@cache
def arm_edges(state, winding):
    c, w = divmod(state, 4)
    answer = []
    for e in (1, 2):
        if e == 1 and c == 1:
            continue
        nxt, rem = divmod(c << e, 1 << winding)
        new_state = 4*nxt + (w >> 1) + 2*(e-1)
        if rem or new_state not in LABELS:
            continue
        answer.append((new_state, c//2 if e == 1 else 0, c if e == 1 else 2*c))
    return answer


def signed(items):
    return items[0]+items[1]-items[2]-items[3]


def canonical(arms, value):
    a, b = sorted(arms[:2]), sorted(arms[2:])
    if value < 0 or (value == 0 and a > b):
        return tuple(b+a), -value
    return tuple(a+b), value


@cache
def support(arms):
    a,b,c,d = arms
    return LABELS[a][0] & LABELS[b][0] & LABELS[c][0] & LABELS[d][0]


@cache
def edges(state, winding):
    arms, value = state
    result = set()
    for choice in product(*(arm_edges(a, winding) for a in arms)):
        after, digits, moduli = zip(*choice)
        d = signed(digits)
        if (value-d) % min(moduli):
            continue
        nxt, rem = divmod(3*value+d, 1 << winding)
        if rem or (nxt - signed([LABELS[a][1] for a in after])) % 9:
            continue
        result.add(canonical(after, nxt))
    return result


def reachable():
    pairs = list(combinations_with_replacement(LABELS, 2))
    seen = {}
    for a, b in product(pairs, repeat=2):
        arms, h = canonical(a+b, 0)
        if signed([LABELS[t][1] for t in arms]) % 9 == 0 and support(arms):
            seen[arms, h] = support(arms)
    fresh = seen.copy()
    while fresh:
        later = defaultdict(int)
        for state, mask in fresh.items():
            for b, calendar in WINDING.items():
                positions = advance(mask & calendar)
                if not positions:
                    continue
                for nxt in edges(state, b):
                    cells = positions & support(nxt[0]) & ~seen.get(nxt, 0)
                    if cells:
                        require(nxt[1] <= 9, "a transition exits the verified carry range")
                        later[nxt] |= cells
        for state, mask in later.items():
            seen[state] = seen.get(state, 0) | mask
        fresh = later
    return seen


def cyclic_part(seen):
    while True:
        outgoing = {}
        for state, mask in seen.items():
            keep = 0
            for b, calendar in WINDING.items():
                ends = 0
                for nxt in edges(state, b):
                    ends |= seen.get(nxt, 0)
                keep |= mask & calendar & reverse(ends)
            if keep:
                outgoing[state] = keep
        incoming = defaultdict(int)
        for state, mask in outgoing.items():
            for b, calendar in WINDING.items():
                positions = advance(mask & calendar)
                if positions:
                    for nxt in edges(state, b):
                        cells = positions & outgoing.get(nxt, 0)
                        if cells:
                            incoming[nxt] |= cells
        if incoming == seen:
            return seen
        seen = incoming


if __name__ == "__main__":
    reached = reachable()
    viable = cyclic_part(reached)
    uncorrected = 0
    for (arms, h), mask in viable.items():
        if h:
            uncorrected |= mask
        if mask & ARC:
            require(h == signed([CORRECTION.get(a, 0) for a in arms]),
                    "corrected series must vanish on the entire arc")
    require(uncorrected == ALL, "positive control for the uncorrected series")
    require(10*2000 > 2*N, "arc exceeds twice the sparse-recurrence minimum")
    print(len(reached), "reachable carry states and", len(viable), "after cyclic pruning")
    print("raw nonzero on all", N, "cells; corrected identity on [2614,2624)")
