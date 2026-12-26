"""Finite tests of the leading-digit bounds. Run beside check_two_affine.py."""
from check_two_affine import check, default, encode


def controller(x, r, active):
    if x % 2 or (x.bit_length(), x >> max(0, x.bit_length()-r)) in active:
        return 2*x+2
    return x//2


def first_inactive(r, j, h):
    # At the first inactive level j all even arrivals of the given prefix
    # must coalesce at the next boundary, regardless of the lower digits.
    left = h << (j-r)
    end = (h+1) << (j-r)
    active = {(j-1, h)}
    seen = 0
    for x in range(left, end, 2):
        y = x
        while y < end:
            z = controller(y, r, active)
            old, y = y, controller(z, r, active)
            check(y == old+2, "two-step increment")
        check(y == end, "coalescence at next boundary")
        seen += 1
    return seen


def high_clock(m, value):
    w = format(value, f"0{m}b") if m else ""
    A = encode(w)
    code = bin(A-1)[2:]
    t = 32
    X = (A << t)-2
    check(bin(X)[2:].startswith(code + "1"*12), "high marker")
    x = X//2
    for _ in range(t + 4 * A.bit_length() + 50):
        if x == 1:
            return code
        if x % 2 == 0:
            check("1111" not in bin(x)[2:], "unintended activation")
        x = default(x)
    raise AssertionError("no arrival")


if __name__ == "__main__":
    total = sum(first_inactive(r,j,h)
                for r in range(1,7)
                for j in range(r+2,11)
                for h in range(1 << (r-1),1<<r))
    codes = [high_clock(m,n) for m in range(12) for n in range(1<<m)]
    active_words = [x+"1"*(33-len(x)) for x in codes]
    check(len(set(active_words)) == len(codes), "collision of active prefixes")
    print(f"{total} boundary arrivals and {len(codes)} marker and release tests passed")
