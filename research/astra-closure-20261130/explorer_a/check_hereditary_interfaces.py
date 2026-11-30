"""Finite forbidden binary factors for persistent adjacent Collatz boundaries."""

import json


def fail(message):
    raise RuntimeError(message)


def affine_endpoint(n, raw):
    grade = 0
    for _ in range(raw):
        if n & 1:
            grade += 1
            n = (3 * n + 1) // 2
        else:
            n //= 2
    return grade, n


def language(level):
    words = {0}
    counts = []
    for width in range(1, level + 1):
        suffix_mask = (1 << (width - 1)) - 1
        words = {
            extension
            for prefix in words
            for extension in (2 * prefix, 2 * prefix + 1)
            if extension & suffix_mask in words
            and affine_endpoint(extension, width)
            != affine_endpoint(extension + 1, width)
        }
        counts.append(len(words))
    return words, counts


def main():
    width, steps = 13, 240
    words, counts = language(width)
    modulus = 1 << width
    children = {
        w: [v for v in (2 * w % modulus, (2 * w + 1) % modulus) if v in words]
        for w in words
    }
    sizes = dict.fromkeys(words, 1)
    for _ in range(steps):
        sizes = {w: sum(sizes[v] for v in links) for w, links in children.items()}
    max_size = max(sizes.values())
    if len(words) != 313 or max_size >= 1 << 120:
        fail("13-bit path count did not certify a strict half-dimensional bound")
    if affine_endpoint(4, 3) != (1, 2) or affine_endpoint(5, 3) != (1, 2):
        fail("the 100 cylinder must merge")
    if affine_endpoint(14, 3) != (2, 17):
        fail("the third birth-test arm has a different effective grade")
    print(json.dumps({
        "width": width,
        "allowed_factor_counts": counts,
        "extension_steps": steps,
        "maximum_extensions": max_size,
        "maximizing_states": [format(w, "013b") for w in sorted(words) if sizes[w] == max_size],
        "comparison_power_of_two": 1 << 120,
        "three_step_ordinary_witnesses": {
            str(n): affine_endpoint(n, 3) for n in (4, 5, 14)
        },
    }, indent=2))


if __name__ == "__main__":
    main()
