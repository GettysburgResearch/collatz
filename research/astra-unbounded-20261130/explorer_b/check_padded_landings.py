"""Trace actual padded products and test their selected first strict landings."""

from fractions import Fraction
from functools import cache


def require(ok, label):
    if not ok:
        raise ArithmeticError(label)


def step(n):
    return (3*n+1)//2 if n % 2 else n//2


@cache
def path(n, horizon):
    states, counts = [n], [0]
    for _ in range(horizon):
        counts.append(counts[-1] + n % 2)
        n = step(n)
        states.append(n)
    return states, counts


def run():
    checked = divided = 0
    max_time = closest_num = 0
    closest_den = 1
    for q in range(5, 1800):
        qstates, qcounts = path(q, 190)
        if 85 not in qstates or 1 not in qstates:
            continue
        t = qstates.index(1)
        kq = qcounts[t]
        if qstates.index(85) >= t:
            continue
        for p in range(5, 96, 2):
            if p % 3 == 0:
                continue
            n = p*q
            states, counts = path(n, t)
            for reserve in (1, 2, 3):
                n3, k3 = path(3**reserve*n, t)
                for r in range(1, t-1):
                    h = reserve + kq - counts[r]
                    if not 0 <= h <= reserve:
                        continue
                    if n3[r] != states[r] or k3[r] + reserve != counts[r]:
                        continue
                    qh, kh = path(3**h*q, t)
                    if qh[t-1] != 2 or kh[t-1] + h != kq or 1 in qh[:t]:
                        continue
                    j = t-1-r
                    # One spare initial halving on the cofactor in every case.
                    binary_reserve = t
                    pp = 2**j * 3**(reserve-h) * p
                    qq = 2**(binary_reserve-j) * 3**h * q
                    nn = 2**binary_reserve * 3**reserve * n
                    if not pp <= states[r] < 2*pp or min(n3[:r]) < 2*pp:
                        continue
                    if n3[0] < 2*pp:
                        continue
                    require(pp*qq == nn, 'exact redistributed factorization')
                    w = binary_reserve + r
                    ps, pc = path(nn, w+1)
                    qs, qc = path(qq, w+1)
                    require(min(ps[:w]) >= 2*pp and pp <= ps[w] < 2*pp,
                            'first genuine raw threshold')
                    require(ps[w] == states[r] and qs[w] == 2 and qs[w+1] == 1
                            and min(qs[:w+1]) > 1 and qc[w] == pc[w],
                            'actual first cofactor minimum and equal raw grade')
                    checked += 1
                    if 0 < h < reserve:
                        divided += 1
                    max_time = max(max_time, w)
                    if ps[w] * closest_den > closest_num * pp:
                        closest_num, closest_den = ps[w], pp
                    break
    require(checked > 0 and divided > 0, 'nonempty internal ternary allocations')
    print(f'actual grade-matched first landings: {checked}')
    print(f'positive ternary allocations on both factors: {divided}')
    print(f'largest raw landing date: {max_time}')
    print(f'largest landing ratio to its factor: {Fraction(closest_num, closest_den)}')


if __name__ == '__main__':
    run()
