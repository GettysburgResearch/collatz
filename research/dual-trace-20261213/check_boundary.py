"""Independent finite checks for the cutoff determinant. No third-party modules."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import log, fsum


def require(test):
    if not test:
        raise ArithmeticError("finite check failed")


def step(x):
    return (3*x+1 if x%2 else x)//2


def candidates(L, restrict):
    # Enumerate by prepending an earlier bit, retaining all suffix constraints.
    # Return length, G, R, smallest suffix gain, modulus and residue.
    def walk(t, g, r, cap, d):
        if t == L:
            return
        for bit in (0, 1):
            e = d*3**bit
            a, b = g*3**bit/2, r+bit*g/2
            c = min(cap, a)
            if restrict and c <= 1:
                continue
            h = int(b * 2**(t+1)) * pow(2, -t-1, e) % e
            yield t+1, a, b, c, e, h
            yield from walk(t+1, a, b, c, e)
    yield from walk(0, F(1), F(0), F(3, 2), 1)


def local(L):
    # Traverse only occupied ternary cylinders. Each node holds winners on
    # intervals of normalized exit height. We integrate on the leaves.
    root = [[], {}]
    for t, a, b, cap, d, h in candidates(L, True):
        node = root
        while d > 1:
            node = node[1].setdefault(h % 3, [[], {}])
            d, h = d//3, h//3
        node[0].append((a, b, t, cap))
    result = defaultdict(lambda: defaultdict(F))

    def visit(node, choices, d):
        changes, children = node
        # For each interval ending at right, (g,r,t) gives the old winner.
        if changes:
            right_ends = sorted(set(choices) | {v[3] for v in changes})
            pending = sorted(changes, key=lambda v: v[3])
            best = (F(0), F(0), 0)
            new = {}
            for right in reversed(right_ends):
                if right in choices:
                    old = choices[right]
                while pending and pending[-1][3] >= right:
                    best = max(best, pending.pop()[:3])
                new[right] = max(best, old)
            choices = new
        if len(children) < 3:
            portion = F(3-len(children), 3*d)
            left = F(1)
            for right, (a, b, t) in sorted(choices.items()):
                if t:
                    result[t][right/left] += portion*b
                left = right
        for child in children.values():
            visit(child, choices, 3*d)
    visit(root, {F(3, 2):(F(0), F(0), 0)}, 1)
    return {t:dict(terms) for t,terms in sorted(result.items())}


def direct_local(L):
    # Slow expansion of (3), without any tree traversal.
    words = []
    cuts = {F(1), F(3, 2)}
    for t in range(1, L+1):
        for w in product([0, 1], repeat=t):
            slope = F(3**sum(w), 2**t)
            b = F(0)
            for bit in w:
                b = (b*3**bit + bit)/2
            cap = min([F(3, 2)] + [F(3**sum(w[i:]), 2**(t-i)) for i in range(t)])
            if cap > 1:
                cuts.add(cap)
                words.append((slope, b, t, cap, 3**sum(w)))
    result = defaultdict(lambda: defaultdict(F))
    for y in range(3**L):
        for left, right in zip(sorted(cuts), sorted(cuts)[1:]):
            w = max((a, b, t) for a,b,t,c,d in words if c >= right and
                    ((y-b)*2**t)%d == 0) if y%3 == 2 else None
            if w is not None:
                result[w[2]][right/left] += w[1]/3**L
    return result


def values(coeffs):
    return {t:fsum(float(v)*log(float(u)) for u,v in row.items()) for t,row in coeffs.items()}


def graph(n):
    # Resolve every component once. Root keys are actual y>n or -minimum cycle state.
    roots = {}
    cuts = {}
    loops = {}
    for m in range(1, n+1):
        if m in roots:
            continue
        pos = {}
        x = m
        while x<=n and x not in roots and x not in pos:
            pos[x] = len(pos)
            x = step(x)
        if x>n:
            if x not in cuts:
                cuts[x] = list(pos)
            key = x
        elif x in pos:
            cycle = list(pos)[pos[x]:]
            key = -min(cycle)
            loops[key] = cycle
        else:
            key = roots[x]
        roots.update(dict.fromkeys(pos, key))
    return cuts, loops


def loss(path):
    return fsum(log(1+1/(3*x)) for x in path if x%2)


def verify_paths(n, cuts, loops):
    # Check independent brute enumeration of smallest launches.
    exits = {}
    cyclic = set()
    for m in range(1, n+1):
        x, seen = m, {}
        while x<=n and x not in seen:
            seen[x] = len(seen)
            x = step(x)
        if x>n:
            exits.setdefault(x, list(seen))
        else:
            cyclic.update(list(seen)[seen[x]:])
    require(cuts == exits)
    require(cyclic == set(sum(loops.values(), [])))
    states = sum(cuts.values(), []) + sum(loops.values(), [])
    require(len(states) == len(set(map(step, states))))
    for path in list(cuts.values())+list(loops.values()):
        q = F(1)
        for x in path:
            q *= F(3*x, 3*x+1) if x%2 else F(1)
        require(q == F(path[0]*3**sum(x%2 for x in path), 2**len(path)*step(path[-1])))


def det(a):
    # Exact rational elimination.
    ans = F(1)
    for j in range(len(a)):
        i = next((i for i in range(j,len(a)) if a[i][j]), None)
        if i is None:
            return F(0)
        if i != j:
            a[i], a[j] = a[j], a[i]
            ans = -ans
        ans *= a[j][j]
        for i in range(j+1, len(a)):
            if a[i][j]:
                m = a[i][j]/a[j][j]
                for k in range(j,len(a)):
                    a[i][k] -= m*a[j][k]
    return ans


def check_det(n, cuts, loops):
    paths = list(cuts.values())+list(loops.values())
    go = {path[-1]:path[0] for path in cuts.values()}
    z = F(2,5)
    def W(x):
        return F(3*x,3*x+1) if x%2 else F(1)
    def matrix(s):
        a = [[F(int(i==j)) for j in range(n)] for i in range(n)]
        for x in range(1,n+1):
            a[x-1][go.get(x,step(x))-1] -= z*W(x)**s
        return a
    b, scale = F(1), F(1)
    for path in paths:
        q = F(1)
        for x in path:
            q *= W(x)
        b *= (q-z**len(path))/(1-q*z**len(path))
        scale *= q
    require(b == scale*det(matrix(-1))/det(matrix(1)))


def check():
    for L in range(1, 8):
        row = local(L)
        v = values(row)
        u = values(direct_local(L))
        require(v.keys()==u.keys() and all(abs(v[t]-u[t])<1e-13 for t in u))
        if L>=2:
            require(abs(v[1]-log(1.5)/9)<1e-14)
    for n in range(2, 301):
        g = graph(n)
        verify_paths(n, *g)
        if n<=32:
            check_det(n, *g)
    print("Passed: direct local integral L=1..7, paths N=2..300, rational determinants N=2..32")
    for L in (4,8,12,16,20):
        row = values(local(L))
        print("local", L, "%.12f" % fsum(row.values()))
    for n in (256,1024,4096,16384,65536,262144):
        cuts, loops = graph(n)
        print("cutoff",n,"exits",len(cuts),"exit loss %.12f" %
              fsum(map(loss,cuts.values())), "cycles",len(loops))


if __name__ == '__main__':
    check()
