"""Replay the three positive small-cofactor witnesses at the ternary 590 control."""


def require(condition, explanation):
    if not condition:
        raise ValueError(explanation)


def run(value, steps):
    odd = 0
    for _ in range(steps):
        if value % 2:
            odd += 1
            value = (3 * value + 1) // 2
        else:
            value //= 2
    return value, odd


def positive_control(depth):
    # The first five native Mersenne steps and the 17-step signed lift
    # require only five binary factors. Put a larger power in each control.
    modulus = 3**depth
    twos = 2**250
    return twos * (590 * pow(twos, -1, modulus) % modulus + modulus)


def check_short():
    depth = 143
    target = positive_control(depth)
    require(run(47 * 3**28, 211) == (2**12 * 590 - 552, 115), "short pilot")
    require(run(-552, 17) == (-1, 5), "signed pilot")
    cofactor = 47 + 2**223 * ((target - 590) // 3**depth)
    source = 3**28 * cofactor
    require(run(source, 211) == (2**12 * target - 552, 115), "short first leg")
    require(run(source, 228) == (run(target - 1, 5)[0], 120), "short positive merge")
    require(47 * 3**depth < 590 * 2**223, "short slope lower bound")
    require(12 * 2**223 < 3**depth and 0 < 12 * cofactor < target, "short floor")
    print("143 trits: physical times 228 and 5, cofactor below N/12")


def check_direct(coefficient, valuation, steps, odd, denominator):
    depth = odd + valuation
    target = positive_control(depth)
    require(run(coefficient * 3**valuation, steps) == (589, odd), "direct pilot")
    cofactor = coefficient + 2**steps * ((target - 590) // 3**depth)
    require(run(3**valuation * cofactor, steps) == (target - 1, odd), "direct lift")
    require(denominator * coefficient < 590, "direct constant bound")
    require(denominator * 2**steps < 3**depth, "direct slope bound")
    require(0 < denominator * cofactor < target, "direct finite floor")
    print(f"{depth} trits: physical time {steps}, cofactor below N/{denominator}")


def check_canonical_classes():
    # Write 2^(11+162m) = value. At a new trit update each current factor
    # modulo one common master modulus, including the generator 2^(162*3^i).
    largest = 1197
    modulus = 3**largest
    value = pow(2, 11, modulus)
    generator = pow(2, 162, modulus)
    index = 0
    place = 1
    local_modulus = 3**5
    require((value - 590) % local_modulus == 0, "base congruence")
    require((generator - 1) % (3 * local_modulus) != 0, "primitive ternary step")
    for depth in range(6, largest + 1):
        local_modulus *= 3
        candidates = [(digit, value * pow(generator, digit, modulus) % modulus)
                      for digit in range(3)]
        matches = [(digit, candidate) for digit, candidate in candidates
                   if (candidate - 590) % local_modulus == 0]
        require(len(matches) == 1, "unique exponent lift")
        digit, value = matches[0]
        index += digit * place
        place *= 3
        generator = pow(generator, 3, modulus)
        if depth in (143, 261, 1197):
            require(pow(2, 11 + 162 * index, local_modulus) == 590, "power residue")
            require(place == 3**(depth - 5), "exponent period")
            print(f"{depth} trits: unique exponent class independently verified")


if __name__ == "__main__":
    check_short()
    check_direct(23, 44, 409, 217, 25)
    check_direct(1, 266, 1888, 931, 580)
    check_canonical_classes()
