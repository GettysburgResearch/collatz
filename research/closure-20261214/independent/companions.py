"""Exact cut for the finite-state affine maps in COMPANIONS.md."""
from itertools import product


def triple(y):
    q = 0
    for _ in range(3):
        e = y % 2
        q += e
        y = (3**e * y + e) // 2
    return q, y


def child(mu, state, bit):
    d, b = state
    a = mu * 3**d
    q, t = triple(b - bit*a)
    j = d + q - 2
    if j < 0:
        return (-1, 0)
    return j, t + bit*mu*3**j


def filter_states(mu, height):
    states = {(d, b) for d in range(height+1)
              for b in range(-(10-mu)*3**d, 0)}
    rounds = 0
    while True:
        keep = set()
        for state in states:
            for bit in [0, 1]:
                nxt = child(mu, state, bit)
                if nxt[0] <= height and nxt not in states:
                    break
            else:
                keep.add(state)
        if keep == states:
            return states, rounds
        states = keep
        rounds += 1


# Direct affine labels, with successors in order for delta=0,1.
A, B, C = (2, -5), (3, -7), (5, -5)
TABLE = {A: (A, A), B: (B, B), C: (C, C),
         (6, -14): (A, A), (6, -13): ((6, -14), A),
         (18, -38): ((6, -14), A), (18, -36): ((6, -13), (6, -14)),
         (9, -19): (B, B), (9, -18): ((9, -19), B)}


def check():
    for residue in range(8):
        q, t = triple(residue)
        offset = 8*t - 3**q*residue
        assert offset <= 10*3**max(0, q-2)
    found = set()
    for mu in range(1, 10):
        states, n = filter_states(mu, 5)
        print(mu, n, [sum(j == d for j, b in states) for d in range(6)])
        if not any(d == 0 for d, b in states):
            continue
        assert not any(d in [3, 4] for d, b in states)
        found.update((mu*3**d, b) for d, b in states if d < 3)
    assert found == set(TABLE)
    for (a, b), bit in product(TABLE, [0, 1]):
        ap, bp = TABLE[a, b][bit]
        # Two input representatives verify the affine identity on the class.
        for z in [-bit, 8-bit]:
            q, yp = triple(a*z + b)
            assert 9*ap == 3**q*a
            assert yp == ap*((9*z + bit)//8) + bp
    for source, bits in product(TABLE, product([0, 1], repeat=3)):
        state = source
        for bit in bits:
            state = TABLE[state][bit]
        assert state in {A, B, C}
    print("All nine states verified.")


if __name__ == "__main__":
    check()
