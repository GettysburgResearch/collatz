"""Exact finite periods for the constants and restart formulas in LOCAL_LAW.md."""
from math import sqrt, pi, log2


def run(x,m):
    q = 0
    for _ in range(m):
        q += x % 2
        x = (3*x+1)//2 if x%2 else x//2
    return q,x


def check_restart():
    total = 0
    for k in range(4):
        for b in (-4, 0, 1, 3**k+3):
            for l in range(1,11):
                for u in range(2**l):
                    q,c = run(3**k*u+b,l)
                    z = 2**18+17
                    assert run(3**k*((z << l)+u)+b,l) == (q,3**(k+q)*z+c)
                    total += 1
    print("restart charts",total)


def test(M=17):
    # Build the whole tape period for the chronological odd count at each m.
    print("m    H_1(m)     H_3(m)     J_0(m)     J_1(m)     J_4(m)")
    past = [None]*5
    for m in range(1,M+1):
        n = 1<<m
        q = [run(u,m)[0] for u in range(n)]
        row = []
        for j,d in enumerate((1,3,1,2,16)):
            if j>=2 and d>=n:
                row.append(0)
                continue
            val = 0
            for u in range(n):
                v = (u+d)%n if j<2 else u^d
                val += abs(q[v]-q[u])
            if past[j] is None:
                assert val == n
            else:
                assert val == past[j]
            # Conditional increase at date m is one at an effective tie.
            # Both inputs have the same unread increments from this point.
            eff = 0
            for u in range(n):
                v = u+d if j<2 else u^d
                if q[v%n] == q[u] and (run(u,m)[1]-run(v,m)[1])%2:
                    eff += 1
            past[j] = 2*(val+eff)
            row.append(val/n)
        if m in (1,2,4,8,12,M):
            print(m,*(f"{v:10.7f}" for v in row))
    print("K =",2*sqrt((1-log2(3)/2)/pi))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    check_restart()
    test()
