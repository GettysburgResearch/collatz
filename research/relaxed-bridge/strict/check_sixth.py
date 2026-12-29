"""Small exact rational checks for Sixth.md. No table or other files needed."""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError('assertions must be enabled')


def prefix(x, word):
    amount = F(0)
    power = den = 1
    for j, k in enumerate(map(int, word)):
        assert k == x % 2 + (0 if j % 2 else 2)
        for _ in range(k):
            x = 3*x+1
            power *= 3
            amount += F(den, power)
        assert x % 2 == 0
        den *= 2
        x //= 2
    return amount


assert prefix(0, '20302131203130') == F(7299678208, 10460353203) > F('.69784')
assert prefix(1, '302131203130') == F(662658085, 1162261467) > F('.57014')
upper = F(1, 4)
for n in (5582718, 4110232, 3026126, 2227961, 1640318, 1207671):
    lo, hi = F(n, 10**6), F(n+1, 10**6)
    assert 1 < lo < hi < 2*lo
    assert upper*hi < 2*F('.69784')
    upper += 1/(2*lo)
assert upper < F('1.56970')
assert F('.955')*upper < 1+(1-F(1, 3**45))/2
for j in range(1, 13):
    assert hi*F(2**j, 3**9) < F('.955')
    for k in range(9):
        p = F(2**j, 3**k)
        assert lo*p > 1 or hi*p < F('.955')
print('PASS. Six intervals, two greedy prefixes, twelve clock strips.')
