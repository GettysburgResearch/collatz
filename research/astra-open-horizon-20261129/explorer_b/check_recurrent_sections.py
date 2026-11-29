"""Find bounded affine-state routes, then replay each on two ordinary lifts."""

from collections import deque
from hashlib import sha256
from math import gcd
import json


def check(condition):
    if not condition:
        raise ArithmeticError("section certificate failed")


def reverse_edges(p, target):
    r_new, d_new = target
    v_new = 3 ** max(-r_new, 0)
    for b in (0, 1):
        for c in (0, 1):
            r = r_new - c + b
            if abs(r) > 1:
                continue
            u, v = p * 3 ** max(r, 0), 3 ** max(-r, 0)
            scale = 3 ** b * v // v_new
            numerator = 2 * scale * d_new - 3 ** b * v * c + 3 ** c * u * b
            denominator = 3 ** (b + c)
            d, remainder = divmod(numerator, denominator)
            if remainder or (b + d) % 2 != c or abs(d) > 4 * (u + v):
                continue
            yield (r, d), b, c


def words_to_origin(p):
    origin = (0, 0)
    queue = deque([origin])
    arrows = {origin: None}
    needed = {(0, -k) for k in range(1, p)}
    while queue and needed:
        target = queue.popleft()
        for start, b, c in reverse_edges(p, target):
            if start in arrows:
                continue
            arrows[start] = (target, b, c)
            queue.append(start)
            needed.discard(start)
    check(not needed)
    for k in range(p):
        position = (0, -k)
        base, second = [], []
        while position != origin:
            position, b, c = arrows[position]
            base.append(b)
            second.append(c)
        yield k, base, second, len(arrows)


def affine_word(word):
    odd_count, numerator = 0, 0
    for j, bit in enumerate(word):
        if bit:
            odd_count += 1
            numerator = 3 * numerator + (1 << j)
    return odd_count, numerator


def physical_path(n, word):
    for bit in word:
        check(n > 0 and n % 2 == bit)
        n = (3 * n + 1) // 2 if bit else n // 2
    return n


def verify(p, k, base, second):
    a, numerator = affine_word(base)
    a2, numerator2 = affine_word(second)
    check(len(base) == len(second) and a == a2)
    check(numerator2 == p * numerator + (3 ** a) * k)
    modulus = 1 << len(base)
    residue = -numerator * pow(3 ** a, -1, modulus) % modulus
    for lift in (1, 2):
        n = residue + (p + lift) * modulus
        x = physical_path(n, base)
        y = physical_path(p * n - k, second)
        check(y == p * x)


def main():
    digest = sha256()
    multipliers = 0
    offsets = 0
    search_states = 0
    max_length = 0
    samples = []
    for p in range(5, 258):
        if gcd(p, 6) != 1:
            continue
        multipliers += 1
        states_at_p = 0
        for k, base, second, states_at_p in words_to_origin(p):
            verify(p, k, base, second)
            b = "".join(map(str, base))
            c = "".join(map(str, second))
            digest.update(f"{p},{k},{b},{c}\n".encode("ascii"))
            max_length = max(max_length, len(base))
            offsets += 1
            if p in (5, 7):
                samples.append({"p": p, "minus_initial_offset": k,
                                "base_word": b, "product_word": c})
        search_states += states_at_p
    print(json.dumps({"scope": "finite directed paths replayed on two ordinary positive lifts each",
                      "multipliers": multipliers, "least_multiplier": 5, "largest_multiplier": 257,
                      "strip_offsets": offsets, "two_arm_lift_checks": 2 * offsets,
                      "enumerated_reverse_states": search_states,
                      "maximum_certificate_length": max_length,
                      "all_certificate_tuples_sha256": digest.hexdigest(),
                      "small_certificates": samples}, indent=2))


if __name__ == "__main__":
    main()
