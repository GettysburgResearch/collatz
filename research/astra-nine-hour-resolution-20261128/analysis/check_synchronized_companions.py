"""Exact integer replays for SYNCHRONIZED_CYCLE_COMPANIONS.md."""


def inverse(target, word):
    value = target
    for exponent in word:
        numerator = (1 << exponent) * value - 1
        assert numerator % 3 == 0
        value = numerator // 3
        assert value > 0 and value % 2 == 1
    return value


def shortcut(value, dates):
    for _ in range(dates):
        value = (3 * value + 1) // 2 if value % 2 else value // 2
    return value


def main():
    orbit_167 = (1, 1, 2, 1, 2, 1, 1, 1, 1, 1, 3, 1, 1, 1, 4, 2, 2, 4, 3, 1, 1, 5, 4)
    assert (len(orbit_167), sum(orbit_167)) == (23, 44)
    assert inverse(1, reversed(orbit_167)) == 167
    for multiplier in (0, 2, 8):
        target = 1 + multiplier * 3**23
        original = inverse(target, (2,) * 22)
        peer = inverse(target, reversed(orbit_167))
        assert 3 * peer == original - 1 + 3 * 167
        assert shortcut(original, 44) == shortcut(peer, 44) == target
        if multiplier:
            assert 2 <= peer < original

    original_word = (1, 2, 2, 1, 2, 1, 2, 2, 2, 2, 1, 2, 1, 2, 1, 2, 1)
    peer_word = (3, 3, 4, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
    assert len(original_word) == len(peer_word) == 17
    assert sum(original_word[:-1]) == sum(peer_word) == 26
    for multiplier in (0, 2, 8):
        target = 17_931_755 + multiplier * 3**17
        inverse(target, original_word)
        original = inverse(target, original_word[:-1])
        peer = inverse(target, peer_word)
        if multiplier == 0:
            assert (original, peer) == (27_955_193, 9_318_399)
        assert 3 * peer == original + 4 and 2 <= peer < original
        assert shortcut(original, 26) == shortcut(peer, 26) == target

    print("All exact synchronized companion identities passed.")


if __name__ == "__main__":
    main()
