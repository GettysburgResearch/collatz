"""Possible simultaneous exits of the two one-sided bounds at the physical seam."""

from itertools import product


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


STENCIL = (1,-2,0,1,0,1,0,0,-2,0,0,1,0,1,0,-2,1)


def exit_signs(k, low_even, high_odd):
    result = set()
    for cut in range(k,17):
        first = sum(weight * (1 if i == cut else low_even[i-cut-1])
                    for i, weight in enumerate(STENCIL) if i >= cut)
        second = -sum(weight * (1 if i == cut-k else high_odd[cut-k-i-1])
                      for i, weight in enumerate(STENCIL) if i <= cut-k)
        for value in range(-3,4):
            raw = 9*value+3*first+2*second
            if raw % 8 == 0 and abs(raw//8)>3:
                result.add(1 if raw > 0 else -1)
    return result


def main():
    for k in range(12,17):
        bits = list(product((0,1), repeat=16-k))
        counts = [0]*3
        for lower in bits:
            for upper in bits:
                signs = exit_signs(k, lower, upper)
                counts[len(signs)] += 1
                if k >= 14 and signs == {-1,1}:
                    require(all(lower) and all(upper), "extremal mask")
        require(counts[2] == {12:26,13:10,14:1,15:1,16:0}[k], "two-sided masks")
        print(k, "number of joint masks with zero, one, two exit signs", counts)
    require(25000*32**5*20000**6 < 2**140, "one-sided coefficient margin")
    require(3*694*31 < 2*1000*33, "final rank-to-width conversion")


if __name__ == "__main__":
    main()
