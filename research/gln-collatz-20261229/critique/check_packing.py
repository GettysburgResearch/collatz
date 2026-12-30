"""Finite upper certificate for the reciprocal correction in Packing.md."""
from fractions import Fraction as F


def round_z(r, q):
    """Return the rounded-up integer in units 1/q."""
    shift = max(0, r.bit_length() - q.bit_length())
    result = ((r + (1 << shift) - 1) >> shift) << shift
    assert result >= r
    return result


def exit_bound(q=256, n=150, b=34, c=7):
    """Integrate over starting values and sum fair survival from b-4 on."""
    B = 2**b
    assert n >= b-4 >= 1
    # For z>c the upward move is at most ratio (3+1/B)(1+1/c)/2.
    assert ((F(3) + F(1, B))*(1+F(1, c)))**5 < 2**9
    active = {z: 1 for z in range(1, c*q+1)}
    total = 0
    edges = {}
    for i in range(1, n+1):
        nxt = {}
        for z, count in active.items():
            if z not in edges:
                even = round_z((z+1)//2, q)
                odd = round_z(((3*B+1)*(z+q)+2*B-1)//(2*B), q)
                edges[z] = [v for v in (even, odd) if v > c*q]
            for v in edges[z]:
                nxt[v] = nxt.get(v, 0) + count
        active = nxt
        if i >= b-4:
            total = 2*total + sum(active.values())
    tail = 10 * sum(count*(1+(z//(c*q)).bit_length())
                    for z, count in active.items())
    return F(total + tail, q*(2**n))


def check():
    shell = max(sum(F(1, r) for r in range(16, 32) if r % 3 != d)
                for d in range(3))
    integrated = exit_bound()
    # First site and the short terminal pieces of a finite path.
    extra = F(8*40, 2**34)
    upper = (shell*integrated + extra)/3
    assert upper < F(186, 1000)
    print("octave weight <=", shell)
    print("integrated exit bound <=", integrated)
    print("correction <", (int(10**9 * upper) + 1), "/ 10^9")


if __name__ == "__main__":
    check()
