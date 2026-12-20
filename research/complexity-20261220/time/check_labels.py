"""Replay exact simultaneous trajectory labels and smaller-launch witnesses."""
from collections import Counter
from random import Random

from check_search import advance, direct, require


def normalize(h, d, p):
    k = max(0, h.bit_length()-p)
    h = (h+(1 << k)-1) >> k
    d += k
    if h.bit_length() > p:
        require(h == 1 << p, "normalization")
        h >>= 1
        d += 1
    return h, d


def labels(paths):
    size = sum(x.bit_length()+t for x, t in paths)
    p = size.bit_length()+3
    tops, strings, queries = [], [], []
    for i, (x, t) in enumerate(paths):
        length = x.bit_length()+2*t+2
        bits = advance(x, length)[2].to_bytes((length+7)//8, "little")
        word = [(bits[j//8] >> (j % 8)) & 1 for j in range(length)]
        strings.append(word)
        h, d = normalize(x, 0, p)
        approx = []
        for a in range(t+1):
            u = h.bit_length()+d
            approx.append(u)
            for b in (u, u+1):
                require(a+b <= length, "lookahead")
                queries.append((b.bit_length()-1, b, i, a))
            w = word[a]
            m = 3*h if w else h
            h, d = normalize(m, d-1, p) if d else normalize((m+w)//2, 0, p)
        tops.append(approx)
    queries.sort(reverse=True)
    marked, keys = {}, {}
    k, s = 0, 1
    while queries:
        while queries and queries[-1][0] == k:
            _, b, i, a = queries.pop()
            key = (b, strings[i][a], strings[i][a+b-s])
            marked[key] = min(marked.get(key, (i, a)), (i, a))
            keys.setdefault((i, a), []).append(key)
        if queries:
            ids = {}
            for i, row in enumerate(strings):
                strings[i] = [ids.setdefault((row[j], row[j+s]), len(ids))
                              for j in range(len(row)-s)]
            k += 1
            s *= 2
    return {u: min(marked[key] for key in sides) for u, sides in keys.items()}, tops


def lower_partners(paths, key):
    least = {}
    for (i, a), label in key.items():
        v = (paths[i][0], i, a)
        least[label] = min(least.get(label, v), v)
    answer = {}
    for (i, a), label in key.items():
        v = least[label]
        if v[0] < paths[i][0]:
            answer[i] = min(answer.get(i, (a, v)), (a, v))
    return answer


def check():
    rng = Random(20261220)
    cases = [
        [(1, 0), (2, 0), (1, 3), (5, 6), (5, 6)],
        [(k, 130) for k in range(1, 241)],
        [(2**j-1, j+1) for j in range(1, 251)],
        [(2**4096, 4300), (3, 50), (1, 15), (2**97, 193), (27, 120)],
        [(rng.getrandbits(1000)+1, 2000) for _ in range(10)],
        [(2**200-1, 190), (2**223+1, 60), (3**133, 150)],
    ]
    errors = Counter()
    for paths in cases:
        actual, estimates = labels(paths)
        first, true = {}, {}
        for i, (x, t) in enumerate(paths):
            for a, v in enumerate(direct(x, t)):
                true[i, a] = v
                code = first.setdefault(v, (i, a))
                require(actual[i, a] == code, (i, a, code, actual[i, a]))
                delta = estimates[i][a]-v.bit_length()
                require(delta in (0, 1), ("length", i, a, delta))
                errors[delta] += 1
        left = lower_partners(paths, actual)
        right = lower_partners(paths, true)
        require(left == right, "partner list")
        print("launches", len(paths), "states", len(true), "classes", len(first),
              "with lower partners", len(left))
    print("Length errors:", dict(errors))
    require(errors[1] > 0, "no rounded lengths in replay")


if __name__ == "__main__":
    check()
