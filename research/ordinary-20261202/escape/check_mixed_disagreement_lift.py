"""Check the ordinary clocks and strides behind the mixed-class transfer."""


def step(n):
    return (3 * n + 1) // 2 if n % 2 else n // 2


def advance(n, clocks):
    for _ in range(clocks):
        n = step(n)
    return n


def require(ok, label):
    if not ok:
        raise ArithmeticError(label)


def main():
    checked = 0
    for d in range(5):
        for k in range(1, 6):
            modulus = 2**k * 3**d
            md = 3 ** (d + 1)
            for q0 in range(1, modulus, 2):
                x0 = (3 * q0 + 1) // 2
                e = 1
                while pow(2, e, md) * x0 % md != md - 1:
                    e += 1
                t = d + 1 + e
                w0 = None
                for j in range(3):
                    q = q0 + j * modulus
                    x = (3 * q + 1) // 2
                    a = (2**e * x + 1) // md
                    w = 2 ** (d + 1) * a - 1
                    g = 3 * md * (w + 1) - 3 * 2 ** (d + 1) - 2**t
                    if w0 is None:
                        w0 = w
                    require(w == w0 + j * 2 ** (t + k - 1), "full binary stride")
                    require(advance(w, t) == x and advance(g, t) == 3 * x - 1, "two ordinary lifts")
                    require(advance(w, t + k - 1) == advance(q, k), "first original function")
                    require(advance(g, t + k - 1) == advance(3 * q, k), "second original function")
                    checked += 1
    print("verified mixed ranks, including all ternary residues", checked)


if __name__ == "__main__":
    main()
