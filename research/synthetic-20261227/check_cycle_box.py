"""Exact controls for CycleBox.md. Includes every cyclic origin of small words."""
from itertools import accumulate, product
from math import gcd
from check_cycle_layers import check, divisors, phi, reduce_poly
from check_cycle_chronology import mul


def active_orders(v):
    return [d for d in divisors(len(v)) if any(reduce_poly(v, phi(d))[1])]


def inspect(w):
    p, A = len(w), sum(w)
    g = gcd(p, A)
    q, e = p//g, A//g
    S = list(accumulate(w, initial=0))[:-1]
    k = [s-i*e//q for i, s in enumerate(S)]
    y = [1 << (j-min(k)) for j in k]
    b = [0]*q
    for i, val in enumerate(y):
        b[i*e % q] += val
    z = [b[(j+e)%q]-b[j] for j in range(q)]
    length = 2*q-e
    check(length > 0 and min(z[:length]) >= 0, ("phase sign", w))
    orders = active_orders(z)
    spec = active_orders(y)
    R = sum(len(phi(d))-1 for d in spec)
    r = sum(len(phi(d))-1 for d in spec if not q%d)
    check(orders == [d for d in spec if d != 1 and not q%d], ("projection", w))
    check(max(k)-min(k) < R, ("chronological range", w))
    if any(z):
        coeff = [1]
        for d in orders:
            coeff = mul(coeff, [1]*d)
        check(min(coeff) > 0 and len(coeff) > length, ("support", w))
        check(all(sum(c*z[(i+j)%q] for i, c in enumerate(coeff)) == 0
                  for j in range(q)), ("annihilator", w))
        check((r-1)*q >= length*(len(phi(q))-1), ("totient", w))
        return 0, int(len(coeff)-1 == length)
    s = b[0].bit_count()
    check(max(k)-min(k)+1 <= s*(g-s+1), ('carry range', w))
    D = (1 << A)-3**p
    D1 = (1 << e)-3**q
    N = sum((1 << s)*3**(p-1-i) for i, s in enumerate(S))
    check(R >= max(k)-min(k)+1 and r == 1, ("constant", w))
    check((N % D1 == 0) == (b[0] % D1 == 0), ("averaged divisibility", w))
    check(N % D != 0 or D1 <= g*(1 << (R-1)), ("integer case", w))
    return 1, 0


def main():
    trials = [inspect(w) for p in range(2, 10)
              for w in product((1, 2, 3), repeat=p)
              if (1 << sum(w)) > 3**p and sum(w) < 2*p]
    const, sharp = map(sum, zip(*trials))
    check(const and sharp, "include sharp cases")
    print(f"{len(trials)} words, {const} constant projections, {sharp} sharp supports")


if __name__ == "__main__":
    main()
