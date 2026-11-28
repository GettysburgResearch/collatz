"""Exact finite audit of one outside axiom, not of the Collatz conjecture."""

import hashlib
import json


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def main():
    start = 2**101 - 1
    require(start >= 2**71 and start % 4 == 3, "incorrect axiom premise")
    current = start
    odd = 0
    rows = []
    for clock in range(201):
        require(odd == (clock + 1) // 2, "unexpected native odd count")
        require(not (odd <= 44 and clock - odd >= 71),
                "claimed counterexample has a certificate witness")
        if clock % 2 == 0:
            j = clock // 2
            expected = 3**j * 2**(101-j) - 1
        else:
            j = clock // 2
            expected = 3**(j+1) * 2**(101-j) - 2
        require(current == expected, "explicit long-rise identity failed")
        rows.append([clock, current, odd, clock-odd])
        if clock < 200:
            bit = current % 2
            odd += bit
            current = 3*current+1 if bit else current//2
    encoded = json.dumps(rows, separators=(",", ":")).encode()
    print(json.dumps({
        "source_commit": "5e27e335c8a1bca3b0cf2f89ee593d7bbe6d08fd",
        "source_blob": "09c4f01648d9fecc734c3905fb0e9c3fc658e1c7",
        "source_axiom": "CollatzLayerA.odd_steps_certificate",
        "counterexample": start,
        "checked_clocks": 201,
        "clock_range": [0, 200],
        "certificate_witnesses": 0,
        "last_odd_count": odd,
        "last_even_count": 200-odd,
        "trace_sha256": hashlib.sha256(encoded).hexdigest(),
        "scope": "Refutes the displayed bounded-clock axiom; no disproof of Collatz."
    }, sort_keys=True))


if __name__ == "__main__":
    main()
