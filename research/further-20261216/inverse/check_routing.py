#!/usr/bin/env python3
"""Exact finite checks of Routing and Fixed, on deliberately small examples.

The parameter choices here are experiments. They are not asserted to meet
any sufficiently-large threshold of the proofs. Python standard library only.
"""

from fractions import Fraction
from math import gcd, isqrt


def require(ok, message):
    if not ok:
        raise ArithmeticError(message)


def constants():
    # cos(pi/2), followed by four half-angle upper bounds through cos(pi/32).
    # Set the scale high enough that the rounding error is harmless.
    scale = 10**8
    cos_bound = 0
    cost = 3*scale  # angles pi and pi/2
    for _ in range(4):
        cos_bound = isqrt((scale + cos_bound)*scale//2) + 1
        cost += scale - cos_bound
    require(100*cost > 339*scale, "six-term E bound")
    require(3**200 < 2**317, "binary logarithm bound")
    y = Fraction(3, 13)
    atanh = sum(y**i / i for i in range(1, 10, 2))
    require(2*atanh > Fraction(47, 100), "natural logarithm bound")
    require(Fraction(47, 100) > Fraction(317, 200) / Fraction(339, 100),
            "K = 8/5")
    print("Rational checks for E, log_2(3), log(8/5) passed.")


def centred(value, m):
    require(m % 2 == 1, "centred modulus must be odd")
    return (value + m//2) % m - m//2


def check_carries(n, d, width, base):
    """Check all prefixes, orders and carry encodings using integer arithmetic."""
    mod = [3**j*d for j in range(n+1)]
    starts = [None] + [pow(2, base + width*(j-1), mod[j])
                       for j in range(1, n+1)]
    windows = []
    j = 1
    mult = 1 << width
    while j < n:
        r = 1
        while mult**r <= mod[j] * 3**r:
            r += 1
        if j + r > n:
            break
        windows.append((j, j+r, {}))
        j += r+1
    total_orders = 0
    total_codes = 0
    for h in range(mod[n]):
        nums = [None] + [centred(h*starts[j], mod[j]) for j in range(1,n+1)]
        carries = [None]
        for i in range(1, n):
            a, remainder = divmod(mult*nums[i]-nums[i+1], mod[i])
            require(not remainder, "nonintegral carry")
            carries.append(a)
        for i in range(2,n-1):
            a = carries[i]
            if not a or carries[i+1]:
                continue
            # Dyadic approximants have respective reduced denominators
            # 2^v and 2^(v+width), and lie within the geometric error bounds.
            require(0 < abs(a) < mult, "dyadic order range")
            denominator = mult // gcd(a, mult)
            prev = carries[i-1]*mult + 3*a
            require(mult**2 // gcd(prev, mult**2) == denominator * mult,
                    "second dyadic order")
            require(2*mult*abs(nums[i]*mult - a*mod[i]) <= 9*mod[i],
                    "first approximation")
            require(2*mult*abs(nums[i-1]*mult**2 - prev*mod[i-1]) <= 27*mod[i-1],
                    "second approximation")
            total_orders += 1
        for lo, hi, table in windows:
            code = tuple(carries[lo:hi])
            require(table.setdefault(code, h % mod[hi]) == h % mod[hi],
                    "same carry code, different terminal prefix")
            total_codes += 1
    return total_orders, total_codes


def exponent_box(n, d, width, base):
    """Exact multiplicities and one representative for each reached residue."""
    rows = {0: (1, ())}
    m = d
    for j in range(n):
        m *= 3
        factors = [(pow(2, r, m), r)
                   for r in range(base+j*width, base+(j+1)*width)]
        nxt = {}
        for a, (num, path) in rows.items():
            for term, r in factors:
                key = (3*a+term) % m
                old = nxt.get(key)
                nxt[key] = (num, path+(r,)) if old is None else (num+old[0], old[1])
        require(sum(entry[0] for entry in nxt.values()) == width**(j+1),
                "incorrect mass in dynamic count")
        require(all(a % 3 != 0 for a in nxt), "nonunit address")
        rows = nxt
    return rows


def binary_tail(q, b, u):
    """Return b descending exponents below 2*b that encode the source bits."""
    tail = [0]
    number = 3**(q-1)
    target = -(3**q)*u
    for bit in range(1, b):
        if (target-number) % (1 << (bit+1)):
            number += (1 << bit)*3**(q-len(tail)-1)
            tail.append(bit)
    tail.extend(range(b, 2*b-len(tail)))
    tail.reverse()
    value = sum((1 << r)*3**(q-b+i) for i,r in enumerate(tail))
    require((value-target) % (1 << b) == 0, "binary tail mismatch")
    return tail, value


def check_forward(x, y, gaps, clock):
    total = 0
    for a in reversed(gaps):
        u = 3*x+1
        v = (u & -u).bit_length()-1
        require(a == v, "incorrect odd exponent")
        total += v
        x = u >> v
    require(total == clock and x == y, "wrong target or clock")


def test_prescriptions(D, n, width):
    b0 = (D & -D).bit_length()-1
    d0 = D >> b0
    b = max(1, b0)
    q = n+b
    H0 = 2*b+n*width
    d = 3**b*d0
    M = 3**n*d
    rows = exponent_box(n, d, width, 2*b)
    require(len(rows) == 2*M//3, "not every unit is covered in the chosen experiment")
    minimum, maximum = min(v[0] for v in rows.values()), max(v[0] for v in rows.values())
    count = 0
    for u in range(1, (1 << b)*d0, 2):
        tail, value = binary_tail(q, b, u)
        for y in (1, 5, 17, 101):
            for clock in (H0, H0+1, H0+11):
                desired = ((y << clock) - 3**q*u - value) % M
                sequence = [clock] + list(reversed(rows[desired][1])) + tail
                gaps = [a-bb for a,bb in zip(sequence, sequence[1:])]
                require(len(gaps)==q and min(gaps)>0, "malformed gaps")
                v = y
                for a in gaps:
                    require(v % 3, "inverse divided a nonunit")
                    v, remainder = divmod((v << a)-1, 3)
                    require(not remainder and v > 0 and v % 2, "illegal inverse")
                require((v-u)%D == 0, "incorrect source residue")
                check_forward(v,y,gaps,clock)
                count += 1
    print(f"D={D:4d}  q={q:2d}  H0={H0:4d}  "
          f"residues={len(rows):7d}  min={minimum:10d}  max={maximum:10d}  "
          f"forward checks={count:5d}")


def main():
    constants()
    total_orders = total_codes = 0
    for d in (1, 5, 9, 35):
        for n, width in ((7,2), (6,6), (5,18)):
            orders, codes = check_carries(n, d, width, 2)
            total_orders += orders
            total_codes += codes
    print(f"Verified {total_orders} carry pairs and {total_codes} window codes.")
    for D in (1, 3, 5, 8, 15, 18, 35, 48, 81, 120):
        test_prescriptions(D, 4, 54)


if __name__ == "__main__":
    main()
