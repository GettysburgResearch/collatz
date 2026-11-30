"""Independent finite inverse-word reference and elementary cycle formula check."""

from __future__ import annotations

from itertools import groupby, product
from pathlib import Path
import subprocess
import tempfile


def edit(left: str, right: str) -> int:
    row = list(range(len(right) + 1))
    for i, a in enumerate(left, 1):
        new = [i]
        for j, b in enumerate(right, 1):
            new.append(min(row[j] + 1, new[-1] + 1, row[j - 1] + (a != b)))
        row = new
    return row[-1]


def inverse_words(cap: int, max_length: int) -> list[str]:
    boundary = [(1, '')]
    words = ['']
    for _ in range(max_length):
        children = []
        for z, word in boundary:
            if 2 * z <= cap:
                children.append((2 * z, '0' + word))
            if z % 3 == 2 and (2 * z - 1) // 3 <= cap:
                children.append(((2 * z - 1) // 3, '1' + word))
        boundary = children
        words.extend(word for _, word in children)
    return words


def cycle_formula(word: str) -> int:
    runs = [(a, sum(1 for _ in letters)) for a, letters in groupby(word)]
    extra = bool(runs and runs[-1][0] == '1' and runs[-1][1] % 2 == 1)
    return sum(length // 2 for _, length in runs) + extra


def main() -> None:
    source = Path(__file__).with_name('capped_prefix_covers.cpp')
    with tempfile.TemporaryDirectory() as work:
        binary = Path(work, 'capped')
        subprocess.run(['c++', '-std=c++17', '-O2', '-Wall', '-Wextra', '-pedantic',
                        str(source), '-o', str(binary)], check=True)
        words = [''.join(bits) for n in range(8) for bits in product('01', repeat=n)]
        queries = 0
        for cap in (2, 5, 8, 16, 31, 64):
            accepted = inverse_words(cap, 2 * max(map(len, words)))
            expected = {w: min(edit(w, v) for v in accepted if len(v) <= 2 * len(w))
                        for w in words}
            result = subprocess.run([str(binary), str(cap), '--words'], input='\n'.join(words) + '\n',
                                    text=True, capture_output=True, check=True)
            lines = result.stdout.splitlines()
            if len(lines) != len(words):
                raise RuntimeError('wrong number of prefix profiles')
            for word, line in zip(words, lines):
                for j, actual in enumerate(map(int, line.split())):
                    prefix = word[:j]
                    if actual != expected[prefix]:
                        raise RuntimeError((cap, prefix, actual, expected[prefix]))
                    if cap == 2 and actual != cycle_formula(prefix):
                        raise RuntimeError(('two-cycle run formula', prefix))
                    queries += 1
        print(f'{len(words) * 6} independent capped word distances and {queries} prefix entries passed')
        print(f'{len(words)} exact standard-cycle run-pair formula values passed')


if __name__ == '__main__':
    main()
