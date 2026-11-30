"""Replay the shifted word on every even total class, including signed lifts."""

def step(x):
    return (3 * x + 1) // 2 if x % 2 else x // 2


def orbit(x, duration):
    grade = 0
    bits = []
    for _ in range(duration):
        bits.append(x % 2)
        grade += bits[-1]
        x = step(x)
    return x, grade, bits


def main():
    cases = 0
    for r in range(1, 14):
        modulus = 2 ** r
        for residue in range(0, modulus, 2):
            for total in (residue, residue - 3 * modulus, residue + 5 * modulus):
                half = total // 2
                end, grade, word = orbit(half, r - 1)
                # Flipping the last unread input bit changes that endpoint's parity.
                arm = half + (end % 2) * (modulus // 2)
                a, qa, wa = orbit(arm, r)
                b, qb, wb = orbit(total - arm, r)
                c, qc, wc = orbit(total, r)
                if wa != word + [0] or wb != wa or wc != [0] + word:
                    raise ArithmeticError((r, total, "incorrect physical word"))
                if (qa, qb, qc) != (grade, grade, grade) or a + b != c:
                    raise ArithmeticError((r, total, "incorrect exact match"))
                cases += 1
    print(f"Matched {cases} signed and positive lifts through durations 1..13.")
    for r in (1, 2):
        options = []
        for arm in range(4):
            a, ga, _ = orbit(arm, r)
            b, gb, _ = orbit(2 - arm, r)
            c, gc, _ = orbit(2, r)
            if ga == gb == gc and a + b == c:
                options.append(arm)
        if options != ([0, 2] if r == 1 else [1]):
            raise ArithmeticError((r, options))
    print("At total 2 the one- and two-tick matched residues modulo 4 are disjoint.")


if __name__ == "__main__":
    main()
