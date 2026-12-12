"""Exact rational bounds for DEVIATION. Run python -OB check_deviation.py."""
from itertools import permutations
from fractions import Fraction as F

from test_pair_coupling import entropy, logs, ordered, require


def samples(abc):
    c = abc[0]
    z = [x-c for x in abc]
    a = z[1]
    if len(abc) == 2:
        rows = [[(0, 0, F(84, 100)), (a, -a, F(16, 100))],
                [(a, 0, F(1))]]
        alphabet = [0, a, -a]
        predicted = [F(67, 100), F(29, 100), F(4, 100)]
    else:
        b = z[2]
        rows = [[(0, 0, F(865, 1000)), (a-b, b-a, F(25, 1000)),
                 (a, -a, F(55, 1000)), (b, -b, F(55, 1000))],
                [(a, 0, F(89, 100)), (a-b, b, F(11, 100))],
                [(b, 0, F(89, 100)), (b-a, a, F(11, 100))]]
        alphabet = [0, a, b, a-b, b-a, -a, -b]
        predicted = [F(585, 1000)]+[F(211, 1200)]*2+[F(9, 400)]*2+[F(11, 1200)]*2
    require(len(set(alphabet)) == len(alphabet))
    prob = [F(0)]*len(alphabet)
    t = F(0)
    for d, row in zip(z, rows):
        table = ordered(row)
        t += entropy(list(table.values()))[0]/len(abc)
        for (x, y), p in table.items():
            require(x+y == d and table[y, x] == p)
            prob[alphabet.index(x)] += p/len(abc)
    require(prob == predicted)
    h = entropy(prob)[1]
    return h-t, 2*h-t


def main():
    one = {samples(d) for d in permutations((0, 1))}
    two = {samples(d) for d in permutations((0, 2, 5))}
    require(len(one) == len(two) == 1)
    lo, hi = logs(3)
    for c, d, limit in zip(one.pop(), two.pop(), [F('0.12597'), F('0.68933')]):
        upper = ((2*hi-3)*c+(2-lo)*d)/lo
        require(upper < limit)
        print(upper, '<', limit)
    for theta in [F(0), F('0.213')]:
        beta = F('0.1636')+F('2.454')*theta
        z = F('.0508')-F('.238')*theta
        require(0 < beta < F('.687') and z > 0)
        require(F('.31067')*beta-theta > z)
        require((1+theta)/14-F('.12597')*beta > z)
        require((1+theta)/14 < F('.25')-(4-F('2.53')+beta)/14)
        print('theta', theta, 'saving', z)


if __name__ == '__main__':
    main()
