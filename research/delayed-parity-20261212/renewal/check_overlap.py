"""Finite tests for OVERLAP. Use doubles for Fourier laws and binary entropy."""

from math import cos, log2, pi, sqrt

from check_lists_entropy import law, need, trajectory


def entropy(masses):
    """Total mass times entropy after normalization."""
    mass = sum(masses)
    return sum(x * log2(mass/x) for x in masses if x > 0)


def check(precision, j, shift, event):
    """Check projected phases and the conditional mixture before asymptotics."""
    size = 2 << precision
    n = 2 << j
    m = j - precision

    def restricted(l, s):
        return [weight if 3**s * h % size in event else 0.
                for h, weight in enumerate(law(l, s))]

    left = restricted(j, shift)
    upper = restricted(j+1, shift)
    right = [0.] * n
    for h, weight in enumerate(restricted(j, shift+1)):
        right[(3*h) % n] = weight
    mixed = [(left[h] + right[h])/2 for h in range(n)]
    need(max(abs(mixed[h]-upper[h]-upper[h+n]) for h in range(n)) < 1e-10)
    need(entropy(upper) >= entropy(mixed)-1e-10)
    need(entropy(mixed) >= (entropy(left)+entropy(right))/2-1e-10)

    def arm(d):
        return [law(precision, shift+d)[h * pow(3, -d, size) % size]
                for h in range(size) if (3**shift*h) % size in event]

    for c in [1, 3, 9, 27]:
        actual = sum(p * (1-cos(2*pi*c*h/n))/2 for h, p in enumerate(left))
        diagonal = cross_bound = 0.
        for z in range(1 << m):
            a, b = trajectory(z, m), trajectory(z+c, m)
            if a == b:
                continue
            u, v = arm(a[0]), arm(b[0])
            diagonal += (sum(u)+sum(v))/(4 << m)
            cross_bound += sum(sqrt(x*y) for x, y in zip(u, v))/(2 << m)
        need(abs(actual-diagonal) <= cross_bound + 1e-10)


if __name__ == "__main__":
    count = 0
    for precision in [1, 2]:
        for j in range(precision+1, 7):
            for shift in range(4):
                for mask in range(1, 1 << (1 << precision)):
                    event = {2*i+1 for i in range(1 << precision) if (mask >> i) & 1}
                    check(precision, j, shift, event)
                    count += 1
    print("Conditional mixtures:", count)
    print("Translated differences:", 4*count)
