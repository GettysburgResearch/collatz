"""Exact finite cycle-product exclusion used in the one-edit theorem."""


def main():
    floor = 1 << 71
    power_of_three = 1
    for p in range(1, 2048):
        power_of_three *= 3
        next_power_of_two = 1 << power_of_three.bit_length()
        if 3 * floor * (next_power_of_two - power_of_three) <= 2 * p * power_of_three:
            raise ArithmeticError(f"Unexcluded odd period {p}")
    if 2048 <= 5 * (178 + 6 * 11):
        raise ArithmeticError("Large-period comparison failed at the cutoff")
    print("Exact cycle-product gaps verified for all 2,047 small odd counts.")


if __name__ == "__main__":
    main()
