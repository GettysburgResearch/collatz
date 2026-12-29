"""Finite-depth controls for Peak and Envelope. Python 3.10+, stdlib."""
from fractions import Fraction as F


def g(x):
    a = 3*x+1
    return (a & -a).bit_length()-1


def step(x):
    return (3*x+1) >> g(x)


def trace(x, n):
    xs, ts = [x], [0]
    for _ in range(n):
        ts.append(ts[-1]+g(x))
        x = step(x)
        xs.append(x)
    return xs, ts


def m(x):
    return {1: 2, 4: 2, 7: 4, 2: 1, 5: 3, 8: 1}[x % 9]


def pred(x):
    return ((x << m(x))-1)//3


def options(v, j, y, t):
    # y wins at j-1 with t halvings to v. Try predecessors and prefixes.
    yield pred(y), t+m(y)
    for r in range(1, min(t-j, y.bit_length()-1)+1):
        q, rem = divmod(y >> r, 3)
        if rem or q % 6 not in (1, 5):
            continue
        xs, ts = trace(q, j)
        if xs[-1] == v and ts[-1] == t-r:
            yield q, t-r


def winners(v, n):
    rows = [(v, 0)]
    for j in range(1, n+1):
        w = list(options(v, j, *rows[-1]))
        assert sorted(w, key=lambda p: F(p[0], 2**p[1]), reverse=True) == w
        rows.append(w[-1])
    return rows


def peaks(v, n, rows):
    xs, bs = trace(rows[n][0], n)
    assert (xs[n], bs[n]) == (v, rows[n][1])
    zs, ts = zip(*reversed(rows[:n+1]))
    ds = [bs[n]-bs[i]-ts[i] for i in range(n+1)]
    rs = [F(x, z)*F(2)**(-d) for x,z,d in zip(xs,zs,ds)]
    assert rs[0] == rs[-1] == 1
    peak = max(rs)
    if peak == 1:
        return
    for i in range(1, n):
        if rs[i] != peak:
            continue
        x, u, z, d = xs[i], xs[i-1], zs[i], ds[i]
        assert zs[i-1] == pred(z) > u and x > z
        assert d < m(z)-g(u) <= 3
        if peak < 2:
            assert d in (0, 1, 2)
        X, B = trace(z, n-i)
        for j in range(1, n-i+1):
            assert (X[j]<<B[j])*x >= (xs[i+j]<<(bs[i+j]-bs[i]))*z
        yield d, (v,n,i,u,x,z,pred(z),str(peak)), xs, zs, ds


def main():
    first = {}
    cnt = 0
    for v in range(1, 2000, 2):
        if v % 3 == 0:
            continue
        rows = winners(v, 20)
        for n in range(2, 21):
            if step(rows[n][0]) == rows[n-1][0]:
                continue
            for d, case, xs, zs, ds in peaks(v, n, rows):
                cnt += 1
                if d not in first:
                    first[d] = case
                    print('delta', d, case, '\n reference', xs, '\n winners', zs, '\n clocks', ds)
    print('peak instances among launches switching on the first step', cnt)




def lift(v, n, length):
    # Keep the incoming residue and prescribe length outgoing gaps of one.
    modulus = 3**(n+1)
    return v + 2*modulus*((-(v+1)//2 * pow(modulus, -1, 2**length)) % 2**length)


def extensions():
    a = F(3, 2)
    for v, n, i, delta in [(6401, 11, 7, 0), (695, 5, 3, 1), (119, 4, 3, 2)]:
        row = winners(v, n)
        cases = list(peaks(v, n, row))
        assert len(cases) == 1 and cases[0][0] == delta and cases[0][1][2] == i
        xs, bs = trace(row[-1][0], n)
        losses = []
        for j, (w, t) in enumerate(row):
            opt = F(3**j*w, 2**t)
            c = v+1-opt
            assert a**3*c > a**(j+3)/64+F(35,32)
            losses.append(3**j*F(xs[n-j], 2**(bs[n]-bs[n-j])) - opt)
        assert losses[n-i] == max(losses)
        for d in (1, 2, 3, 12, 120):
            y = lift(v, n, d)
            path, ticks = trace(y, d)
            assert ticks[-1] == d
            lifted = winners(y, n)
            target = winners(path[-1], n+d)
            assert target[d:] == [(w, b+d) for w,b in lifted]
            assert [p[:1]+(p[1][2],) for p in peaks(path[-1], n+d, target)] == [(delta, i)]
        print('extension', (v,n,i,delta), 'initial peak', cases[0][1][-1],
              'least bound margin', min(a**3*(v+1-F(w*3**j,2**t))-a**(j+3)/64-F(35,32)
                                        for j,(w,t) in enumerate(row)))



if __name__ == '__main__':
    main()
    extensions()
