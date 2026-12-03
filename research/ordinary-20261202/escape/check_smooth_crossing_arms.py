"""Replay both physical smooth visitors on the complete signed crossing cylinder."""


def require(condition, name):
    if not condition:
        raise ArithmeticError(name)


def step(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def advance(value, clocks):
    for _ in range(clocks):
        value = step(value)
    return value


def main():
    branches = [0, 0]
    for h in range(4, 130):
        seen = set()
        # 2^h B - 5 must be a positive multiple of 9; this covers both odd B mod 4.
        for b in range(1, 150, 2):
            r = (b << h) - 5
            if r % 9:
                continue
            k = 3 ** (h - 3) * b
            require(advance(r // 9, h) == b, "zero pilot")
            require(advance(r // 3, h) == 3 * k - 1, "upper neighboring crest")
            require(advance(r - 1, h) == k - 1, "native crest")
            if h >= 7:
                require(advance(3 * r, h) == k // 3 - 1, "lower neighboring crest")
                witness = r // 3 if k % 4 == 3 else 3 * r
                require(advance(witness, h + 2) == advance(r - 1, h + 2), "merger")
                branches[k % 4 == 3] += 1
            seen.add(k % 4)
        require(seen == {1, 3}, "both possible remainder classes")
    for v in range(1000):
        r = 8 * v + 7
        require(advance(r - 1, 3) == advance(3 * r, 3), "seven modulo eight")
    print("verified complete shells through depth 129; both merger choices", branches)


if __name__ == "__main__":
    main()
