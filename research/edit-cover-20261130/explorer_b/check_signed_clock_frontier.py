"""Replay positive expanding pairs and the signed obstruction at small horizons."""

from __future__ import annotations

from fractions import Fraction
import json


def require(test: bool, message: str) -> None:
    if not test:
        raise ValueError(message)


def step(x: int) -> int:
    return (3 * x + 1) // 2 if x % 2 else x // 2


def affine(word: str) -> tuple[int, int]:
    grade = numerator = 0
    for i, bit in enumerate(word):
        if bit == "1":
            grade += 1
            numerator = 3 * numerator + (1 << i)
    return grade, numerator


def source_class(word: str) -> int:
    grade, numerator = affine(word)
    modulus = 1 << len(word)
    return (-numerator * pow(3**grade, -1, modulus)) % modulus


def check_positive_pairs() -> list[dict[str, int]]:
    first_word, second_word = "11011111000", "11111010100"
    require(affine(first_word) == (7, 2903), "first fixed-word numerator")
    require(affine(second_word) == (7, 2347), "second fixed-word numerator")
    require(Fraction(-2347, 139) - Fraction(-2903, 139) == 4, "fixed-point displacement")
    require(2187**43 > 16 * 2048**43, "suffix credit")
    receipts = []
    for laps in (43, 44, 57, 100, 173, 256):
        first = first_word * laps + "00001"
        second = second_word * laps + "00100"
        x0 = source_class(first)
        modulus = 1 << len(first)
        require((x0 + 4) % modulus == source_class(second), "joint source cylinder")
        for trit in range(3):
            x = x0 + modulus * ((trit - x0) * pow(modulus, -1, 3) % 3)
            require(x > 0 and x % 3 == trit, "positive prescribed-trit lift")
            left, right = x, x + 4
            qa = qb = 0
            gain_left = gain_right = 1
            for t, (a, b) in enumerate(zip(first, second, strict=True), start=1):
                require(left % 2 == int(a) and right % 2 == int(b), "native parity mismatch")
                qa += int(a)
                qb += int(b)
                if a == "1":
                    gain_left *= 3
                if b == "1":
                    gain_right *= 3
                require(min(gain_left, gain_right) > 1 << t, "coefficient descended")
                left, right = step(left), step(right)
                require((left == right and qa == qb) == (t == len(first)), "first meeting")
            require(qa == qb == 7 * laps + 1, "common grade")
        receipts.append({"laps": laps, "clock": len(first), "grade": 7 * laps + 1, "trits": 3})
    return receipts


def inverse_tree(z: int, cap: int):
    row = [(z, 0)]
    for clock in range(cap + 1):
        yield clock, row
        if clock == cap:
            return
        nxt = []
        for v, grade in row:
            nxt.append((2 * v, grade))
            if v % 3 == 2:
                nxt.append(((2 * v - 1) // 3, grade + 1))
        row = nxt


def check_obstruction() -> dict[str, int]:
    arm_checks = deadlines = 0
    for horizon in range(1, 16):
        for x in (-5, 3 * (1 << horizon) - 5, 9 * (1 << horizon) - 5):
            z = x
            q = 0
            for t in range(horizon + 1):
                deadlines += 1
                for s, row in inverse_tree(z, t + 1):
                    for y, r in row:
                        if r <= q + 1:
                            arm_checks += 1
                            require((1 << s) * 3**q >= (1 << t) * 3**r, "better inverse arm")
                        if (s, r) == (t, q):
                            require(y == x, "additional counted sibling")
                q += z % 2
                z = step(z)
    return {"native_dates": deadlines, "inverse_arms": arm_checks, "max_horizon": 15}


if __name__ == "__main__":
    print(json.dumps({"signed_and_lifted": check_obstruction(), "positive_pairs": check_positive_pairs()},
                     indent=2, sort_keys=True))
