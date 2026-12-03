"""Verify the physical paths and independently lift arbitrary finite schedules."""

import random


def require(condition, message):
    if not condition:
        raise ValueError(message)


def advance(x, clocks):
    odds = 0
    for _ in range(clocks):
        odd = x % 2
        odds += odd
        x = (3*x+1)//2 if odd else x//2
    return x, odds


def parameters(source, target, laps):
    if target == "A":
        require(laps >= (2 if source == "B" else 1), "short three-clock switch")
        return 3*laps, 2*laps, 32 if source == "B" else 0
    require(laps >= 1, "empty eleven-clock switch")
    return 11*laps, 7*laps, -32 if source == "A" else 0


def pair(state, value):
    return (value-5, value-10) if state == "A" else (value-37, value-41)


def initial(schedule, valuation, high_lift):
    state = "A"
    blocks = []
    for next_state, laps in schedule:
        blocks.append(parameters(state, next_state, laps))
        state = next_state
    residue = 26 if state == "A" else 25
    modulus = 32
    for ticks, odds, offset in reversed(blocks):
        residue = offset + (1 << ticks)*((residue*pow(3**odds, -1, modulus)) % modulus)
        modulus <<= ticks
        residue %= modulus
    # M + 5 is the first parameter, and M = 3^valuation modulo 3^(valuation+1).
    ternary = 3**(valuation+1)
    lift = ((3**valuation+5-residue)*pow(modulus, -1, ternary)) % ternary
    M = residue + modulus*(lift + high_lift*ternary) - 5
    require(M > 5 and M % 2 == 1, "invalid positive odd source")
    require(M % ternary == 3**valuation, "incorrect exact ternary valuation")
    return M


def replay(M, schedule):
    state, coord = "A", M+5
    x, y = pair(state, coord)
    total_ticks = total_odds = 0
    for next_state, laps in schedule:
        ticks, odds, offset = parameters(state, next_state, laps)
        require((coord-offset) % 2**ticks == 0, "failed dyadic guard")
        coord = 3**odds*((coord-offset)//2**ticks)
        x, nx = advance(x, ticks)
        y, ny = advance(y, ticks)
        require(nx == ny == odds and (x,y) == pair(next_state, coord),
                "incorrect ordinary switch or grade")
        state = next_state
        total_ticks += ticks
        total_odds += odds
    require(coord % 32 == (26 if state == "A" else 25), "failed final guard")
    x, nx = advance(x, 5)
    y, ny = advance(y, 5)
    require(x == y and nx == ny == 1, "final ordinary merge failed")
    g = (M-5)//2
    y, ny = advance(g, total_ticks+4)
    require(y == x and ny == total_odds+1 and 2*g+1 < M,
            "missing strict smaller original representative")


def run():
    rng = random.Random(20261202)
    cases = []
    for first in ("A", "B"):
        for second in ("A", "B"):
            for a in (2, 3, 12, 30):
                for b in (2, 7, 13):
                    cases.append([(first,a),(second,b)])
    for length in (3, 8, 26):
        for _ in range(12):
            cases.append([(rng.choice("AB"),rng.randint(2,11)) for _ in range(length)])
    cases.append([("A",1),("B",1),("A",2)]*12)
    for i, schedule in enumerate(cases):
        M = initial(schedule, i % 11 + 1, i % 3 + 1)
        replay(M, schedule)
    print(f"{len(cases)} CRT-built positive schedules; all transitions, grades, and smaller sources verified.")


if __name__ == "__main__":
    run()
