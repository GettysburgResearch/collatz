"""Clear the ternary denominator of 3^(-d) and verify the actual integer fate."""


def check(degree):
    numerator = 1
    denominator = 3 ** degree
    ticks = 0
    for _ in range(degree):
        even_ticks = (numerator & -numerator).bit_length() - 1
        numerator >>= even_ticks
        denominator //= 3
        numerator = (numerator + denominator) >> 1
        ticks += even_ticks + 1
    if denominator != 1 or numerator <= 0:
        raise ArithmeticError("denominator removal failed")
    value = numerator
    for _ in range(2000):
        if value == 1:
            return numerator, ticks
        value = (3 * value + 1) >> 1 if value & 1 else value >> 1
    raise ArithmeticError("unchecked positive pilot")


degrees = sorted(set(range(2, 1025, 2)) | {2 ** j for j in range(1, 18)})
rows = {d: check(d) for d in degrees}
maximum = max((n, -d, t) for d, (n, t) in rows.items())
maximum = (maximum[0], -maximum[1], maximum[2])
if maximum != (880, 254, 525) or rows[2 ** 17] != (22, 261565):
    raise ArithmeticError("reference result mismatch")
print("degrees checked:", len(rows))
print("largest first integer, degree, clearing clock:", maximum)
print("degree 131072 first integer and clearing clock:", rows[2 ** 17])
