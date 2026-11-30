"""Exact finite replays for two fixed-base tower and dictionary statements."""


def require(condition):
    if not condition:
        raise ArithmeticError("certificate mismatch")


def step(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def trace(value, ticks):
    grade = 0
    for _ in range(ticks):
        grade += value % 2
        value = step(value)
    return value, grade


def valuation(value):
    return (value & -value).bit_length() - 1


def tower_replay():
    rows = 0
    for base in range(3, 32, 2):
        previous_unit = None
        for index in range(1, 10):
            power = pow(base, 2 ** index)
            height = valuation(power - 1)
            unit = (power - 1) >> height
            require(height == index + valuation(base * base - 1) - 1)
            if previous_unit is not None:
                require(unit == previous_unit * (1 + (previous_unit << (height - 2))))
            for weight, pilot in ((0, 1), (1, 3), (0, 2), (3, 7)):
                native, grade = trace(3 ** weight * (power - 1) + pilot, height)
                reference, pilot_grade = trace(pilot, height)
                require(native == reference + 3 ** (weight + pilot_grade) * unit)
                require(grade == pilot_grade)
                rows += 1
            previous_unit = unit
    return rows


def dictionary_replay():
    # Search was done on integer binary residues. The fixed witness below is all
    # that is needed for replay. It specifies n=-5+2^height(z+2^width t).
    height = 8192
    width = 1469
    residue = int(
        "2bcf8281e802366b547c3d084a4f680f63a2dcc059263499d35e7e4701887e5488"
        "6018a6187296fbef6a67466d246cb6714c3a4063021f12f03434193517c9a4d30"
        "7406fe8ab13c9bd726e586cfbb9118d313fb8e89271d0637c7f2d4d99151c847d"
        "7d8d81e3494cd47d83bd326f375c9687d3a740a27d701242b2ad15106ab400ef4e"
        "236629173f3bda046b3c908e18f5d8da65ebcd7c7b5277c497fd25d7431bff7758"
        "15dcf768018c3a90ce53d3981010e99add42f40",
        16,
    )
    require(0 <= residue < 2 ** width)
    _, low_grade = trace(-5, height)
    _, high_grade = trace(-15, height)
    require(1 + high_grade - low_grade > width)
    rows = []
    for degree, extra in ((2, 681), (4, 245), (8, 652), (16, 1231), (32, 1469)):
        e = valuation(degree)
        low, p = trace(5 ** degree, height + e)
        high, r = trace(15 ** degree, height + e)
        modulus = 2 ** extra
        require(height - e >= extra)
        # Every nonlinear Taylor coefficient after normalization is 0 modulo
        # modulus. The two exact polynomial increments differ by 3^degree.
        coefficient = (degree >> e) * pow(-5, degree - 1, modulus)
        first = (low + pow(3, p, modulus) * coefficient * residue) % modulus
        require(r + degree >= p)
        second = high + 3 ** (r + degree - p) * (first - low)
        a, g = trace(first, extra)
        b, k = trace(second, extra)
        require(a == b and p + g == r + degree + k)
        # Verify the native positive sources themselves at the recorded date,
        # in addition to the whole-residue affine identity above.
        n = -5 + (residue << height)
        date = height + e + extra
        endpoint, count = trace(n ** degree, date)
        other, other_count = trace((3 * n) ** degree, date)
        require(endpoint == other and count == degree + other_count)
        rows.append((degree, date))
    physical = []
    for lift, expected in ((18, ((56103, 341), (77700, 5))),
                           (56, ((58262, 5), (78348, 85)))):
        source = -5 + ((residue + (lift << width)) << height)
        pair = []
        for value in (source, 3 * source):
            ticks = 0
            last_odd = None
            while value != 1 and ticks < 100000:
                if value & 1:
                    last_odd = value
                    value = (3 * value + 1) >> 1
                else:
                    value >>= 1
                ticks += 1
            require(value == 1)
            pair.append((ticks, last_odd))
        require(tuple(pair) == expected)
        physical.append((lift, pair))
    return rows, physical


if __name__ == "__main__":
    print("native tower prefix identities:", tower_replay())
    dates, physical = dictionary_replay()
    print("positive polynomial paired dates:", dates)
    print("positive input pairs (arrival, last odd above 1):", physical)
