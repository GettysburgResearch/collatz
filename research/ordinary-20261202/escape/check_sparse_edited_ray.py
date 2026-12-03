"""Check finite arithmetic for SPARSE_EDITS_AND_ESCAPING_RAYS.md."""


PHASES = (35, 37, 41, 43, 47, 49, 53, 55, 59, 61)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def shortcuts(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def odd_depth_to_one(n):
    odds = 0
    for _ in range(500):
        if n == 1:
            return odds
        odds += n % 2
        n = shortcuts(n)
    raise ValueError("small terminal did not reach one")


def ternary_discrete_log(target, power):
    exponent = int(target % 3 == 2)
    modulus = 3
    order = 2
    for _ in range(1, power):
        modulus *= 3
        lifts = [e for e in (exponent, exponent + order, exponent + 2 * order)
                 if pow(2, e, modulus) == target % modulus]
        require(len(lifts) == 1, "nonunique ternary lift")
        exponent = lifts[0]
        order *= 3
    return exponent, order


def next_mark(previous, blocks, even_prefix=0):
    # Select the least dyadic terminal phase reaching the exact rational cutoff.
    numerator = 54 * 27**blocks * (11 * previous + 23)
    denominator = (55 * 16**blocks) << even_prefix
    choices = []
    for terminal in PHASES:
        clock = ((numerator - 1) // (denominator * terminal)).bit_length()
        choices.append((terminal << clock, clock, terminal))
    scale, clock, terminal = min(choices)
    require(numerator <= scale * denominator, "short terminal phase")
    require(20 * scale * denominator <= 23 * numerator, "long terminal phase")

    power = 3 * blocks + 3
    modulus = 3**power
    target = (pow(2, clock, modulus) * terminal + 174 * pow(11, -1, modulus)) % modulus
    residue, order = ternary_discrete_log(target, power)
    first = (clock + 2) // 3
    a = first + (residue - first) % order
    require(3 * a <= 2 * clock, "middle third lacks phase")
    b = clock - a
    middle, remainder = divmod((terminal << b) - 1, 3)
    require(remainder == 0, "noninteger penultimate odd site")
    mark, remainder = divmod((middle << a) - 1, 3)
    require(remainder == 0, "noninteger mark")
    require(3 * mark + 1 == middle << a and 3 * middle + 1 == terminal << b,
            "ordinary terminal relations")
    packet, remainder = divmod(11 * mark + 23, 27**blocks)
    require(remainder == 0 and packet % 3 == 0, "terminal cylinder")
    launch, remainder = divmod(16**blocks * packet - 23, 11)
    require(remainder == 0, "noninteger launch")
    output = launch << even_prefix
    require(previous < output and 2 * output < 3 * previous + 1, "illegal splice size")
    require(previous < mark and output % 3 == 2, "nonincreasing marks or bad image residue")
    require((output - shortcuts(previous)) % (1 << even_prefix) == 0, "binary lookahead")
    require(output != shortcuts(previous), "unmodified splice")
    for _ in range(even_prefix):
        require(output % 2 == 0, "non-even prefix")
        output = shortcuts(output)
    require(output == launch, "incorrect prefixed launch")
    require(launch % 6 == mark % 6 == 5 and mark % 4 == 1, "odd output residues")

    cursor = launch
    for valuation in (1, 2, 1) * blocks:
        require(launch <= cursor < mark and cursor % 2 == 1, "odd intermediate escaped interval")
        numerator = 3 * cursor + 1
        require(numerator % (2 << valuation) == 1 << valuation, "false odd valuation")
        cursor = numerator >> valuation
    require(cursor == mark, "genuine blocks missed mark")
    return mark


def true_block_count(mark):
    log_floor = mark.bit_length() - 1
    blocks = 0
    while 3**(6 * (blocks + 1)) <= log_floor:
        blocks += 1
    return blocks


def main():
    depths = tuple(odd_depth_to_one(d) for d in PHASES)
    require(depths == (3, 6, 40, 9, 38, 7, 2, 41, 10, 5), "finite tails")
    for d, successor in zip(PHASES, (*PHASES[1:], 2 * PHASES[0])):
        require(20 * successor <= 23 * d, "phase cover")

    for y in range(1, 16385):
        if y % 3 == 0:
            continue
        exponent = next(e for e in range(4, 10) if (2**e * y) % 9 == 4)
        ancestor = (2**exponent * y - 1) // 3
        require(ancestor > y and ancestor % 6 == 1, "protection edge")
        cursor = ancestor
        for _ in range(exponent):
            cursor = shortcuts(cursor)
        require(cursor == y, "protected path to even or odd target")

    cases = []
    for bits in (66004, 550000):  # Both are four modulo six.
        require(bits % 6 == 4, "initial standard mark")
        mark = ((1 << bits) - 1) // 3
        count = true_block_count(mark)
        for _ in range(10):
            mark = next_mark(mark, true_block_count(mark))
        cases.append((bits, count))
    # Exercise three blocks at a convenient seed without claiming this packet
    # length is the inductive selector at this smaller replay height.
    next_mark(((1 << 1200004) - 1) // 3, 3)
    prefix_mark = ((1 << 1200004) - 1) // 3
    for _ in range(3):
        prefix_mark = next_mark(prefix_mark, 3, even_prefix=2)
    print(f"10 consecutive edits at each of (initial exponent, blocks) {cases}; "
          "a separate three-block packet; three two-halving splices; 10 terminal tails; protected edges through 16384")


if __name__ == "__main__":
    main()
