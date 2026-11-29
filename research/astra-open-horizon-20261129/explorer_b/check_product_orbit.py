"""Finite ordinary controls for balanced-clock product descent."""

import json


def require(condition):
    if not condition:
        raise ArithmeticError("product-orbit arithmetic control failed")


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def forward(n, k):
    states = [n]
    grades = [0]
    offsets = [0]
    for t in range(k):
        bit = states[-1] % 2
        grades.append(grades[-1] + bit)
        offsets.append((3 if bit else 1) * offsets[-1] + (1 << t) * bit)
        states.append(step(states[-1]))
        require((1 << (t + 1)) * states[-1] == 3 ** grades[-1] * n + offsets[-1])
    return states, grades, offsets


def binary_controls():
    prefix_count = 0
    holding_count = 0
    for p in (5, 7, 11, 17, 109):
        for t in range(7):
            period = 1 << t
            for r in range(period):
                q = 2 * period + r
                def terminal(m):
                    a = forward(q + period * m, t)
                    b = forward(p * (q + period * m), t)
                    return a[0][-1], b[0][-1], a[1][-1], b[1][-1]

                x, y, grade_x, grade_y = terminal(0)
                x1, y1, grade_x1, grade_y1 = terminal(1)
                require((grade_x, grade_y) == (grade_x1, grade_y1))
                require(x1 - x == 3 ** grade_x and y1 - y == p * 3 ** grade_y)
                require((y % 2 - x % 2) + (y1 % 2 - x1 % 2) == 0)
                prefix_count += 1
                for length in range(1, 5):
                    mask = (1 << length) - 1
                    matches = 0
                    for m in range(1 << length):
                        u, v, _, _ = terminal(m)
                        f = forward(u, length)[0]
                        g = forward(v, length)[0]
                        same_word = all((a - b) % 2 == 0 for a, b in zip(f[:-1], g[:-1]))
                        require(same_word == ((u - v) & mask == 0))
                        matches += int(same_word)
                        holding_count += 1
                    slope_difference = abs(p * 3 ** grade_y - 3 ** grade_x)
                    power_of_two = slope_difference & -slope_difference
                    require(matches <= min(1 << length, power_of_two))
    return prefix_count, holding_count


def stopped_mergers():
    Q = 1 << 128
    B = 64
    first_clock = 3
    t1 = B // 2
    residual = B // 4
    multipliers = (5, 7, 11, 17, 53, 109)
    trials = 0
    balanced = 0
    merged = 0
    strictly_smaller = 0
    concrete = []
    stride = 11400714819323198485 * 1442695040888963407
    for p in multipliers:
        for idx in range(320):
            q = Q + 1 + ((idx + 1) * stride % Q)
            a, g, e = forward(q, t1)
            b, h, f = forward(p * q, t1)
            trials += 1
            s = next((t for t in range(first_clock, t1 + 1) if g[t] == h[t]), None)
            if s is None:
                continue
            balanced += 1
            require((1 << s) * (b[s] - p * a[s]) == f[s] - p * e[s])
            tail_long = forward(b[s], residual)[0]
            tail_factor = forward(p * a[s], residual)[0]
            j = next((t for t in range(residual + 1) if tail_long[t] == tail_factor[t]), None)
            if j is None:
                continue
            merged += 1
            require(forward(p * q, s + j)[0][-1] == forward(p * a[s], j)[0][-1])
            if a[s] < q:
                strictly_smaller += 1
                if len(concrete) < 3:
                    concrete.append({"p": p, "q": str(q), "s": s, "j": j,
                                     "smaller_factor": str(a[s]), "common_endpoint": str(tail_long[j])})
    require(0 < strictly_smaller <= merged <= balanced <= trials)
    return {"trials": trials, "balanced_by_cutoff": balanced,
            "physical_synchronous_mergers": merged, "with_strict_factor_decrease": strictly_smaller,
            "examples": concrete}


def main():
    prefixes, holds = binary_controls()
    print(json.dumps({"scope": "finite exact controls, not an asymptotic frequency test",
                      "two_lift_martingale_prefixes": prefixes,
                      "holding_congruence_lifts": holds,
                      "native_trials": stopped_mergers()}, indent=2))


if __name__ == "__main__":
    main()
