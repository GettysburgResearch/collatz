"""Finite checks for DEPTH.md. Numerical checks use the stated tolerances."""

from cmath import exp
from fractions import Fraction as F
from math import ceil, log, pi, sin

from check_lowpass import negative_step, trit_row


def sinc4(t):
    return (sin(pi * t) / (pi * t)) ** 4 if t else 1.0


def hat(t):
    t = abs(t)
    return (max(0, 2-t)**3 - 4*max(0, 1-t)**3) / 6


def check_poisson(row, z, A):
    L = len(row)
    K = int(2 * A * L / z)
    phi = [sum(float(w) * exp(2j*pi*k*n/L) for n, w in enumerate(row))/L
           for k in range(L)]
    frequency = sum(hat(k*z/(A*L)) * exp(-2j*pi*k*z/L) * phi[k % L]
                    for k in range(-K, K+1)) / (A*z)
    # For these inputs max(h)<L and the omitted quartic tail is below 2e-11.
    cutoff = 50000
    physical = sum(float(row[n % L]) * sinc4(A*(n/z-1))
                   for n in range(-cutoff, cutoff+1)) / z**2
    assert abs(physical - frequency) < 1e-9
    assert physical >= float(row[z % L]) / z**2 - 1e-13


def rate_ratio(w):
    return F(3*w, 3*w-1)**2


def find_cycles(q):
    found = {}
    for start in range(1, q+1, 2):
        x = start
        cycle = []
        seen = set()
        for _ in range(4*q*q):
            if x in seen:
                break
            cycle.append(x)
            seen.add(x)
            x = negative_step(x)
            if x == start:
                ratio = F(1)
                for y in cycle:
                    ratio *= rate_ratio(y)
                rho = log(float(ratio))/len(cycle)
                if rho >= 1/q:
                    found[min(cycle)] = (len(cycle), rho)
                break
    return list(found.values())


def check_filter(q):
    cycles = find_cycles(q)
    bounds = [1/q] + sorted(r for _, r in cycles if r <= 2/q) + [2/q]
    width, threshold = max((b-a, (a+b)/2) for a, b in zip(bounds, bounds[1:]))
    assert width >= 1/(q*(q+1)) - 1e-13
    high = []
    for length, rho in cycles:
        if rho <= threshold:
            continue
        d = length * ceil(24*q*(q+1)*log(2*q) / length)
        assert d % length == 0
        high.append((d, rho))
        # Exact cancellation in a single-lap identity, before large powering.
        assert length <= 4*q*q
    for rho in [r for _, r in cycles if r < threshold] + [0, 1/q]:
        if rho == 1/q and min((r-rho for _, r in high), default=1) < 1/(q*(q+1)):
            continue
        assert all((r-rho)*d >= 24*log(2*q) - 1e-10 for d, r in high)
    return sum(d for d, _ in high)


def check_extensions():
    checked = 0
    for start in range(1, 100, 2):
        path = [start]
        while len(path) <= 256 and negative_step(path[-1]) not in path:
            path.append(negative_step(path[-1]))
        if len(path) > 256:
            continue
        tau = path.index(negative_step(path[-1]))
        cycle = path[tau:]
        length = len(cycle)
        ratio = F(1)
        for w in cycle:
            ratio *= rate_ratio(w)
        V = [F(1)]
        for w in path[:tau]:
            V.append(V[-1] * rate_ratio(w))
        ext = [F(0)]*tau + [V[tau]]
        for j in range(tau-1, -1, -1):
            ext[j] = ext[j+1] / rate_ratio(cycle[(j-tau) % length])
        for j in range(tau, tau + 3*length):
            ext.append(ext[-1] * rate_ratio(cycle[(j-tau) % length]))
        for j in range(len(ext)-length):
            assert ext[j+length] == ratio * ext[j]
        checked += 1
    return checked


def main():
    row = [F(1)]
    for _ in range(4):
        row = trit_row(row)
        for z, A in [(1, 2), (3, 1), (7, 1.25)]:
            check_poisson(row, z, A)
    print("12 numerical Poisson checks and", check_extensions(), "exact periodic extensions")
    for q in (2, 5, 13, 23, 71, 120):
        print("q", q, "filter degree", check_filter(q))


if __name__ == "__main__":
    main()
