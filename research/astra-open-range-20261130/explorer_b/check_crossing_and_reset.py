"""Exact finite examples for ordered first crossings and the historical permutation."""

from functools import lru_cache


def require(condition, message, *case):
    if not condition:
        raise AssertionError(f"{message}: {case}")


def check_first_crossings(max_length):
    history_count = 0
    first_hits = 0

    def extend(depth, lead, lead_record, numerator_u, numerator_v):
        nonlocal history_count, first_hits
        if depth == max_length:
            return
        power = 1 << depth
        for u in (0, 1):
            for v in (0, 1):
                new_u = (3 * numerator_u + power) if u else numerator_u
                new_v = (3 * numerator_v + power) if v else numerator_v
                new_lead = lead + u - v
                history_count += 1
                if new_lead > lead_record:
                    first_hits += 1
                    require(new_u > 2 * new_v, "first-record intercept", depth + 1, new_lead, new_u, new_v)
                extend(depth + 1, new_lead, max(lead_record, new_lead), new_u, new_v)

    extend(0, 0, 0, 0, 0)
    return history_count, first_hits


def odd_part(n):
    return n // (n & -n)


def odd_step(a):
    return odd_part(3 * a + 1)


def perm(u):
    if u % 2 == 0:
        return 3 * (u // 2)
    return 3 * (u // 4) + (1 if u % 4 == 1 else 2)


def back(z):
    if z % 3 == 0:
        return 2 * (z // 3)
    return 4 * (z // 3) + (1 if z % 3 == 1 else 3)


def reset(z):
    return (odd_part(z) + 1) // 2 if z % 3 == 2 else z


def check_permutation(limit):
    safe_odd_inputs = 0
    for u in range(1, limit + 1):
        z = perm(u)
        require(back(z) == u and perm(back(u)) == u, "permutation inverses", u, z)
        require((odd_step(2 * u - 1) + 1) // 2 == reset(z), "odd map factorization", u, z)
        if u % 32 == 21:
            safe_odd_inputs += 1
            for k in range(3):
                require(z % 2 == 0, "forced even site", u, k + 1, z)
                z = perm(z)
    return safe_odd_inputs


def check_marked_segments(limit, length):
    # Use a finitely defective mark with an explicit correction at its sole
    # possible bad odd departure. A bounded step count is not used as a fate.
    target = 5

    @lru_cache(None)
    def visits_target(n):
        while n not in (1, target):
            n = odd_step(n)
        return int(n == target)

    for initial in range(1, limit + 1):
        u = initial
        delta = 0
        extra = 0
        for _ in range(length):
            z = perm(u)
            if u % 4 == 3:
                m = (u - 1) // 2
                delta += visits_target(3 * m) - visits_target(m)
                if m == target:
                    extra += 1
                if 4 * m + 1 == target:
                    extra -= 1
            elif 2 * u - 1 == target:
                extra -= 1
            require(visits_target(2 * z - 1) - visits_target(2 * u - 1) in (-1, 0, 1),
                    "binary mark increment", initial, u, z)
            u = z
        require(delta + extra == visits_target(2 * u - 1) - visits_target(2 * initial - 1),
                "finite-edge circulation", initial, u, delta, extra)
    return limit * length


if __name__ == "__main__":
    words, hits = check_first_crossings(9)
    print(f"binary pair prefixes={words}, first-positive-record checks={hits}")
    print(f"permutation/reset inputs=20000, safe odd inputs={check_permutation(20000)}")
    print(f"marked permutation edges={check_marked_segments(240, 15)}")
