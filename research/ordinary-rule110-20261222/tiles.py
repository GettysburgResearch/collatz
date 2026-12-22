"""Finite parts of the two-round argument, using ordinary Rule 110."""
from itertools import product
from cells import rule


def step(row):
    return [rule(*row[i:i+3]) for i in range(len(row)-2)]


def first(x, y):
    return [0,1,1-x,y,1-y,1,0]


def second(s, z):
    return [1,1,1,0,z,0,1-z,s|z,s,0,1-s,s,s,1,0,0]


def check():
    assert __debug__
    for a,b in product(range(2), repeat=2):
        assert step(first(a,b)) == [1,1-(a^b),1,1,1]
        mid = step(second(a,b))
        assert mid == [0,1,b,b,1-b,1,b,a,1-a,1,a,1-a,1,0]
        assert step(mid) == [1,0,1,1,1,a^b,1,1,1,1,1,1]
    # Consecutive 16-site tiles have fixed seams through both rounds.
    for vals in product(range(2), repeat=6):
        row = sum([second(*vals[j:j+2]) for j in (0,2,4)], [])
        for offset in (7,8,10,11):
            starts = list(range(offset-1, 48, 16))
            raw = [0]*48
            for j,p in enumerate(starts):
                raw[p:p+7] = first(*vals[2*j:2*j+2])
            ref = [0]*48
            for p in starts:
                ref[p:p+7] = first(0,0)
            raw,ref=raw[:48],ref[:48]
            assert len(raw)==len(ref)==48
            changes = [j for j,(a,b) in enumerate(zip(step(raw),step(ref))) if a!=b]
            assert changes == [16*i+offset for i in range(3)
                               if vals[2*i]^vals[2*i+1]]
        for i,expected in [(1, (2,3,4,6,7,8,10,11)),(2,(5,))]:
            row = step(row)
            base = second(0,0)*3
            for _ in range(i):
                base = step(base)
            allowed = {16*j+p for j in range(3) for p in expected}
            assert all(v==base[j] for j,v in enumerate(row) if j not in allowed)
            if i==2:
                assert all(row[16*j+5] == vals[2*j]^vals[2*j+1] for j in range(3))
    print("Two local tables and 64 assignments to three adjacent tiles passed")


if __name__ == "__main__":
    check()
