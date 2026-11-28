"""Finite arithmetic of the rational crossing and exceptional unit parents."""

from fractions import Fraction
from math import gcd


def cosets(modulus):
    remaining = {p for p in range(1, modulus) if gcd(p, modulus) == 1}
    while remaining:
        root = min(remaining)
        subgroup_orbit = {root}
        stack = [root]
        while stack:
            value = stack.pop()
            for multiplier in (2, 3):
                following = value * multiplier % modulus
                if following not in subgroup_orbit:
                    subgroup_orbit.add(following)
                    stack.append(following)
        remaining.difference_update(subgroup_orbit)
        yield subgroup_orbit


def check_crossing_cosets():
    count = 0
    for modulus in range(5, 500):
        if gcd(modulus, 6) != 1:
            continue
        for orbit in cosets(modulus):
            least = min(orbit)
            assert gcd(least, 6) == 1 and 3 * least < modulus
            point = Fraction(-least, modulus)
            assert point < 0 < 3 * point + 1
            count += len(orbit)
    return count


def check_inverse_sources():
    count = 0
    for unit in range(-80, 81):
        if unit % 3 == 0:
            continue
        for exponent in range(1, 19):
            lifted = (1 << exponent) * unit - 1
            if lifted % 3:
                continue
            source = lifted // 3
            assert source % 2 and 3 * source + 1 == (1 << exponent) * unit
            count += 1
    return count


if __name__ == '__main__':
    print(f'{check_crossing_cosets()} nonintegral rational residues, '
          f'{check_inverse_sources()} exact signed unit-parent checks')
