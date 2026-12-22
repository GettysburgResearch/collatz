"""Finite arithmetic controls and small Fourier tables for DYADIC.md."""

from cmath import exp, pi
from collections import Counter

from checks import check, shortcut


def parity_word(x, n):
    bits = 0
    for j in range(n):
        bits |= (x % 2) << j
        x = shortcut(x)
    return bits


def count_pairs():
    cuts = pairs = 0
    for n in range(3, 25):
        k = (n + 1) // 2
        m = n - k
        modulus = 1 << m
        partial = []
        for b in range(1, 1 << k, 2):
            word = parity_word(b, k)
            slope = pow(3, word.bit_count(), modulus)
            j = pow(b * slope, -1, modulus)
            partial.append((word, j))
        for t in range(2, n):
            counts = Counter((word >> t, j) for word, j in partial)
            check(max(counts.values()) <= (t+1) << (k-m),
                  "pair occupancy")
            check(m-max(0, k-t) >= (t+1)//2, "loss inequality")
            cuts += 1
            pairs += len(partial)
    print("cut parameters", cuts, "prefix cases", pairs)


def ordinary():
    tested = 0
    for n in range(3, 10):
        modulus = 1 << n
        words = {x: parity_word(x, n) for x in range(1, modulus, 2)}
        check(len(set(words.values())) == len(words), "parity bijection")
        for u in words:
            for v in words:
                check(parity_word(u*v, n) == words[(u*v) % modulus],
                      "ordinary product parity")
                tested += 1
    print("ordinary products", tested)



def exact_rank(n):
    modulus = 1 << n
    size = modulus // 4
    mask = (1 << size) - 1
    row = sum(((parity_word(pow(5, j, modulus), n) >> (n-1)) << j)
              for j in range(size))
    basis = {}
    for _ in range(size):
        v = row
        while v:
            i = v.bit_length() - 1
            if i not in basis:
                basis[i] = v
                break
            v ^= basis[i]
        row = ((row << 1) & mask) | (row >> (size-1))
    check(len(basis) == size//2 + 1, "exact subgroup rank")
    return len(basis)


def fft(data, roots):
    size = len(data)
    if size == 1:
        return data
    subroots = roots[::2]
    left = fft(data[::2], subroots)
    right = fft(data[1::2], subroots)
    output = [0j] * size
    for j in range(size//2):
        z = roots[j] * right[j]
        output[j] = left[j] + z
        output[j+size//2] = left[j] - z
    return output


def max_character(n, t):
    # For this finite range explicitly enumerate G as +/-5^j.
    modulus = 1 << n
    size = modulus // 4
    positive = [pow(5, j, modulus) for j in range(size)]
    negative = [modulus-x for x in positive]
    check(len(set(positive+negative)) == 2*size, "character indexing")
    y0 = [parity_word(x, n) >> t for x in positive]
    y1 = [parity_word(x, n) >> t for x in negative]
    check(set(Counter(y0+y1).values()) == {1 << (t-1)},
          "block distribution")
    roots = [exp(2j*pi*k/size) for k in range(size)]
    values = [0.0] * (2*size)
    for y in range(1 << (n-t)):
        a = fft([int(u == y) for u in y0], roots)
        b = fft([int(u == y) for u in y1], roots)
        for j in range(size):
            values[j] += abs(a[j]+b[j]) / (2*size)
            values[j+size] += abs(a[j]-b[j]) / (2*size)
    check(abs(values[0]-1) < 1e-10, "constant character")
    bound = (2*(t+1) / (1 << ((t+1)//2)))**0.5
    maximum = max(values[1:])
    check(maximum <= bound + 1e-10, "numerical character test")
    return maximum, bound


if __name__ == "__main__":
    count_pairs()
    ordinary()
    print("subgroup ranks N=3..12", [exact_rank(n) for n in range(3, 13)])
    print("N t max_nonconstant rho_t")
    for n, t in ((10, 3), (12, 9), (14, 9), (16, 12), (18, 16)):
        maximum, bound = max_character(n, t)
        print(n, t, f"{maximum:.8f}", f"{bound:.8f}")
