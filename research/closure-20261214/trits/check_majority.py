"""Arithmetic checks behind MAJORITY. No assertion about large octaves."""
from fractions import Fraction
from math import floor, log2


def step(x):
    return (x // 2) if x % 2 == 0 else ((3*x + 1) // 2)


def next_odd(x):
    assert x % 2 == 1
    x = step(x)
    while x % 2 == 0:
        x = step(x)
    return x


def odd_predecessors():
    count = 0
    for x in range(1, 10_000, 2):
        if x % 3 == 0:
            continue
        ys = [(2**k*x-1)//3 for k in range(1, 7)
              if 2**k*x % 9 in (4, 7)]
        assert len(set(ys)) == 2
        for y in ys:
            assert y % 2 == 1 and y % 3 and 3*y < 64*x
            assert next_odd(y) == x
            count += 1
    return count


def verify_record(a, n):
    gamma = log2(3)
    mu = 1-gamma/2
    states, counts = [a], [0]
    while states[-1] > 2:
        assert len(states) < 1000
        counts.append(counts[-1] + states[-1] % 2)
        states.append(step(states[-1]))
    tau = len(states)-1
    scores = [22*t-35*counts[t] for t in range(tau)]
    t = scores.index(max(scores))
    z, j = states[t], counts[t]
    assert z >= 3
    assert all(scores[i] < scores[t] for i in range(t))
    assert all(scores[i] <= scores[t] for i in range(t, tau))
    l_z = tau-t
    # Test both phases at a date after entry, preserving exact multiplicative
    # powers. Include the requested critical date whenever it is late enough.
    base = max(floor(n/mu), tau)
    for L in (base, base+1):
        r, phi = divmod(L-tau, 2)
        x, q = a, 0
        for _ in range(L):
            q += x % 2
            x = step(x)
        assert x == (step(states[tau]) if phi else states[tau])
        tail_count = counts[-1]-j + phi*(states[-1] % 2)
        assert (t, j) == (L-l_z-phi-2*r, q-tail_count-r)
        # Exponentiate (8) exactly at d=2, with 2^h = 4/3.
        s_factor = Fraction((2**t)*z, (2**n)*3**j)
        b_factor = Fraction(2**L, (2**n)*3**q)
        assert s_factor == (b_factor * z * Fraction(3**tail_count, 2**(l_z+phi))
                            * Fraction(3, 4)**r)
        u = Fraction(a*3**j, z*2**t)
        assert 1 <= s_factor*u < 2
        assert s_factor*u*Fraction(z, a)/z == Fraction(1, 2**n)


if __name__ == "__main__":
    predecessors = odd_predecessors()
    examples = 0
    for n in range(2, 14):
        for a in range(2**n, 2**(n+1)):
            verify_record(a, n)
            examples += 1
    print(f"{predecessors} odd predecessors, {examples} selected records, "
          f"{2*examples} exact grade and phase identities")

