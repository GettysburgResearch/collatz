"""Exact peak and digit counts. No asymptotic conclusions are checked."""

from collections import Counter
from check_grade import forward
from check_series import require


def both_counts(m):
    n = 8*m
    grades = Counter()
    arrivals = late = 0
    for x in range(1, 3**m+1):
        t, k, y = forward(x, n)
        grades[k] += 1
        # Independently reconstruct the prefix from a reversed score scan.
        bits = []
        score = 0
        z = x
        u = q = 0
        while len(bits) < n:
            b = z & 1
            bits.append(b)
            z = (3*z+1 if b else z) >> 1
            if z != 1 and not u:
                q += b
            if z == 1 and not u:
                u = len(bits)
                q += b
        suffix = date = n
        minimum = 0
        while suffix:
            suffix -= 1
            score += 11-20*bits[suffix]
            if score <= minimum:
                minimum = score
                date = suffix
        require(t == date and k == sum(bits[:date]))
        if x == 1:
            u, q = 0, 0
        if y == 1:
            require((u or x == 1) and k == q+(n-u)//2)
            arrivals += 1
        elif t >= n-1:
            late += 1
    hit = control = 0
    for k, count in grades.items():
        z = 3**k
        require(bin(z)[2:].startswith("11") == (2*z >= 3*2**(z.bit_length()-1)))
        hit += count*int(bin(z)[2:].startswith("11"))
        p = 1
        while 3*p <= 2**k:
            p *= 3
        control += count*int(2**k >= 2*p)
    return 3**m, hit, control, arrivals, late


if __name__ == "__main__":
    print("m, sample, leading 11, ternary 2, peak at 1, other last dates")
    for m in range(1, 10):
        print(m, *both_counts(m))
