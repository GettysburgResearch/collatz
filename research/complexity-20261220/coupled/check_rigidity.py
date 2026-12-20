"""Construct explicit large separating queries for RIGIDITY.md.

Every test below is finite and uses ordinary positive integers.
"""

from collections import Counter


def require(value):
    if not value:
        raise AssertionError("descent separation failed")


def step(z):
    return (3 * z + 1) // 2 if z & 1 else z // 2


def parities(f, x, h):
    result = []
    for _ in range(h):
        result.append(x % 2)
        x = f(x)
    return result


def live(bits):
    scale = 1
    for j, bit in enumerate(bits, start=1):
        if bit:
            scale *= 3
        if scale <= 1 << j:
            return False
    return True


def first_drop(f, x, h):
    y = x
    for j in range(1, h + 1):
        y = f(y)
        if y < x:
            return j
    return None


def separate(U, w, r, n):
    require(r >= 4 and n >= 100 * r)
    L = r + 2
    require(0 < abs(U(w) - step(w)) <= 1 << r)
    v = next(v for v in (w, U(w))
             if parities(U, v, L) != parities(step, v, L))
    P = 8 * r
    R = (3**P).bit_length() - 1 - P
    k = R - L
    require(k >= 3 * r - 2)
    u = (1 + (v << k)) * pow(3**P, -1, 1 << R) % (1 << R)
    x = (u << P) - 1
    require((3**P * u - 1 - (v << k)) % (1 << R) == 0)
    t_bits = parities(step, x, P + R)
    u_bits = parities(U, x, P + R)
    require(t_bits[:P] == [1] * P and t_bits[P:P + k] == [0] * k)
    require(t_bits[-L:] == parities(step, v, L))
    require(live(t_bits) and t_bits != u_bits)
    j = next(i for i in range(P + R) if t_bits[i] != u_bits[i]) + 1
    toggle = t_bits[j - 1] == 0
    x += int(toggle) << (j - 1)
    bits = parities(U, x, j)
    require(bits[-1] == 0 and parities(step, x, j)[-1] == 1)
    t = j
    while live(bits):
        require(t < 21 * r)
        if parities(U, x, t + 1)[-1]:
            x += 1 << t
        bits.append(0)
        t += 1
    require(parities(U, x, t) == bits)
    require(live(parities(step, x, t)))

    # Make the remaining n-1-t prescribed parities all odd using the T lift.
    y = x
    for _ in range(t):
        y = step(y)
    q = sum(parities(step, x, t))
    modulus = 1 << (n - 1 - t)
    h = -(y + 1) * pow(3**q, -1, modulus) % modulus
    X = (1 << (n - 1)) + (x + (h << t)) % (1 << (n - 1))
    require(X.bit_length() == n)
    require(parities(step, X, n - 1)[t:] == [1] * (n - 1 - t))
    require(parities(U, X, t) == bits)
    require(first_drop(step, X, n) is None)
    require(first_drop(U, X, t) is not None)
    return v == w, toggle, t - j


def periodic_map(r, residue, sign):
    def U(x):
        return step(x) + (sign << r if x % (2 << r) == residue else 0)
    return U


def unbounded(v):
    if not v % 2:
        return step(v)
    s = ((v + 1) & -(v + 1)).bit_length() - 1
    return step(v) + (1 - (-2)**s) // 3 - 1


def check_unbounded():
    # Section 6 example. Test full parity permutations and a full
    # small octave with the one-sided oracle disagreements.
    require(unbounded(1) == 2 and unbounded(2) == 1)
    h = 13
    codes = set()
    changes = 0
    for x in range(1, (1 << h) + 1):
        code = tuple(parities(unbounded, x, h))
        require(code == tuple(parities(unbounded, x + (1 << h), h)))
        codes.add(code)
        require(unbounded(x) > 0)
        if x.bit_length() == h:
            changes += (first_drop(step, x, h) is None
                        and first_drop(unbounded, x, h) is not None)
    require(len(codes) == 1 << h and changes > 0)
    print("unbounded example: parity words, one-way errors", len(codes), changes)


def main():
    check_unbounded()
    cases = Counter()
    extensions = 0
    for r in range(4, 10):
        for residue in range(1, 2 << r, 2):
            for sign in (-1, 1):
                if step(residue) + (sign << r) <= 0:
                    continue
                U = periodic_map(r, residue, sign)
                primary, toggle, extra = separate(U, residue, r, 100 * r)
                cases[primary, toggle] += 1
                extensions = max(extensions, extra)
    # Exercise cancellation of the initial difference by a later transition.
    # Search for examples with lower effective changes inside the same bound.
    for x in range(1, 32, 2):
        for y in range(1, 16, 2):
            def joint(v):
                return step(v) + 16 * (v % 32 == x) + 8 * (v % 16 == y)
            primary, toggle, extra = separate(joint, x, 5, 500)
            cases[primary, toggle] += 1
            extensions = max(extensions, extra)
    print("separating queries", sum(cases.values()), "longest suffix", extensions)
    print("used supplied residue, toggled:", sorted(cases.items()))


if __name__ == "__main__":
    main()
