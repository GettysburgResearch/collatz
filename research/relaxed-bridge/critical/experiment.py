"""The finite experiment in Speeds.md. A histogram does not decide a limit."""

import argparse
from collections import Counter
from fractions import Fraction
from math import log2
from random import Random


def shortcut(x):
    return (3*x + 1)//2 if x & 1 else x//2


def advance(x, t):
    if t < 0:
        raise ValueError("negative time")
    while t and x > 2:
        x = shortcut(x)
        t -= 1
    if x <= 2 and t % 2:
        x = 3-x
    return x


def sample(m, bits, precision, n, speed):
    if m < 2 or n < 10*m or precision < 2*m or speed < 0:
        raise ValueError("use m >= 2, time >= 10m and at least 2m input bits")
    if bits < 0 or bits >= 2**precision:
        raise ValueError("fractional part does not fit the bit budget")
    hist = Counter()
    for s in range(m, 2*m):
        x = (2**precision + bits) >> (precision-s)
        t = n + speed.numerator*(s-m)//speed.denominator
        hist[advance(x, t)] += 1
    return hist


def stats(hist):
    total = sum(hist.values())
    collision = Fraction(sum(v*v for v in hist.values()), total*total)
    entropy = sum(v/total * log2(total/v) for v in hist.values())
    return len(hist), total-hist[1]-hist[2], collision, entropy


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("m", type=int, nargs="+", help="prefix window sizes")
    ap.add_argument("--seed", type=int, default=29, help="reproducible pseudorandom input")
    ap.add_argument("--bits", type=str, help="binary fraction digits, overrides seed")
    ap.add_argument("--time", type=int, help="common base date (default 10m)")
    ap.add_argument("--speed", nargs="+", help="nonnegative rational speeds, e.g. 0 1 5/2")

    args = ap.parse_args()
    if min(args.m) < 2:
        ap.error("window sizes must be >= 2")
    precision = 2*max(args.m)
    if args.bits is not None:
        if set(args.bits)-set("01") or len(args.bits) < precision:
            ap.error(f"provide at least {precision} binary digits")
        bits = int(args.bits[:precision], 2)
    else:
        rng = Random(args.seed)
        size = 4*((precision+31)//32)
        bits = int.from_bytes(rng.randbytes(size), "big")
        bits >>= 8*size-precision
    try:
        speeds = [Fraction(s) for s in args.speed or ["0", "1"]]
    except (ValueError, ZeroDivisionError):
        ap.error("use rational speeds with nonzero denominator")
    if min(speeds) < 0:
        ap.error("only nonnegative observation speeds are supported")
    if args.time is not None and args.time < 10*max(args.m):
        ap.error("time must be at least ten times the largest window size")
    print("m,time,speed,states,outside_cycle,collision,entropy_bits,entropy_over_log2_m")
    for m in args.m:
        n = args.time or 10*m
        for v in speeds:
            h = sample(m, bits, precision, n, v)
            states, other, p, entropy = stats(h)
            print(f"{m},{n},{v},{states},{other},{p},{entropy:.8f},{entropy/log2(m):.8f}")


if __name__ == "__main__":
    main()
