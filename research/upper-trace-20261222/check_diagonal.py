"""Checks for the exact filters and the fixed-modulation tests. Standard library."""
from cmath import exp
from math import comb, pi

from check_trace import affine, require, run


def check_cells(q, d, m):
    # Expand the multiplier on each possible source x at displacement x-j.
    # In Z[z]/(z^(M/2)+1) a monomial needs one signed integer coefficient.
    M = 1 << m
    half, width = M//2, M//q
    require(width % 2 == 0, (q, m))
    for x in range(M):
        if x % q == d:
            continue  # checked by an actual common-endpoint test below
        coeff = [0]*half
        for a in range(q-1):
            for i in range(width):
                h = width//2 + i + a*width
                p = (h*x) % M
                r = (p - d*(a+1)*width) % M
                coeff[p % half] += 1 if p < half else -1
                coeff[r % half] -= 1 if r < half else -1
        require(coeff[0] == (M if x == 0 else 0) and not any(coeff[1:]),
                ("cyclotomic multiplier", q, d, m, x))


def check_absent():
    for j in (0, 6, 14, 22, 30):
        x = (j+23) % 32
        require(run(x-1, 5)[::2] == run(x, 5)[::2], ("absent", j, x))
    require(run(4, 3)[::2] == run(5, 3)[::2], "eight cells")
    require(run(22, 5)[::2] == run(23, 5)[::2] == (20, 3), "32 cells")


def fft(data):
    """Unnormalized transform with positive exponent."""
    n = len(data)
    if n == 1:
        return data
    even, odd = fft(data[::2]), fft(data[1::2])
    shift = [exp(2j*pi*i/n)*z for i, z in enumerate(odd)]
    return [u+w for u, w in zip(even, shift)] + [u-w for u, w in zip(even, shift)]


def apply_filter(f, q, d):
    # Fourier diagnostics only. Two positive FFTs, with the second reversed.
    M = len(f)
    width = M//q
    out = [0j]*M
    freq = fft(f)
    for a in range(q-1):
        start = (2*a+1)*width//2
        for h in range(start, start+width):
            out[h] = (freq[h]/M * (1-exp(2j*pi*h/M))
                      * (1-exp(-2j*pi*d*(a+1)/q)))
    z = fft(out)
    return [z[-j] for j in range(M)]


def test_word_table(m, t):
    M = 1 << m
    f = [-1]*M
    for w in range(M):
        d, p = affine(m, w)
        x = (-d*pow(p, -1, M)) % M
        require(f[x] == -1, ("residue", m, w))
        f[x] = int(w.bit_count() >= t)
    for q, d, residues in ((8, 5, [0]), (32, 23, [0, 6, 14, 22, 30])):
        out = apply_filter(f, q, d)
        for j in range(M):
            if j % q in residues:
                require(abs(out[j]-(f[j]-f[j-1])) < 1e-10, ("DFT", m, j, q))
    return f


def direct(v, s):
    return int(run(v, 7*s)[2] > 4*s) - int(run(3*v, 7*s)[2] >= 4*s)


def jump(x, m, t):
    return int(run(x, m)[2] >= t) - int(run(x-1, m)[2] >= t)


def test_counts():
    for v in range(1, 513):
        for s in range(1, 17):
            z = direct(v, s)
            a = jump(2**(s+1)*v, 8*s+1, 4*s+1)
            b = jump(3*2**s*v, 8*s, 4*s)
            require(a-b == z, ("cancellation", s, v))
            if v % 8 == 7 or v % 32 == 21:
                require(jump(3*v+1, 7*s, 4*s) == z, ("single", s, v))
    for v, count in [(21, list(range(1, 12))), (181, [1, 2]+list(range(4, 13)))]:
        require([s for s in range(1, 46) if direct(v, s) < 0] == count, v)
        for x in (v, 3*v):
            require(run(x, 512)[0] in (1, 2), ("hit", x))


def test_sparse(s, f):
    """Every retained precision and allowed class, including the empty suffix."""
    m = 7*s
    M = 1 << m
    count = 0
    for r in range(5, m+1):
        L = 1 << r
        # Folding the f table has the effect of subsampling the transform.
        folded = [sum(f[x::L]) for x in range(L)]
        out = apply_filter(folded, 32, 23)
        row = [comb(m-r, i) for i in range(m-r+1)]
        for v in range(L):
            if v % 8 != 7 and v % 32 != 21:
                continue
            j = 3*v+1
            a, b = (run(x, r)[2] for x in (j, j-1))
            exact = sum(row[max(0, 4*s-a):]) - sum(row[max(0, 4*s-b):])
            require(folded[j % L]-folded[(j-1) % L] == exact, ("fold", s, r, v))
            require(abs(out[j % L]-exact) < 1e-9, ("sparse DFT", s, r, v))
            count += 1
    print(f"s={s} all precisions: {count} signed class totals checked")


def test_bias(s, f):
    M = 1 << (7*s)
    for v, bits, first, second in [(7, 3, 2, 1), (21, 5, 0, 5)]:
        sample = [f[(3*x+1) % M] - f[(3*x) % M] for x in range(v, M, 1 << bits)]
        row = [comb(7*s-bits, i) for i in range(7*s-bits+1)]
        def good_count(prefix):
            return sum(row[max(0, 4*s-prefix):])
        require(sum(sample) == good_count(first)-good_count(second), ("bias", s, v))
        print(f"s={s} class={v} mod {1 << bits}: "
              f"negative={sample.count(-1)} zero={sample.count(0)} "
              f"positive={sample.count(1)} signed total={sum(sample)}")


if __name__ == "__main__":
    check_absent()
    for q, d, start in ((8, 5, 4), (32, 23, 6)):
        for m in range(start, 11):
            check_cells(q, d, m)
    print("exact cyclotomic multipliers and missing classes passed")
    for m in range(6, 15):
        f = test_word_table(m, (4*m)//7)
        if m % 7 == 0:
            test_bias(m//7, f)
            test_sparse(m//7, f)
    print("floating DFT and exact class totals passed")
    test_counts()
    print("8192 two-length comparisons, allowed single jumps and transient controls passed")
