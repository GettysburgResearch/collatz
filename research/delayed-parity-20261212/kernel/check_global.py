"""Exact character phases, transfer disintegration, and model normalization."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb


def require(ok):
    if not ok:
        raise AssertionError("global model control failed")


def words(n):
    # Innermost bit first, equivalent to chronological order.
    for w in product((0, 1), repeat=n):
        grade = offset = 0
        for i, e in enumerate(w):
            offset = 3**e*offset + 2**i*e
            grade += e
        yield w, grade, offset


def evolve(p, d, n):
    q = 0
    for _ in range(n):
        bit = p % 2
        q += bit
        if bit and d > 1:
            d //= 3
            p += d
        elif bit:
            p = 3*p+1
        p //= 2
    return q, p, 2*(p % 2)-1


def phases():
    terms = 0
    for j in range(1, 10):
        mod = 2**(j+1)
        for bits, r, offset in words(j):
            if not bits[0]:
                continue
            inv = pow(3**r, -1, mod)
            for y in (0, 1):
                x = (2**j*y-offset)*inv % mod
                q, out, sign = evolve(x, 1, j)
                require(x % 2 == 1 and q == r and out % 2 == y)
                for c in (-13, -5, 1, 7, 11):
                    # Compare E_j(x)e(-cx/P) to the negative offset
                    # character, as exponents modulo P. No floating point.
                    left = ((sign < 0)*2**j-c*x) % mod
                    right = (2**j+c*inv*offset) % mod
                    require(left == right)
                    # Independently split real and ternary phases.
                    residue = c*offset*pow(mod, -1, 3**r) % 3**r
                    crt = (c*offset-residue*mod)//3**r
                    require(crt % mod == c*inv*offset % mod)
                    terms += 1
    return terms


def split():
    # Replace f by an interval density. Before averaging, GLOBAL (3)
    # holds for any input density with its own grade array. Check the
    # full marked fibres and the odd-source variant of TRANSFER (6).
    cases = labels = 0
    lookup = [list(words(j)) for j in range(8)]
    for n in range(1, 8):
        for d in range(1, 5):
            D = 3**d
            for u in (Fraction(0), Fraction(1, 5), Fraction(-7, 3), Fraction(5, 2)):
                shift = 2**n*u
                lo = shift // 1
                for odd in (False, True):
                    direct = Counter()
                    for p in range(lo+1, lo+D+1):
                        if odd and p % 2 == 0:
                            continue
                        q, _, sign = evolve(p, D, n)
                        direct[p, q, sign] += 1
                        labels += 1
                    disintegrated = Counter()
                    for j in range(n):
                        t = n-j
                        for bits, q, offset in lookup[t]:
                            if q > d or (odd and not bits[0]) or (j and q != d):
                                continue
                            base = shift+3**(d-q)*offset
                            for y in range(base//2**t+1, (base+D)//2**t+1):
                                if j and y % 2 == 0:
                                    continue
                                p = 2**t*y-3**(d-q)*offset
                                extra, _, sign = evolve(y, 3**(d-q), j)
                                disintegrated[p, q+extra, sign] += 1
                    require(disintegrated == direct)
                    cases += 1
    return cases, labels


def probabilities():
    checks = 0
    u = [Fraction(comb(2*t, t), 4**t) for t in range(81)]
    for t, mass in enumerate(u):
        row = [Fraction(comb(t, j)**2, 4**t) for j in range(t+1)]
        require(sum(row) == mass)
        require(sum(j*p for j, p in enumerate(row)) == t*mass/2)
        require(sum((2*j-t)**2*p for j, p in enumerate(row)) ==
                Fraction(t*t, 2*t-1)*mass)
        require(sum(u[j]*u[t-j] for j in range(t+1)) == 1)
        require(sum(u[:t+1]) == (2*t+1)*mass)
        checks += 5
    return checks


def weighted_doubling():
    # Finite-step input can be any density. Check the algebraic
    # recurrence with the next density on the even branch and the
    # current density on the odd branch. All values are rational.
    checks = 0
    def current(y):
        return Fraction(1, 2) if 0 < y <= 2 else Fraction(0)
    def period(g, t, odd):
        t %= 1
        return sum(g(x-(1+odd)*t)
                   for x in range(9) if not odd or x % 2)
    for z in (Fraction(-2, 5), Fraction(0), Fraction(1), Fraction(4, 3)):
        lam = (1+z)/2
        def following(y):
            return (current(2*y)+z*current((2*y-1)/3)/3)/lam
        for t in (Fraction(j, 41) for j in range(-82, 83)):
            lh = sum(period(current, (t+i)/3, True) for i in range(3))/3
            rhs = period(current, 2*t, False)-lam*period(following, t, False)+z*lh
            require(rhs == period(current, t, True))
            checks += 1
        # Telescoping a weighted doubling difference in SHARP (4).
        for m in range(2, 15):
            for r in range(1, m):
                values = [Fraction(j**2+1, j+2) for j in range(m+r+1)]
                total = sum(lam**(m-j)*(values[j]-lam*values[j-1])
                            for j in range(m-r, m+r+1))
                require(total == lam**(-r)*values[m+r]-lam**(r+1)*values[m-r-1])
                checks += 1
    return checks


def inversion():
    # WINDOWS (4)-(5), evaluated at rational values x of cos(z).
    checks = 0
    n = 38
    u = [Fraction(comb(2*j, j), 4**j) for j in range(n+1)]
    b = [v-(u[j-1] if j else 0) for j, v in enumerate(u)]
    def product_series(a, b):
        return [sum(a[j]*b[k-j] for j in range(k+1)) for k in range(n+1)]
    for x in (Fraction(-1), Fraction(-3, 5), Fraction(0), Fraction(1, 3), Fraction(1)):
        alpha, beta = (x+1)/2, (x-1)/2
        cosine = [Fraction(1), x]
        for _ in range(2, n+1):
            cosine.append(2*x*cosine[-1]-cosine[-2])
        kernel = [sum(Fraction(comb(t, j)**2, 4**t)*cosine[abs(2*j-t)]
                      for j in range(t+1)) for t in range(n+1)]
        inverse = product_series([alpha**j*v for j, v in enumerate(b)],
                                 [beta**j*v for j, v in enumerate(b)])
        require(product_series(inverse, kernel) == [1]+[0]*n)
        checks += 1
    for l in range(n+1):
        row = [sum(b[j]*u[n-k-j] for j in range(l-k+1)) for k in range(l+1)]
        require(min(row) >= 0 and sum(row) == sum(u[j]*u[n-j] for j in range(l+1)))
        checks += 1
    return checks


def single_octave():
    # SINGLE (3), including both translated progressions. The h of
    # that formula is num/3. The affine intercept after the common
    # adjustment must be integral and independent of X and A.
    pairs = recursions = 0
    intercepts = {}
    for a in range(2, 8):
        for k in range(5):
            b = a+k
            for num in range(-18, 19):
                if (2**k+num) % 2 == 0:
                    continue
                eps = next(e for e in (-1, 0, 1) if (num+2**(b+1)*e) % 3 == 0)
                for x in range(1, 2**(a+1), 2):
                    y = 2**k*x+(num+2**(b+1)*eps)//3
                    q, v, _ = evolve(3*2**k*x+num, 3, k+1)
                    require(q >= 1 and y % 2 == 1)
                    x1 = (3*x+1)//2
                    pair = (q-1, v-3**(q-1)*x1)
                    require(intercepts.setdefault((k, num), pair) == pair)
                    q1, _, sign1 = evolve(y, 1, b)
                    q2, _, sign2 = evolve(v, 1, a-1)
                    require((q1, sign1) == (q+q2, sign2))
                    pairs += 1
        # D2 recursion in SINGLE section 3 on correlations.
        def corr(t, h):
            signs = [evolve(x, 1, t)[2] for x in range(2**(t+1))]
            return sum(s*signs[(i+h) % len(signs)] for i, s in enumerate(signs))
        for h in range(2**a):
            require(corr(a, 2*h) == corr(a-1, h)+corr(a-1, 3*h))
            recursions += 1
    return pairs, recursions


if __name__ == "__main__":
    print(dict(phases=phases(), split=split(), probabilities=probabilities(),
               weighted_doubling=weighted_doubling(), inversion=inversion(),
               single_octave=single_octave()))
