"""Exhaustively check the sharp grade envelope on small positive inverse trees."""

from itertools import product


def inverse_levels(target, depth):
    levels = [[(target, "")]]
    for _ in range(depth):
        following = []
        for endpoint, suffix in levels[-1]:
            following.append((2 * endpoint, "0" + suffix))
            if endpoint % 3 == 2:
                following.append(((2 * endpoint - 1) // 3, "1" + suffix))
        levels.append(following)
    return levels


def distances_to_words(word, reversed_trie):
    # Traverse source and candidate backwards so the inverse tree shares its
    # prefix columns. The rows are the ordinary three-neighbor edit recurrence.
    source = word[::-1]
    stack = [(reversed_trie, list(range(len(source) + 1)))]
    best = len(source)
    while stack:
        node, row = stack.pop()
        best = min(best, row[-1])
        for char, child in node.items():
            next_row = [row[0] + 1]
            for index, symbol in enumerate(source, 1):
                next_row.append(min(next_row[-1] + 1, row[index] + 1,
                                    row[index - 1] + (symbol != char)))
            stack.append((child, next_row))
    return best


def make_trie(level):
    root = {}
    for _, word in level:
        node = root
        for char in reversed(word):
            node = node.setdefault(char, {})
    return root


def main():
    word_count = 0
    layer_count = 0
    for target in (1, 2, 3, 5, 7, 11):
        levels = inverse_levels(target, 16)
        maxima = []
        for depth in range(9):
            max_grade = max(word.count("1") for _, word in levels[depth])
            maxima.append(max_grade)
            # The empty comparator costs depth, hence deeper than 2*depth
            # cannot improve the distance. Every shorter word extends by 0.
            trie = make_trie(levels[2 * depth])
            best = [depth + 1] * (depth + 1)
            for bits in product("01", repeat=depth):
                word = "".join(bits)
                grade = word.count("1")
                best[grade] = min(best[grade], distances_to_words(word, trie))
                word_count += 1
            expected = [max(0, q - max_grade) for q in range(depth + 1)]
            if best != expected:
                raise RuntimeError((target, depth, best, expected))
            layer_count += len(best)
        print(f"target={target} M(0..8)={maxima}")
    print(f"checked {word_count} source words across {layer_count} target/depth/grade layers")


if __name__ == "__main__":
    main()
