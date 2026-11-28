"""Direct ordinary and residue checks for exponent-sampled tripling."""


def check(ok):
    if not ok:
        raise RuntimeError("exponent-sampled tripling control failed")


def shortcut(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def trajectory(x, count):
    values = [x]
    for _ in range(count):
        values.append(shortcut(values[-1]))
    return values


def counted_fusion(z, deadline):
    lower, upper = z, 3 * z + 2
    level = 1
    for j in range(1, deadline + 1):
        level += upper % 2 - lower % 2
        lower, upper = shortcut(lower), shortcut(upper)
        if level == 0 and lower == upper:
            return j
    return None


def first_hit_one(x):
    for j in range(1000):
        if x == 1:
            return j
        x = shortcut(x)
    raise RuntimeError("control did not reach one")


def crest_grade_at_common_clock(b, k, deadline):
    value = 3**k * b - 1
    grade = k
    hit_mark = None
    for t in range(deadline + 1):
        if value == 1 and hit_mark is None:
            hit_mark = 2 * grade - t
        if t < deadline:
            grade += value % 2
            value = shortcut(value)
    check(hit_mark is not None)
    return hit_mark, (value, grade)


def main():
    controls = 0
    for b in range(1, 66, 2):
        for k in range(3, 110):
            q = 2**k * b - 1
            a = 3 ** (k - 1) * b
            x, y = trajectory(q, k + 10), trajectory(3 * q, k + 10)
            check(not set(x[:k]).intersection(y[:k]))
            check(x[k] == 3 * a - 1 and y[k] == a - 1)
            j = counted_fusion(a - 1, 10)
            if j is not None:
                check(x[k + j] == y[k + j])
            if a % 4 == 3:
                check(j == 2)
            if k >= 40:
                check(bool(set(x).intersection(y)) == (j is not None))
            controls += 1

    periods = 0
    for t in range(3, 15):
        modulus = 2**t
        for b in (1, 5):
            start = 83
            powers = [pow(3, k - 1, modulus) * b % modulus
                      for k in range(start, start + modulus // 4)]
            residues = {n for n in range(modulus)
                        if n % 8 in (b % 8, 3 * b % 8)}
            check(len(residues) == modulus // 4 and set(powers) == residues)
            observed = sum(counted_fusion(a - 1, t) is None for a in powers)
            expected = sum(counted_fusion(a - 1, t) is None for a in residues)
            check(observed == expected)
            periods += 1
    check((first_hit_one(7), first_hit_one(21)) == (11, 6))
    checked_crests = 0
    for b in (1, 3, 5, 7, 11, 21):
        mark_to_pair = {}
        pair_to_mark = {}
        for k in range(1, 161):
            mark, pair = crest_grade_at_common_clock(b, k, 4000)
            check(mark_to_pair.setdefault(mark, pair) == pair)
            check(pair_to_mark.setdefault(pair, mark) == mark)
            checked_crests += 1
        check(1 < len(mark_to_pair) < 160)
    print(f"{controls} two-arm ordinary rises; {periods} exact exponent periods; "
          f"{checked_crests} first-hit crest marks")


if __name__ == "__main__":
    main()
