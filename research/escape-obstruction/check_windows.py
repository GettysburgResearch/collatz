"""Finite arithmetic and grouping in Windows. No check of asymptotic estimates."""
from collections import Counter
from itertools import product
from math import log2

def main():
    groups = projections = 0
    for length in range(1, 10):
        for total in range(length+1):
            # Eccentric block marginal giving nearly deterministic and mixed nodes.
            weights = {}
            hist = Counter()
            for w in product((0,1), repeat=length):
                if sum(w) != total:
                    continue
                weight = 1 + (11*sum((j+1)**2*b for j,b in enumerate(w)))%29
                weights[w] = weight
                for j in range(length+1):
                    hist[w[:j]] += weight
            for width in range(1,5):
                total_cost = 0
                for w, mass in weights.items():
                    terms = [2**j*3**(total-sum(w[:j+1])) if b else 0
                             for j,b in enumerate(w)]
                    z = sum(terms)
                    u = mass**3*257+7
                    j = 0
                    while j < length:
                        base = w[:j]
                        frac = hist[base+(1,)]/hist[base]
                        step = width if j+width <= length and .2 <= frac <= .8 else 1
                        total_cost += mass*log2(hist[base]/hist[w[:j+step]])
                        # Lower terms, including the borrow, are fixed from the prefix.
                        prior = sum(terms[:j])
                        contribution = sum(terms[j:j+step])>>j
                        assert contribution % 2 == w[j]
                        pred = ((u>>j)+((u%(2**j)-prior)>>j)-contribution)%(2**step)
                        assert pred == ((u-z)>>j)%(2**step)
                        groups += 1
                        j += step
                entropy = sum(x*log2(hist[()]/x) for x in weights.values())/hist[()]
                assert abs(total_cost/hist[()]-entropy)<1e-10

    for length in range(1, 8):
        for w in product((0,1),repeat=length):
            q = sum(w)
            z = sum(2**j*3**(q-sum(w[:j+1])) for j,b in enumerate(w) if b)
            d = max(length,z.bit_length())+1
            for m in range(length+1,length+5):
                modulus = 3**(q+2)
                v = pow(2,-m,modulus)*3
                y0 = (z*z+17+v*z)%modulus
                for u in [0,1,z,2**d-1]:
                    y1 = (z*z+17+v*u)%modulus
                    b = (u-z)%(2**d)
                    lift = int(u<z)
                    translation = v*(b-lift*2**d)%modulus
                    wrap = int(y0+translation>=modulus)
                    t = m//2
                    check = y0%(2**t)+translation-wrap*modulus
                    assert check%(2**t) == y1%(2**t)
                    projections += 1
    print(f"OK: {groups} groups, {projections} translated observations")

if __name__ == "__main__":
    main()
