"""Compare all class measures before the absolute values in RECORDS (2)."""
from collections import defaultdict
from itertools import product


def compare(b, t):
    length = 3**b
    binary = 2**t
    direct = defaultdict(list)
    for w in range(1, binary, 2):
        for i in range(length):
            x = w + 2*i
            q = 0
            for _ in range(t):
                if x & 1:
                    q += 1
                    x = 3*x + length
                x //= 2
            direct[w, q, x].append(i)

    reverse = defaultdict(list)
    for suffix in product((0, 1), repeat=t-1):
        q = c = 1
        for j, bit in enumerate(suffix, 1):
            c = 3**bit * c + bit * 2**j
            q += bit
        for i in range(length):
            a = 2*i + 3**(b-q)*c
            w = -a % binary
            y = (a+w)//binary * 3**q
            assert 3**q*a - length*c == 2*3**q*i
            reverse[w, q, y].append(i)
    assert direct == {key: sorted(ids) for key, ids in reverse.items()}
    return len(direct), length * (binary//2)


if __name__ == '__main__':
    counts = [compare(b, t) for b in range(1, 8) for t in range(1, b+1)]
    print("parameter pairs, records, starts:", len(counts),
          sum(x for x, _ in counts), sum(y for _, y in counts))
