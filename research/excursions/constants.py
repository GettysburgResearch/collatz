"""Exact rational enclosures for Peak and Late, no floating point decisions."""
from fractions import Fraction as Q
from decimal import Decimal, localcontext


def ensure(x):
    if not x:
        raise ValueError("inequality failed")


def ln(q):
    r = (q - 1) / (q + 1)
    s = 2*sum(r**i / i for i in range(1, 251, 2))
    e = 2*abs(r)**251 / (251*(1-r*r))
    return s-e, s+e


def display(x):
    with localcontext() as c:
        c.prec = 28
        return Decimal(x.numerator) / Decimal(x.denominator)


def walk(depth=1400):
    l2, h2 = ln(Q(2))
    l3, h3 = ln(Q(3))
    g, G = l3/h2, h3/l2
    a, b = Q(".623"), Q(".377")
    ensure(-ln(b)[1]/h2-ln(a/b)[1]/l3 > Q(".949"))
    ensure(Q(".45") < ln(a/b)[0]/h3 <= ln(a/b)[1]/l3 < Q(".5"))
    ensure((1/(3*g/4-1)+1/(1-G/2))*Q(".0702") < Q(".72"))
    ensure(Q(".051")*Q(".89")+Q(".55")*Q(".042") -
           Q("1.55")*Q(".000014")-Q(".0702") < -Q(".0016"))

    # Beyond §2–3. Binary norm and strict endpoint comparisons.
    vmax, target = Q(".09046"), Q(".09047")
    ensure((1/(3*g/4-1)+1/(1-G/2))*vmax < Q(".92"))
    for p, a, b, slope, lower, upper, binary in [
        (Q(".635"), Q(29,120), Q(".0499"), Q(".504"), 1, Q("1.62"), False),
        (Q(".646"), Q(".421"), Q(".0493"), Q(".126"), Q("1.62"), Q("1.82"), True)]:
        d = ln(p/(1-p))[0]/h3
        ensure(1+ln(1-p)[0]/l2+d > b and d-binary*a > slope)
        ensure((2/(1-2*a)-1)*(1-2*p)**2 < 1)
        r = 1/(1-a)
        ensure(1 < r < upper < 2*r and b*r < target)
        omitted = (upper/r-1)*(target-b*r)/slope
        ensure(b*lower+slope*vmax > target)
        ensure(b*r+slope*vmax-(1+slope)*omitted > target)
    # Integer path weights 3 and 1. Keep paths strictly below zero
    # up to the first upward ladder step, and separately the paths
    # strictly above zero up to the first downward step.
    above = [1]
    below = [1]
    mass = odds = dates = inverse = 0
    for i in range(1, depth+1):
        # 3**q > 2**i iff q >= cut.
        cut = int(i/g)+1
        ensure(3**(cut-1) < 2**i < 3**cut)
        above = [0]*cut + [3*above[j-1]+(above[j] if j<i else 0)
                           for j in range(cut, i+1)]
        total = [below[0]] + [3*below[j-1]+(below[j] if j<i else 0)
                              for j in range(1, cut+1)]
        below = total[:cut]+[0]*(i+1-cut)
        w = total[cut]
        ensure(w % 3**cut == 0)
        mass = 4*mass+w
        odds = 4*odds+w*cut
        dates = 4*dates+w*i
        inverse = 4*inverse+2**i*(w//3**cut)
    den = 4**depth
    ensure(mass+sum(below) == den)
    # E 2^(-S_1/2)=(sqrt(6)+sqrt(2))/4 < .966
    r = Q(".966")
    ensure(4*r*r > 2 and (4*r*r-2)**2 > 3)
    rem = Q(den-mass, den)
    prob = Q(sum(above), den)
    pl, pu = prob-r**(depth+1)/(1-r), prob
    lo, hi = (g*odds-dates)/den, (G*odds-dates)/den+rem
    il, iu = Q(inverse, den), Q(inverse, den)+rem
    cl, cu = pl*(1-iu)/(h2*hi), pu*(1-il)/(l2*lo)
    for key, a, b in [('survival', pl, pu), ('mean ladder', lo, hi),
                      ('inverse moment', il, iu), ('constant', cl, cu)]:
        ensure(0 < a < b < 1 and b-a < Q(1,10**17))
        print(key, display(a), display(b))


if __name__ == "__main__":
    walk()
