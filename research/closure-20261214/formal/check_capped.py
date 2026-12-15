"""Exhaustive eight-gap clock check in CAPPED.md, using exact integers."""


def endpoint_masks(gap_count, terminal):
    """Entry y is a bitset of attainable total clocks from y modulo 3^(n+1)."""
    masks = [int(i == terminal) for i in range(3)]
    for _ in range(gap_count):
        new = [0] * (3 * len(masks))
        for y in range(len(new)):
            if not y % 3:
                continue
            for gap in range(1, 7):
                z, rem = divmod((y << gap) - 1, 3)
                if rem == 0:
                    new[y] |= masks[z % len(masks)] << gap
        masks = new
    return masks


def main():
    for terminal in (1, 2):
        masks = endpoint_masks(8, terminal)
        common = (1 << 49) - 1
        for y, clocks in enumerate(masks):
            if y % 3:
                common &= clocks
        totals = [i for i in range(49) if (common >> i) & 1]
        if totals != [26, 27, 28, 29]:
            raise AssertionError((terminal, totals))
        print(f"Terminal {terminal}, all 13122 unit classes, common totals {totals}")


if __name__ == "__main__":
    main()

