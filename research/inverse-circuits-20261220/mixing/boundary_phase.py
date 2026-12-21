"""One specified cyclic coefficient, by a weighted ballot recurrence.

All path counts and integer comparisons are exact. Complex phases use
floating point. No interval certification or limiting estimate is claimed.
"""
from cmath import exp
from math import pi


def phase(l):
    """Return q, population, mean exp(pi i D / 2^l) on positive words."""
    three = [1]
    while three[-1] < (1 << l):
        three.append(three[-1]*3)
    q = len(three)-1
    assert (1 << l) < three[q] < (2 << l)
    W = [0j]*(q+1)
    C = [0]*(q+1)
    W[0] = C[0] = 1
    low = 0
    for i in range(l):
        while three[low] <= (2 << i):
            low += 1
        # j is the count AFTER the new letter. Descending order keeps
        # both inputs to this recurrence at the preceding date.
        for j in range(min(i+1, q), max(low, q-l+i+1)-1, -1):
            angle = pi*(three[q-j]/(1 << (l-i)))
            W[j] += exp(1j*angle)*W[j-1]
            C[j] += C[j-1]
        W[low-1] = C[low-1] = 0
    return q, C[q], W[q]/C[q]


def brute(l, q):
    z = 0j
    size = 0
    for x in range(1 << l, 2 << l):
        y, p = x, 1
        for i in range(1, l+1):
            p *= 1+2*(y & 1)
            y = ((1+2*(y & 1))*y+(y & 1))//2
            if p <= 1 << i:
                break
        else:
            if p == 3**q:
                size += 1
                z += (-1)**(y & 1)*exp(-1j*pi*((p*x) % (2 << l))/(1 << l))
    return size, z/size


if __name__ == "__main__":
    assert __debug__
    for l in range(1, 17):
        k = 1
        while k < (1 << l):
            k *= 3
        if k >= 2 << l:
            continue
        q, count, z = phase(l)
        actual, check = brute(l, q)
        assert count == actual and abs(z-check) < 1e-12
    for l in [20, 101, 201, 500, 1000, 1001, 1003]:
        q, count, z = phase(l)
        print(f"l={l} q={q} count_bits={count.bit_length()} abs={abs(z):.8f}")
