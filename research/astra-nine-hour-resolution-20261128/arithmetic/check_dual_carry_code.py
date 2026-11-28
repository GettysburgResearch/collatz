"""Check the finite carry code and both ends of its one-column evolution."""

from check_rational_base_front import half, step, trim


def carry_word(start):
    n = start
    suffix = []
    word = []
    while len(word) <= start.bit_length():
        if n % 2:
            suffix.insert(0, 1)
        else:
            suffix, carry = half(suffix)
            word.append(carry)
        n = step(n)
    return trim(word)


def shield(suffix, count):
    output = []
    for _ in range(count):
        suffix, carry = half(suffix, 1)
        output.append(carry)
    return output


def residue_prefix(residue, count):
    """Use only the advertised number of low bits, including the all-odd cap."""
    suffix = []
    output = []
    n = residue % (1 << (count * (count + 1) // 2))
    while len(output) < count:
        left = count - len(output)
        for _ in range(left):
            if n % 2 == 0:
                suffix, carry = half(suffix)
                output.append(carry)
                n = step(n)
                break
            n = step(n)
            suffix.insert(0, 1)
        else:
            output.extend(shield(suffix[left:], left))
    return output


def all_prefixes(suffix, count):
    """Enumerate all capped odd-run branches, with fresh parity bits each time."""
    if count == 0:
        return {()}
    streams = {tuple(shield(suffix, count))}
    for run in range(count):
        updated, carry = half([1] * run + suffix)
        streams.update((carry,) + tail for tail in all_prefixes(updated, count - 1))
    return streams


def main():
    words = {n: carry_word(n) for n in range(12290)}
    cases = set()
    for n in range(8193):
        word = words[n]
        assert n == sum(digit << i for i, digit in enumerate(word))
        for count in range(1, 9):
            assert residue_prefix(n, count) == (word + [0] * count)[:count]
        if n == 0:
            continue
        later = words[step(n)]
        if n % 2 == 0:
            assert word == [0] + later
            continue
        trit = 1
        for i in range(max(len(word), len(later)) + 2):
            incoming = later[i] if i < len(later) else 0
            [trit], outgoing = half([trit], incoming)
            assert outgoing == (word[i] if i < len(word) else 0)
        assert trit == 0
        triples = set(zip(word, word[1:], word[2:]))
        assert not triples.intersection({(0, 0, 1), (2, 2, 1)})
        case = word[-1], later[-1], len(later) - len(word)
        cases.add(case)
        if case == (1, 1, 1):
            assert later[-2] == 0
    assert cases == {(1, 2, 0), (1, 1, 1), (2, 1, 1)}
    sizes = []
    for count in range(1, 9):
        prefixes = all_prefixes([], count)
        residues = {
            sum(digit << i for i, digit in enumerate(word)) % (1 << count)
            for word in prefixes
        }
        assert len(residues) == 1 << count
        sizes.append(len(prefixes))
    assert sizes == [2, 4, 10, 24, 57, 131, 300, 673]
    print("8193 starts: finite precision, columns, leading transitions checked")
    print("distinct prefix counts at lengths 1 through 8:", sizes)


if __name__ == "__main__":
    main()
