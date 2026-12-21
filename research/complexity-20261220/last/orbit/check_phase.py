"""Finite identities for PHASE. The rotations are evaluated by rational mantissas."""
from fractions import Fraction as F
from itertools import product


def T(x):
    return (3*x+1)//2 if x % 2 else x//2


def norm(x, b):
    x = F(x)
    while x >= b:
        x /= b
    while x < 1:
        x *= b
    return x


def labels(z, cuts):
    # Singletons at cuts are separately labeled.
    return sum(int(z > c)+int(z >= c) for c in cuts)


def trace(x, n, b):
    shift = int(b == F(3, 2))
    ratio = {F(2): F(3), F(3): F(1, 2), F(3, 2): F(1, 2)}[b]
    y = norm(x+shift, b)
    ideal = y
    correction = F(1)
    result = []
    for _ in range(n):
        bit = x % 2
        a = int(b == 3 or b == 2 and bit or b == F(3, 2) and not bit)
        step = ratio**a
        gain = ((F(x+2, x+1) if not bit else F(1)) if shift
                else (F(3*x+1, 3*x) if bit else F(1)))
        assert gain >= 1
        assert a or gain == 1
        assert y == norm(ideal*correction, b)
        result.append((bit, ideal, y, a))
        x = T(x)
        y = norm(y*step*gain, b)
        assert y == norm(x+shift, b)
        ideal = norm(ideal*step, b)
        correction *= gain
    return tuple(result)


def lifting(n):
    words = set()
    runs = 0
    for x in range(1, 2**n+1):
        for b in [F(2), F(3), F(3, 2)]:
            tr = trace(x, n, b)
            word = tuple(t[0] for t in tr)
            if b == 2:
                words.add(word)
            else:
                assert word in words
            for (_, u, v, a), (_, uu, vv, _) in zip(tr, tr[1:]):
                if not a:
                    assert (u, v) == (uu, vv)
            runs += len(tr)
    assert len(words) == 2**n
    return runs


def mistake_test(n):
    trials = 0
    for b in [F(2), F(3), F(3, 2)]:
        cuts = (F(1), (b+1)/2)
        records = [trace(x, n, b) for x in range(1, 1+2**n)]
        for parity_mask in product(range(2), repeat=4):
            for r in range(1, n+1):
                good = {}
                actual, error_cost = set(), 0
                for tr in records:
                    s = 0
                    states, errors = [], []
                    for i, (w, phase, _, _) in enumerate(tr):
                        label = labels(phase, cuts)
                        pred = parity_mask[label % 4] ^ s
                        states.append(s)
                        errors.append(pred != w)
                        s = (s+label+w) % 2
                    error_cost += r * sum(errors)
                    for start in range(n-r+1):
                        w = tuple(t[0] for t in tr[start:start+r])
                        actual.add(w)
                        if not any(errors[start:start+r]):
                            # All possible active-count labels, regardless of the outputs.
                            y = tr[start][1]
                            f = F(3) if b == 2 else F(1, 2)
                            key = (states[start],
                                   tuple(labels(norm(y*f**a,b), cuts) for a in range(r)))
                            assert good.setdefault(key, w) == w
                        trials += 1
                assert len(good) <= 2*(2*r*len(cuts)+1)
                assert len(actual) <= len(good)+error_cost
    return trials


if __name__ == "__main__":
    print("Exact rotation steps", lifting(10))
    print("Windows with truthful feedback", mistake_test(6))
