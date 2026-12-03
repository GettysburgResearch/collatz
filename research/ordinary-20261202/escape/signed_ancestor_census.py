"""Classify one-ancestor, one-core reductions on w=14,23 (mod 27).

Run e.g. python signed_ancestor_census.py 10 --json residues.json.
The input depth limits 3-adic precision. No path-length or root cutoff is used.
"""
import argparse
from fractions import Fraction
import json

SHIFTS = ((0, 0), (1, 0), (-1, 0), (-1, 1))
INITIAL_CLASSES = (14, 23)

def arrival(m, odd_budget):
    """Return first shortcut arrival at 5 along x -> (3x-1)/2 or x/2."""
    ticks = odd = 0
    while True:
        evens = (m & -m).bit_length() - 1
        m >>= evens
        ticks += evens
        if m == 5:
            return ticks, odd
        if odd >= odd_budget or m in (1, 17):
            return None
        m = 3*m - 1
        odd += 1

def exact_height(num, den, m, shift, slope_two, winding, dyadic, k):
    # Ensure positive y+e, both true paths, and the proper <= or < floor bound.
    height = max(1, 3*max(0, winding)-1, dyadic-slope_two)
    target = den * 2**dyadic * 3**k
    while True:
        w_min = 2**height - 1
        good_height = num*(w_min+1) > (m+1)*den
        gap = (target-num)*w_min - num + den*(m-shift)
        if good_height and (gap > 0 or (gap == 0 and shift >= 0)):
            return height
        height += 1

def candidates(m, shift, dyadic, odd, ticks, windings, depth, powers):
    for winding in windings:
        ternary = 1+2*winding-odd
        slope_two = 1+ticks-3*winding
        if ternary < -1 or ternary+depth < 0:
            continue
        num = 2**max(0, slope_two) * powers[max(0, ternary)]
        den = 2**max(0, -slope_two) * powers[max(0, -ternary)]
        # Minimal guaranteed 3-adic divisibility for a working physical floor.
        k = 0
        binary_den = den*2**dyadic
        while True:
            target = binary_den*powers[k]
            same_slope = target == num
            difference = (m-shift)*den - num
            if target > num or (same_slope and (difference > 0 or
                                  (difference == 0 and shift >= 0))):
                break
            k += 1
        if k > ternary+depth:
            continue
        if k <= ternary:
            if (m-shift) % powers[k]:
                continue
            level, residue = 0, 0
        else:
            if ternary >= 0 and (m-shift) % powers[ternary]:
                continue
            level = k-ternary
            modulus = powers[level]
            center = (m-shift)//powers[ternary] if ternary >= 0 else (m-shift)*powers[-ternary]
            residue = (center*pow(2, -slope_two, modulus)-1) % modulus
        if not any((residue - base) % powers[min(level, 3)] == 0 for base in INITIAL_CLASSES):
            continue
        height = exact_height(num, den, m, shift, slope_two, winding, dyadic, k)
        yield (level, residue), (height, m, winding, shift, ticks, odd)

def enumerate_frontier(depth):
    if depth < 3:
        raise ValueError('Use ternary depth at least three.')
    modulus = 3**depth
    lap = Fraction(9, 8)
    top = -1
    while 2*lap**(top+1) <= modulus:
        top += 1
    ceilings = {r:int(Fraction(modulus, 2)/lap**r) for r in range(-1, top+1)}
    power_count = 5*(depth+top+10)
    powers = [3**i for i in range(power_count)]
    rows = {}
    counters = [0, 0, 0]
    for unit in range(1, ceilings[-1]+1, 2):
        if unit % 3 == 0:
            continue
        while unit > ceilings[top]:
            top -= 1
        extra_odd = 8 if unit == 1 else 0
        for primitive in range(max(2+2*top, extra_odd)+1):
            for shift, dyadic in SHIFTS:
                m = 2**dyadic * powers[primitive] * unit + shift
                if m < 5:
                    continue
                counters[0] += 1
                end = arrival(m, max(2+2*top-primitive, extra_odd))
                if end is None:
                    continue
                counters[1] += 1
                ticks, odd = end
                winds = set(range(-1, 4)) if unit == 1 else set()
                if (primitive+odd) % 2 == 0:
                    winds.add((primitive+odd-2)//2)
                for key, row in candidates(m,shift,dyadic,odd,ticks,winds,depth,powers):
                    counters[2] += 1
                    if key not in rows or row < rows[key]:
                        rows[key] = row
    minimal = {key:row for key,row in rows.items()
               if not any((d, key[1] % powers[d]) in rows for d in range(key[0]))}
    marked = bytearray(modulus)
    for level, residue in rows:
        divisor = powers[level]
        marked[residue::divisor] = bytes([1])*len(range(residue, modulus, divisor))
    remaining = [n for n in range(modulus) if n%27 in INITIAL_CLASSES and not marked[n]]
    return {'depth':depth, 'rows':[[*k,*v] for k,v in sorted(minimal.items())],
            'remaining':remaining, 'census':counters}

def shortcut(z):
    return (3*z+1)//2 if z % 2 else z//2

def advance(z, steps):
    for _ in range(steps):
        z = shortcut(z)
    return z

def smooth_core(z):
    assert z > 0
    for prime in (2, 3):
        while z % prime == 0:
            z //= prime
    return z

def verify_rows(rows):
    # Replay the ordinary positive paths on three physical CRT lifts per row.
    for level, residue, height, m, winding, shift, ticks, odd in rows:
        slope = Fraction(2)**(1+ticks-3*winding)*Fraction(3)**(1+2*winding-odd)
        mod3 = 3**level
        base = ((residue+1)*pow(2,-height,mod3)) % mod3
        for lift in (1,2,3):
            w = 2**height*(base+lift*mod3)-1
            y = slope*(w+1)-m
            assert y.denominator==1 and y>0
            y = int(y)
            assert advance(6*w+1,3*max(winding,0))==advance(y,ticks+3*max(-winding,0))
            core = smooth_core(y+shift)
            assert core < w or (core==w and shift>=0)

if __name__=='__main__':
    parser = argparse.ArgumentParser(__doc__)
    parser.add_argument('depth',type=int)
    parser.add_argument('--json')
    args=parser.parse_args()
    result=enumerate_frontier(args.depth)
    verify_rows(result['rows'])
    print('depth, tested roots, hits, working witnesses, minimal cylinders,'
          ' remaining unit residues, max h, contains 23')
    print(args.depth, *result['census'], len(result['rows']), len(result['remaining']),
          max(row[2] for row in result['rows']), 23 in result['remaining'])
    if args.json:
        with open(args.json, 'w') as out:
            json.dump(result,out,separators=(',',':'))
