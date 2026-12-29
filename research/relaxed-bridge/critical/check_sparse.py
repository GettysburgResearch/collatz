"""Finite arithmetic checks for Sparse. No probabilistic asymptotics."""
from fractions import Fraction
from itertools import product


def step(x):
    return (3*x + 1)//2 if x % 2 else x//2


def crossing(bits, threshold):
    """First crossing before a positive score, with affine numerator."""
    q = intercept = 0
    for t, bit in enumerate(bits, 1):
        q += bit
        intercept = (3*intercept + 2**(t-1)) if bit else intercept
        if 11*t > 20*q:
            break
        if 3**q >= threshold * 2**t:
            return bits[:t], q, intercept
    return None


def test_words(k, m, shift):
    assert k >= m+3 and 3**m < 2**k
    threshold = 2**shift
    words = set()
    for tape in product((0, 1), repeat=m):
        hit = crossing(tape, threshold)
        if hit:
            words.add(hit)
    assert words
    prob = tilted = cost = 0
    for w, q, _ in words:
        prob += Fraction(1, 2**len(w))
        tilted += Fraction(3**q, 4**len(w))
        cost += Fraction(1, 3**q)
    assert cost <= prob/threshold <= tilted/threshold**2
    assert tilted <= 1
    launches = 0
    for x in range(2**k, 9*2**(k-3)):
        y = x
        departures = []
        for _ in range(m):
            departures.append(y % 2)
            y = step(y)
        hit = crossing(tuple(departures), threshold)
        if not hit:
            continue
        assert hit in words
        w, q, intercept = hit
        y = x
        for _ in w:
            y = step(y)
        assert 2**(k+shift) <= y < 2**(k+shift+1)
        assert 2**len(w) * y == 3**q * x + intercept
        assert y % 3**q == intercept * pow(2, -len(w), 3**q) % 3**q
        launches += 1
    assert launches == 2**(k-3)*prob
    return len(words), launches

def test_records():
    checked = 0
    for x in range(1, 4097):
        y = x
        states = [x]
        scores = [0]
        best = 0
        for t in range(1, 81):
            scores.append(scores[-1] + 11 - 20*(y % 2))
            y = step(y)
            if scores[-1] > best:
                best = scores[-1]
                if y > 2:
                    assert y < min(states)
                    checked += 1
            if t > 1 and max(scores[1:-1]) > 0:
                assert (scores[-1] > max(scores[:-1])) == (
                    scores[-1] > max(scores[1:-1]))
            states.append(y)
    return checked


if __name__ == "__main__":
    counts = [test_words(18, 11, shift) for shift in range(1, 7)]
    print("Thresholds 2..64, crossing prefixes and exact hits:", counts)
    print("Strict records above two:", test_records())
