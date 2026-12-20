"""Exact all-mask optimum for finite visit tables. No limiting assertion."""
from check_binary_law import labels, transform


def replay(n, values):
    m = 1 << n
    w = [b*b for b in transform(values)]
    w[0] = 0
    total = sum(w)
    assert total == sum(values)*(m-sum(values))
    for j in range(n):
        b = 1 << j
        for i in range(m):
            if i&b:
                w[i] += w[i^b]
    assert w[-1] == total
    if not total:
        return
    best = [0]*(n+1)
    for i,v in enumerate(w):
        k = i.bit_count()
        if v>w[best[k]]:
            best[k] = i
        if n<=9:
            counts = {}
            for x,f in enumerate(values):
                counts[x&i] = counts.get(x&i,0)+f
            assert sum(c*c for c in counts.values())*(1 << k)-sum(values)**2 == v
    k = n//2
    top = (m-1) ^ ((1 << (n-k))-1)
    print(n, k, format(best[k],f"0{n}b"), w[best[k]], w[top], total)


if __name__ == "__main__":
    print("n shown best_mask best_energy upper_bits_energy variance (units 2^-2n)")
    for n in range(3,17):
        replay(n, labels(n,5*n)[0])
