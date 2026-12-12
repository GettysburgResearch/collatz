"""Small exact checks for MEETINGS.md, including the sheared Taylor estimate."""
from math import gcd


def need(b):
    if not b:
        raise ArithmeticError("failed finite check")


def v2(n):
    if n == 0:
        raise ArithmeticError("valuation at zero")
    return (n & -n).bit_length() - 1


def paths(y, n):
    q, c, z = 0, 0, y
    yield z, q, c
    for t in range(n):
        i = z & 1
        z = (3**i * z + i) // 2
        c = 3**i * c + (i << t)
        q += i
        need((z << (t+1)) == 3**q * y + c)
        yield z, q, c


def affine(n):
    records = {}
    count = 0
    for a, b, d in [(3, 1, 2), (1, 5, -4), (-1, 1, 9), (9, 1, -9),
                    (1, 1, 2), (1, 3, 1)]:
        # x=b*k so a*x-b*y = b*d
        for k in range(2**n):
            x, y = b*k, a*k-d
            pp = list(paths(x, n))
            qq = list(paths(y, n))
            for t in range(n+1):
                z, f, cf = pp[t]
                w, g, cg = qq[t]
                u, v = a*3**max(g-f, 0), b*3**max(f-g, 0)
                e = u*z-v*w
                need((e << t) == 3**max(f, g)*b*d + u*cf-v*cg)
                if t:
                    need(2*e == 3**(i+j-min(f, g)+old_m)*old + u*i-v*j)
                i, j, old, old_m = z & 1, w & 1, e, min(f, g)
                if z != w:
                    # All common prefixes of the remaining paths
                    for l in range(1, min(v2(z-w), n-t)+1):
                        z1, f1, cf1 = pp[t+l]
                        w1, g1, cg1 = qq[t+l]
                        p = 3**(f1-f)
                        c = (cf1-p*cf) >> t
                        need(f1-f == g1-g and (c << t) == cg1-p*cg)
                        out = u*z1-v*w1
                        need(out << l == p*e+(u-v)*c)
                        if u == v:
                            need(e and e % 2**l == 0)
                        else:
                            old_e, old_c = records.setdefault(
                                (u, v, l, p, out), (e, c))
                            h = gcd(u-v, p)
                            need((old_c-c) % (p//h) == 0)
                            need((old_e-e) % ((u-v)//h) == 0)
                            need((old_c-c)*(u-v) == (e-old_e)*p)
                        count += 1
    return count


def state(x, s):
    need(x % 2 == 1)
    z, q, _ = list(paths(x, s))[-1]
    w, p, _ = list(paths((3*x*x+1)//2, s))[-1]
    return z, w, 3**q, 3**(p+1)*x


def taylor(m):
    count = 0
    for s in range(4):
        for x in range(1, 32, 2):
            z, w, f, g = state(x, s)
            for y in range(x+2, 32, 2):
                _, _, a, b = state(y, s)
                if f*b == g*a:
                    continue
                k = v2(f*b-g*a)
                r = g * pow(f, -1, 2**(k+1)) % 2**(k+1)
                F = (g-r*f) >> k
                G = (b-r*a) >> k
                need((F << k) == g-r*f and (G << k) == b-r*a)
                need((f*G-a*F) % 2 == 1)
                t = s+k+m+2
                for i in range(2**m):
                    Z, W, _, _ = state(x+(i << t), s)
                    need((Z-z-(i*f << (t-s))) % 2**(t-s+m) == 0)
                    need((W-w-r*(Z-z)-(i*F << (t-s+k))) % 2**(t-s+k+m) == 0)
                    count += 1
    return count


if __name__ == "__main__":
    print("common intervals", affine(11))
    print("sheared increments", taylor(5))
