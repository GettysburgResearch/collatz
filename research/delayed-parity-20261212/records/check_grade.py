"""Check the source condition at the first peak by two integer enumerations."""

from collections import Counter
from check_series import require, root, step


def forward(x, n):
    score = best = q = t = k = 0
    y = x
    for i in range(1, n + 1):
        q += x % 2
        score += -9 if x % 2 else 11
        x = step(x)
        if score > best:
            best, t, k, y = score, i, q, x
    return t, k, y


def sources(v, t, upper, q=0, score=0):
    # Every nonempty suffix must have positive score. All its preimages
    # of a state >=3 lie strictly above that state by SHARP section 1.
    if not t:
        yield v, q
        return
    # Intermediate states may be larger than the source. Even the
    # largest forward step takes u+1 to at most (3/2)(u+1).
    if (v+1)*2**t > upper*3**t:
        return
    yield from sources(2*v, t-1, upper, q, score+11)
    if score > 9 and v % 3 == 2:
        odd = (2*v-1)//3
        yield from sources(odd, t-1, upper, q+1, score-9)


def inverse(lo, n):
    out = {}
    for y in range(3, 2*lo):
        for t in range(n-1):
            if root(n-t, y):
                for x, k in sources(y, t, 2*lo):
                    if lo <= x < 2*lo:
                        require(x not in out)
                        out[x] = (t, k, y)
    return out


if __name__ == "__main__":
    checked = kept = discarded = 0
    for lo in (1, 2, 3, 7, 19, 83, 128, 255):
        for n in (2, 4, 9, 13, 20, 27):
            a = {x: forward(x, n) for x in range(lo, 2*lo)}
            b = inverse(lo, n)
            require({x: row for x, row in a.items() if row[0] <= n-2} == b)
            checked += lo
            kept += len(b)
            discarded += sum(t > n-2 and y <= 2 for t, k, y in a.values())
    # Use (3) without any floating logarithms.
    counts = Counter()
    for m in range(1, 41):
        k = ((3**m).bit_length()-1)//2
        x0 = 3**(m-k)
        require(4**k < 3**m < 4**(k+1))
        for x in range(x0, 2*x0):
            t, grade, y = forward(x, 3*m)
            if grade == k:
                counts[m] += 1
                if m >= 4:
                    require(t <= 3*m-2)
    print("Sources, interior, final 1 or 2:", checked, kept, discarded)
    print("Nonzero counts at n=3m up to m=40:", dict(counts))
