"""Elementary controls for TEMPLATES.md, with a bounded coverage cross-check."""
from itertools import product


def numerator(w):
    z = 0
    for i, t in enumerate(w):
        assert t in "01"
        if t == "1":
            z = 3*z + (1 << i)
    return z


def families(r):
    t = "1"*r
    yield ("01"+"0"*r+"100", "1"+"0"*(r+3)+"1", "0"*(r+2)+"101")
    yield ("011"+t+"00", "100"+t+"01", "001"+t+"01")
    yield ("1101"+t+"00", "0111"+t+"00", "1010"+t+"01")
    yield ("111"+t+"0100", "011"+t+"0101", "100"+t+"0111")


SMALL = [
    ("111010111001", "011"*4, "100011111011"),
    ("111111000011", "010111"*2, "100011011111"),
    ("110101001111", "001111"*2, "100100111111"),
]
NINE = "001111101"*2
CHANGES = [
    "001111100011111101", "001111100111111100",
    "100101110011111101", "110100111001111101",
    "100101111001111101", "110100110011111101",
]


def check(center, changes, digits):
    assert all(len(x) == len(center) and x.count("1") == center.count("1")
               for x in changes)
    z = numerator(center)
    assert set(digits) == {0, *digits} and min(digits) == 0
    assert {numerator(x)-z for x in [center, *changes]} == {
        u-v for u, v in product(digits, repeat=2)}
    assert len({d % (1 << len(center)) for d in digits}) == len(digits)


def triple(words):
    x, w, y = words
    delta = numerator(w) - numerator(x)
    assert delta > 0
    check(w, [x, y], [0, delta])


def expands(w, count=2):
    return (1 << len(w)) < 3**w.count("1") < count*(1 << len(w))


def main():
    for r in (0, 1):
        for item in families(r):
            triple(item)
    for item in SMALL:
        triple(item)
        assert expands(item[1])
    check(NINE, CHANGES, [0, 559872, 693279])
    assert expands(NINE, 3)
    assert 3**3 < 2**5 and 3**12 > 2**19
    print("Four families, three binary exceptions and one ternary exception pass.")
    total = 0
    for h in range(1, 18):
        pats = [w for r in range(h) for _, w, _ in families(r) if len(w) <= h]
        for bits in product("01", repeat=h):
            u = "".join(bits)
            if 3*u.count("1") > 2*h or not expands(u):
                continue
            total += 1
            tape = u*20
            assert (any(t in tape for t in pats)
                    or any(t in tape for t in ["010111"*2, "001111"*2, NINE])
                    or (h % 3 == 0 and u in [x*(h//3) for x in ("011", "110", "101")])), u
    print(total, "templates through length 17 also pass the coverage cross-check.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O")
    main()
