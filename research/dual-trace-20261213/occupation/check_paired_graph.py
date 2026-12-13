"""Finite equal-count affine moves on positive integers. Standard library."""

from itertools import combinations
from pathlib import Path
import sys


def numerators(n, q):
    for bits in combinations(range(n), q):
        u = sum(3**j << (n-1-i) for j, i in enumerate(bits))
        yield u, sum(1 << i for i in bits)


def row(n, q, m):
    table = {}
    for u, w in numerators(n, q):
        if u < table.get(u % m, (u+1,))[0]:
            table[u % m] = (u, w)
    return table


def incoming(x, bound, n, m, table):
    r = (1 << n) * x
    for u, w in table.values():
        entry = table.get((r-u) % m)
        if entry is not None:
            v, z = entry
            if u + v < bound:
                return w, z


def outgoing(x):
    for n in range(1, 9):
        for q in range(n+1):
            table = row(n, q, 2**n)
            for u, w in table.values():
                item = table.get((-3**q*x-u) % (2**n))
                if item is not None:
                    v, z = item
                    if 3**q*x + u + v < x*2**n:
                        return n, q, w, z


def packed(n, w, z):
    return (w << n) + z


def certificate():
    data = {}
    small = {}
    remaining = [0]
    sizes = []
    for q in range(1, 15):
        m = 3**q
        n = m.bit_length()-1
        table = row(n, q, m)
        old, remaining = remaining, []
        for r0 in old:
            for r in (r0, r0+m//3, r0+2*(m//3)):
                hit = incoming(r, 1 << 100, n, m, table)
                if hit is None:
                    remaining.append(r)
                else:
                    data[q, r] = (n, *hit)
        sizes.append(len(remaining))
        for x in range(3, 601):
            if x not in small:
                hit = incoming(x, x << n, n, m, table)
                if hit is not None:
                    small[x] = (q, n, *hit)
    if remaining or len(small) != 598:
        raise ValueError((remaining, len(small)))
    down = [outgoing(x) for x in range(2, 12)]
    if not all(down):
        raise ValueError(down)
    two = next((n,q,w,z) for n in range(1, 9) for q in range(n+1)
               for u,w in numerators(n,q) for v,z in numerators(n,q)
               if 3**q + u + v == 2 << n)
    print('uncovered residue counts', sizes)
    print('terminal cases', len(data), 'small predecessors', len(small))
    print('small outgoing', down, 'one to two', two)
    return data, small, down, two


def lean_data(path, data, small, down, two):
    def tree(q, r):
        if (q, r) in data:
            n,w,z = data[q,r]
            return '(L '+str(packed(n,w,z))+')'
        return '(B '+' '.join(tree(q+1,r+k*3**q) for k in range(3))+')'

    def encode(n,q,w,z):
        return q+16*(n+32*packed(n,w,z))

    def array(vals):
        return '['+', '.join(map(str, vals))+']'

    raw = path.read_text()
    prefix, end = raw.split('-- GENERATED START')[0], raw.split('-- GENERATED END')[-1]
    small_list = [encode(n,q,w,z) for q,n,w,z in (small[x] for x in range(3,601))]
    content = ['def tree : Tree := '+tree(0,0),
               'def rise : List Nat := '+array(small_list),
               'def fall : List Nat := '+array([encode(*t) for t in down]),
               'def two : Nat := '+str(encode(*two))]
    path.write_text(prefix+'-- GENERATED START'+chr(10)+chr(10).join(content)+chr(10)+'-- GENERATED END'+end)


if __name__ == '__main__':
    result = certificate()
    if sys.argv[1:] == ['--generate-lean']:
        lean_data(Path(__file__).with_name('PairedGraph.lean'), *result)
