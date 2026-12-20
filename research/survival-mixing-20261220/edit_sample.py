"""Finite sampled experiment for FLIP. Pure Python, needs Python 3.10+."""
from random import Random


def step(y):
    return (3*y + 1)//2 if y % 2 else y//2


def make_table(k):
    table = []
    for x in range(1 << k):
        y = x
        mask = 0
        for j in range(k):
            mask |= (y & 1) << j
            y = step(y)
        table.append((mask, 3**mask.bit_count(), y))
    return table


BLOCK = 12
TABLE = make_table(BLOCK)


def parity(x, n):
    mask = 0
    for i in range(0, n, BLOCK):
        part, mult, add = TABLE[x & ((1 << BLOCK)-1)]
        mask |= part << i
        x = (x >> BLOCK) * mult + add
    return mask & ((1 << n)-1)


def parameters(n):
    # The final strictly positive multiplicative excess must be a new minimum.
    q = 0
    p3 = [1]
    for i in range(1, n+1):
        if p3[-1] < 1 << i:
            p3.append(3*p3[-1])
            q += 1
    for j in range(1, q):
        d = p3[j].bit_length()-1
        assert d < n and p3[j] << n > p3[q] << d
    return q, p3, pow(3, -q, 1 << n)


def sample(n, params, rng):
    q, p3, inv = params
    seq = [1]*q+[0]*(n-q)
    rng.shuffle(seq)
    j = k = l = 0
    for i, e in enumerate(seq, 1):
        j += e
        if p3[j-k] < 1 << (i-l):
            k, l = j, i
    seq = seq[l:] + seq[:l]
    d = ones = w = 0
    for i, e in enumerate(seq):
        if e:
            w |= 1 << i
            d = 3*d + (1 << i)
            ones += 1
        assert p3[ones] > 1 << (i+1)
    x = (-d*inv) % (1 << n)
    assert parity(x, n) == w
    return x, w


def run(n, trials):
    rng = Random(20261220+n)
    params = parameters(n)
    total = fuses = kept = 0
    sx = sy = sm = 0.
    worst = []
    positions = list(range((n+3)//4, n//2+1))
    for _ in range(trials):
        x, orig = sample(n, params, rng)
        err = 0.
        for a in positions:
            u = orig >> a
            y = x ^ (1 << a)
            v = parity(y, n)
            assert ((orig ^ v) & ((1 << (a+1))-1)) == (1 << a)
            v >>= a
            l = n-a
            sx += u.bit_count()/l
            sy += v.bit_count()/l
            sm += (u ^ v).bit_count()/l
            err = max(err, abs(v.bit_count()/l - .5))
            total += 1
            if u.bit_count() == v.bit_count():
                # At equal counts, fusion by n iff their endpoints coincide.
                xx, yy = x, y
                for _ in range(n):
                    xx, yy = step(xx), step(yy)
                fuses += xx == yy
            if v.bit_count() >= u.bit_count():
                # Check actual growth, including any score correction.
                yy = y
                for _ in range(n):
                    yy = step(yy)
                    if yy <= y:
                        break
                else:
                    kept += 1
            else:
                # Even the largest possible accumulated correction under
                # strict survival cannot save a negative terminal score here.
                b = params[0]-u.bit_count()+v.bit_count()
                if y <= n or 3**b * (y+n) >= (1 << n)*y:
                    yy = y
                    for _ in range(n):
                        yy = step(yy)
                        if yy <= y:
                            break
                    else:
                        kept += 1
        worst.append(err)
    worst.sort()
    print(n, params[0], trials, total, fuses, kept,
          *(f"{z:.6f}" for z in (sx/total, sy/total, sm/total,
                                   worst[trials//2], worst[(trials*9)//10])),
          flush=True)


if __name__ == "__main__":
    print("n q trials edits fusions grows mean_x mean_y mismatch worst_p50 worst_p90")
    for n in (84, 569, 1054):
        run(n, 1024)

