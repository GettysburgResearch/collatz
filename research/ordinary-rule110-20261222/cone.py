"""A depth-two Rule 110 cone with three independently computed parents."""
from itertools import product
from cells import run, rule, score, atom, pair, seed

# Difference pairs at the input and output of each transfer.
LABELS = [(-3,-9), (-7,9), (-16,3), (-28,9), (-137,67),
          (-320,160), (-512,256)]
TRANSFER = [(14,9,10910,13112), (14,9,6262,7532), (12,8,143,233),
            (12,9,2715,13054), (13,9,6198,14899), (12,8,1567,2512)]
COLLAPSE = (17,9,7243,1093)
FINISH = (20,8,660313,4133)


def program(s, t, r):
    return pair(s,t) + [COLLAPSE] + TRANSFER + [atom(r), FINISH]


def verify():
    assert __debug__
    for u,v in product(range(2), repeat=2):
        assert run(7243-27*u-v, 17) == (1093-3*v-6*u*v, 9)
        for w in range(2):
            m = v*(1+u)
            assert run(660313+27*(0,-2,1)[m]-w,20) == (4133-rule(u,v,w),8)
    for i,(k,q,x,y) in enumerate(TRANSFER):
        for p,r in zip((0,)+LABELS[i],(0,)+LABELS[i+1]):
            assert run(x+p,k)==(y+r,q)
    rows = program(0,0,0)
    steps = sum(row[0] for row in rows)
    count = sum(row[1] for row in rows)
    h = 32
    target = 1785212857
    mod = 1 << (steps+h)
    base = seed(rows,target,h)
    coeffs = [(seed(program(*(int(i==j) for i in range(3))),target,h)-base)%mod
              for j in range(3)]
    for bits in product(range(2),repeat=9):
        ss = [score(*bits[j:j+3]) for j in (0,3,6)]
        u,v,w = (rule(*bits[j:j+3]) for j in (0,3,6))
        n = seed(program(*ss),target,h)
        assert (n-base-sum(d*s for d,s in zip(coeffs,ss)))%mod == 0
        b,q = run(n,42)
        assert (b+27*u+v-7243)%2**17 == 0 and q==25
        b,q = run(n,steps-20)
        assert (b-660313-27*(0,-2,1)[v*(1+u)]+w)%2**20==0 and q==count-8
        b,q = run(n,steps)
        assert (b%2**h,q) == (target-rule(u,v,w),count)
    print(f"{steps} steps, {count} odd, 512 independent assignments, 32 guard bits")
    print("one-bit coefficients", [z%(2**(steps+1)) for z in
                                    (seed(rows,0,1), *coeffs)])
    for bits in product(range(2),repeat=5):
        neighbors = [bits[j:j+3] for j in range(3)]
        n = seed(program(*(score(*t) for t in neighbors)),0,1)
        assert run(n,steps)[0]%2 == rule(*(rule(*t) for t in neighbors))
    print("32 overlapping cones passed")


if __name__ == "__main__":
    verify()
