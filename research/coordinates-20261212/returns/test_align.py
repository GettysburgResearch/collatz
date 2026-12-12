"""Exact finite checks for ALIGN.md. No dependence on Lean output."""

from collections import Counter
from itertools import product

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def blocks():
    words = [
        (a,b,c) for a,b,c in product([2,4],[1,2,4],[2,4])
        if 4*b > a and 2*c > b
    ]
    assert len(words) == 8
    mult = [len({tuple(i-j for i,j in zip(words[(k+y)%8], words[k]))
                 for k in range(8)}) for y in range(8)]
    assert mult == [1,5,6,5,8,5,6,5]
    # Exact positivity comparisons in the three Fourier classes.
    assert 8 < 6**2 and 8*6**2 < 5**4
    assert (5**4 * 6**2 * 8)**500 < 2**8729
    assert (38**38 * 7**11)**500 < 2**31939 * (11**11 * 27**27)**500
    assert 4*7*11*27*1000**2 > (7000*38-6000*11-358*8*38)**2
    assert 213**1000 < 2**91 * 200**1000
    print("Block multiplicities", *mult)


def prior_rows():
    # Read from the terminal departure toward the past.
    calendar = [2,2,1,2]
    paths = [
        (a,*back) for a in [1,2,4] for back in product([2,4], repeat=4)
        if all(2**b * c > d for c,d,b in zip((a,*back),back,calendar))
    ]
    # Compress ordered pairs by their sums, retaining all multiplicities.
    side = Counter(tuple(a+b for a,b in zip(left,right))
                   for left,right in product(paths,repeat=2))
    count = Counter()
    for left,num in side.items():
        for right,den in side.items():
            delta = [a-b for a,b in zip(left,right)]
            if delta[0] not in [-3,-6]:
                continue
            height = [-delta[0]//3]
            for b,d in zip(calendar,delta[1:]):
                v,r = divmod(2**b*height[-1]-d,3)
                if r:
                    break
                height.append(v)
            else:
                assert delta[1] == -2*height[0]
                assert delta[2] != 0
                if delta[3] == 0:
                    assert height[0] == 2 and height[2:4] == [6,4] and delta[4]
                count[height[0], 3 if delta[3] else 4] += num*den
    assert count
    print("Oriented legal tag quadruples by terminal height and last pair", count)


def calendar_test():
    # Test every phase of the rational calendars close to log2(3).
    checked = 0
    for P,B in [(41,65),(53,84),(306,485),(665,1054)]:
        for n in range(P):
            if 1000*n > 94*P:
                continue
            phases = [(n-j*B) % P for j in range(5)]
            assert all(1000*t > 94*P for t in phases[1:])
            assert [(t+B)//P for t in phases] == [1,2,2,1,2]
            assert 1000*((n+B)%P) > 94*P
            checked += 1
    print("Calendar origins", checked)


if __name__ == "__main__":
    blocks()
    prior_rows()
    calendar_test()
