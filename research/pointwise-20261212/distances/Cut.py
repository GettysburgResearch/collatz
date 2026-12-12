"""Certify all rotation cells used by Bound.cpp and the three profiles."""

# Work in Z + Z log_2(3), with a common fixed-point denominator.
# Use exact integral comparisons to certify the order of all 2048
# angles jointly. Fixed point values only propose the ordering.
P = 1 << 50
Q = 1784509131911002
angle = lambda j: (Q*j) % P


def below(k, j):
    """Return k < j log_2(3) for nonzero integer j."""
    if j > 0:
        return k < 0 or (1 << k) < 3**j
    assert j < 0
    return k < 0 and 3**(-j) < (1 << -k)


def pos(i, j):
    """Strict positivity of i+j log_2(3)."""
    return i > 0 if not j else below(-i, j)


def total(x):
    i, j = x
    return i*P+j*Q


def subtract(x, y):
    return x[0]-y[0], x[1]-y[1]


def point(j):
    v = -(j*Q//P), j
    if j:
        assert pos(*v) and pos(*subtract((1,0),v))
    return v


def cells(indices):
    pts = sorted(map(point, indices), key=total) + [(1,0)]
    assert pts[0] == (0,0)
    for a,b in zip(pts,pts[1:]):
        assert pos(*subtract(b,a))
    return list(zip(pts,pts[1:]))


def check_cut():
    for j in range(1,385):
        m = (485*j+305)//306
        assert 2**(m-1) < 3**j < 2**m
    cut = cells(range(-384,1))[0][1]
    assert cut == (485,-306)
    assert pos(*subtract(cells(range(385))[0][1],cut))
    for a,b in cells(range(2048)):
        assert pos(*subtract(cut,subtract(b,a)))
    print('Cut ends at',cut,'and every 2048 positions include a visit.')


def profile(d,values):
    h = len(values)-1
    branch = lambda x: 1 + (x%P >= angle(-1))
    pts = [total(a) for a,b in cells(range(h+1))]
    assert pos(*subtract(cells(range(h+1))[1][0],(485,-306)))
    assert values[0] == d
    cells(range(-3,h+3))
    def f(x):
        return values[sum(t<=x%P for t in pts)-1]
    def w(x):
        return (f(x)<<branch(x))-3*f(x+Q)
    counts = [[0,0] for _ in range(2)]
    # Check the step functions at their left endpoints (right-continuous).
    # This set includes all discontinuities of f(x+j*alpha) for j=-1,0,1,
    # the shifted branch cuts, and the rotation of zero.
    for a,b in cells(range(-2,h+2)):
        x = total(a)
        assert abs(w(x)) <= 1
        if branch(x)==1:
            assert w(x)*w(x-Q)>=0
            if w(x) or w(x-Q):
                continue
            group = 1
        elif branch(x+Q)==2 and not w(x):
            group = 0
        else:
            continue
        i,j = subtract(b,a)
        counts[group][0] += i
        counts[group][1] += j
    print(d,'singletons, triangles', counts)
    return counts


if __name__=='__main__':
    if not __debug__:
        raise ValueError("Assertions are required")
    check_cut()
    assert profile(5,[5,4,3]) == [[-3,2],[0,0]]
    assert profile(9,[9,8,7,6,5]) == [[0,0],[0,0]]
    assert profile(117,[117,113,111,108,105,104,100,99,96,93,92,89,88,85,
                        83,81,79,78,75,74,72,70,69,67,66,64,62,61,59]
                   ) == [[-19,12],[-38,24]]
