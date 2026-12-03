"""Replay the exact-four native lattice cover to binary logarithm 77,000,000.

Requires python-flint and the Woods audit/ directory on PYTHONPATH, as in
cycles/large_cf_approximants.py. The main calculation uses only integers.
"""
from fractions import Fraction
from pathlib import Path
import sys

from flint import fmpz
from check_exact_finite_four import LOG_LOW, LOG_HIGH, require

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"cycles"))
from large_cf_approximants import bounded_approximants


def gamma_floor(n):
    below,above = n*LOG_LOW,n*LOG_HIGH
    result = below.numerator//below.denominator
    require(result == above.numerator//above.denominator,"rotation floor")
    return result


def middle_list_bits(m,v,interval_bits,diameter_bits):
    modulus = fmpz(1)<<m
    span = fmpz(1)<<interval_bits
    residue = pow(fmpz(3),v,modulus)
    candidates = bounded_approximants(residue,modulus,span)
    if len(candidates) == 2:
        (a,q),(a2,q2) = candidates
        require(abs(a*q2-a2*q) == 1,"coprime neighboring candidates")
    else:
        a,q = candidates[0]
        require(q.gcd(a) == 1,"coprime candidate")
    bounds = []
    for a,q in candidates:
        require(1 <= q <= span,"admitted denominator")
        error = abs(q*residue-a*modulus)
        q_bits = q.bit_length()
        block_bits = 1+max(0,interval_bits-(q_bits-1))
        hits_bits = 1+max(0,q_bits+2+max(diameter_bits,error.bit_length())-m)
        bounds.append(block_bits+hits_bits)
    return min(bounds)


def bounds(low,high):
    quotient = Fraction(high,3)/LOG_LOW
    length = -(-quotient.numerator//quotient.denominator)+3
    n = 4*length
    h = gamma_floor(n)-high-1
    diameter_bits = gamma_floor(length)+1+(2*length).bit_length()
    lists = []
    for i in range(4):
        v = (i+1)*length
        m = gamma_floor((4-i)*length)
        if i == 0:
            require(gamma_floor(v)+1+m+3-h+2 < m and diameter_bits+2 < m,
                    "initial ternary decoder")
            lists.append(0)
        elif i == 3:
            require(m+2 <= h,"final dyadic segment")
            lists.append(max(0,diameter_bits-m+1)+1)
        else:
            interval_bits = m+4-h
            require(interval_bits > 0,"middle lattice range")
            lists.append(middle_list_bits(m,v,interval_bits,diameter_bits))
    energy_bits = (2063*length+999)//1000+3
    upper = (6*(n+1)).bit_length()+energy_bits+(sum(lists)+3)//4
    threshold = (low-24)//2
    if high > 1<<26:
        threshold = min(threshold,33554431)
    return upper<threshold,(length,lists,upper,threshold)


def main():
    require(6**1000 < 2**2586 and 12**1000 > 5**1000*2**1262,
            "native energy logarithms")
    require(2586000-415*1262<2063000,"energy slope")
    require(14465969 < 2**25,"continued-fraction lower period")
    low,stop = 65536,77000000
    count = 0
    while low < stop:
        high = min(stop,max(low+1,low*110//100))
        passed,receipt = bounds(low,high)
        while not passed and high > low+1:
            high = (low+high)//2
            passed,receipt = bounds(low,high)
        require(passed,("height gap",low,high,receipt))
        count += 1
        print(low,high,*receipt,flush=True)
        low = high
    print("contiguous exact-four slabs",count,flush=True)


if __name__ == "__main__":
    main()
