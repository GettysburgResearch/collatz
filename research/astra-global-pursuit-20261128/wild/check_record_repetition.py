"""Exact control for a repeated raw parity word at distinct integer states."""


def check(limit=2048, maximum_length=11, horizon=66):
    cases = 0
    repeated = 0
    for start in range(1, limit + 1):
        states = [start]
        bits = []
        for _ in range(horizon):
            value = states[-1]
            odd = value % 2
            bits.append(odd)
            states.append(((3 * value + 1) if odd else value) // 2)
        for length in range(1, maximum_length + 1):
            word = bits[:length]
            copies = 1
            while (copies + 1) * length <= horizon:
                if bits[copies * length : (copies + 1) * length] != word:
                    break
                copies += 1
            difference = states[length] - start
            if not difference:
                continue
            modulus = 1 << ((copies - 1) * length)
            if difference % modulus or modulus > abs(difference):
                raise ValueError((start, length, copies, difference))
            if 3 ** sum(word) > 2**length and difference <= 0:
                raise ValueError(("positive-gain sign", start, length))
            cases += 1
            repeated += copies > 1
    print(f"{cases} noncoincident blocks, {repeated} repeated initial words")



def check_record_spacing(limit=2048, horizon=66):
    pairs = 0
    for start in range(1, limit + 1):
        state = start
        grade = 0
        records = [(0, 0, state)]
        for date in range(1, horizon + 1):
            odd = state % 2
            state = ((3 * state + 1) if odd else state) // 2
            grade += odd
            previous_date, previous_grade, _ = records[-1]
            if 3 ** (grade - previous_grade) <= 1 << (date - previous_date):
                continue
            for earlier_date, earlier_grade, earlier_state in records:
                length = date - earlier_date
                odd_count = grade - earlier_grade
                dyadic = 1 << length
                intercept_numerator = dyadic * state - 3**odd_count * earlier_state
                if 2 * intercept_numerator < dyadic * odd_count:
                    raise ValueError(("record intercept", start, earlier_date, date))
                pairs += 1
            records.append((date, grade, state))
    print(f"{pairs} distinct-date positive homogeneous record pairs")


if __name__ == "__main__":
    check()
    check_record_spacing()
