"""Exact positive shortcuts, direct reverse exploration, and a budget violation."""


def shortcut(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def valuation(value, prime):
    exponent = 0
    while value % prime == 0:
        value //= prime
        exponent += 1
    return exponent


def check(condition, message):
    if not condition:
        raise ValueError(message)


def check_reverse(source, clock_limit):
    height = valuation(source, 3)
    target = source
    visited = 0
    for index in range(valuation(source + 1, 2) + 1):
        level = [(target, 0)]
        for raw in range(clock_limit + 1):
            next_level = []
            for ancestor, odd in level:
                check(ancestor >= source or odd > index + height,
                      (source, index, ancestor, raw, odd))
                visited += 1
                next_level.append((2 * ancestor, odd))
                if ancestor % 3 == 2:
                    next_level.append(((2 * ancestor - 1) // 3, odd + 1))
            level = next_level
        target = shortcut(target)
    return visited


def main():
    count = sum(check_reverse(source, 14) for source in range(3, 3072, 6))
    for exponent in range(4, 182, 2):
        mersenne = 2 ** exponent - 1
        base = mersenne // 3
        upper = mersenne
        for clock in range(exponent):
            check(base > 1 and upper >= mersenne and upper % 2, (exponent, clock))
            base = shortcut(base)
            upper = shortcut(upper)
        check(base == 1 and upper == 3 ** exponent - 1, exponent)
        predecessor_crest = 3 ** (exponent - 1) - 1
        check(shortcut(shortcut(predecessor_crest)) == shortcut(shortcut(upper)), exponent)
        height = valuation(mersenne, 3)
        check(height == 1 + valuation(exponent, 3), exponent)
        witness = 2 ** height * (mersenne // 3 ** height) - 1
        value = witness
        for _ in range(height):
            check(value % 2, (exponent, value))
            value = shortcut(value)
        check(value == mersenne - 1, exponent)
        check(height < 2 or witness < (mersenne - 1) // 2, exponent)
        check(height < 3 or witness < mersenne // 3, exponent)

    source = 459759
    target = shortcut(2 ** 20 - 1)
    value = source
    odd = 0
    for clock in range(22):
        check(value != target, clock)
        odd += value % 2
        value = shortcut(value)
    check((value, target, odd) == (1572863, 1572863, 15), (value, target, odd))
    print(f"{count} positive reverse sites; 89 complete rank-one pairs; "
          "22-clock unrestricted counterexample")


if __name__ == "__main__":
    main()
