"""Exact checks for PhraseJumps.md. Python 3, stdlib only."""


def shortcut(x):
    return (3*x + 1)//2 if x % 2 else x//2


def trajectory(x, n):
    out = [x]
    for _ in range(n):
        out.append(shortcut(out[-1]))
    return out


def states(y, word):
    # Iteratively maintain the exact numerator in the affine formula.
    num = y
    out = [y]
    for i, bit in enumerate(word):
        if bit:
            num = 3*num + (1 << i)
        assert num % (1 << (i+1)) == 0
        out.append(num >> (i+1))
    return out


def phrase_prefix(y, n, budget):
    word = []
    sizes = []
    while len(word) < n and len(sizes) < budget:
        s = len(word)
        ys = states(y, word)
        best, first = 0, None
        for j in range(s):
            diff = abs(ys[s]-ys[j])
            length = n-s if not diff else min(n-s, (diff & -diff).bit_length()-1)
            if length > best:
                best, first = length, j
        if best:
            d = s-first
            word.extend(word[first+i % d] for i in range(best))
        else:
            word.append(ys[s] % 2)
        sizes.append(max(1, best))
    return word, sizes


def text_parse(word):
    pos = 0
    sizes = []
    while pos < len(word):
        best = 1
        for j in range(pos):
            i = 0
            while pos+i < len(word) and word[j+i] == word[pos+i]:
                i += 1
            best = max(best, i)
        pos += best
        sizes.append(best)
    return sizes


def check_graph(launch, n, lists):
    # Construct even unused edges for small instances, following §3.
    trace = trajectory(launch, n)
    anchors = [t for t in range(n) if trace[t] in lists[t]] + [n]
    z = max(len(text_parse([v % 2 for v in trace[a:b]]))
            for a, b in zip(anchors, anchors[1:]))
    for budget in (z-1, z):
        edges = {}
        for t, proposals in enumerate(lists):
            for y in proposals:
                word, _ = phrase_prefix(y, n-t, budget)
                guessed = states(y, word)
                edges[t, y] = None
                for d, v in enumerate(guessed[1:], 1):
                    if t+d == n or v in lists[t+d]:
                        edges[t, y] = (t+d, v, guessed[:d+1])
                        break
        t, y = 0, launch
        while t < n and edges[t, y] is not None:
            j, v, block = edges[t, y]
            assert trace[t:j+1] == block
            t, y = j, v
        assert (t == n) == (budget >= z)


def lift(word):
    # Positive launch with specified departure word and one extra bit.
    c = q = 0
    for j, bit in enumerate(word):
        if bit:
            q += 1
            c = 3*c + (1 << j)
    size = 1 << len(word)
    return size + (-c*pow(3**q, -1, size)) % size


def main():
    for x in range(1, 4097):
        n = x.bit_length()
        bits, lengths = phrase_prefix(x, n, n)
        assert bits == [v % 2 for v in trajectory(x, n)[:-1]]
        assert lengths == text_parse(bits)
        if x <= 255:
            lists = [{(3**q*x >> t)+r for q in range(t+1) for r in range(2)}
                     for t in range(n)]
            check_graph(x, n, lists)
            check_graph(x, n, [{x}]+[set() for _ in range(n-1)])
    print("4096 full parses and 510 anchor graphs at both cutoff budgets passed")
    for word in ([1]*600, [1, 1, 0]*260, [1]*40 + [0]*40 + [1, 1, 0]*104):
        x = lift(word)
        bits, lengths = phrase_prefix(x, len(word), len(word))
        assert bits == word and lengths == text_parse(word)
        print(f"length={len(word)} phrases={len(lengths)} sizes={lengths}")


if __name__ == "__main__":
    main()
