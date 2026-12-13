"""Rational and integer margins in WINDOW. Does not check the analytic limits."""

from fractions import Fraction as Q


def check_pack():
    # Sum P_i+i/2^i on a common denominator, testing 4j log(3)>(4i-5)log(2).
    numerator = 0
    for i in range(10, 256):
        power, choose, total = 1, 1, 0
        for j in range(i+1):
            if power > 2**(4*i-5):
                total += choose
            power *= 81
            choose = choose*(i-j)//(j+1)
        numerator += (total+i) << (255-i)
    assert 5*numerator < 38*2**255
    # Remaining tail. exp(-1/32)<32/33, exp(8)>(8/3)^8.
    assert Q(33, 1)*Q(3, 8)**8 + Q(257, 2**255) < Q(1, 50)
    assert 10+1+2*(Q(38, 5)+Q(1, 50)) < 27
    # 2^(-5/4) < .421.
    assert Q(421, 1000)**4 > Q(1, 32)
    assert Q(421, 1000) + Q(3, 4)**10 < Q(1, 2)
    return numerator


def check_signs():
    assert 2**100 > 3**63  # log_3(2)>.63
    assert Q(63, 100)*(256-Q(5, 4)) > 5*256//8
    assert 16**59 < 2**100*5**59
    # log(4/3)>2/7 by the first term of the atanh series.
    length = 256*Q(2, 7)
    assert 64*Q(2, 7) > 18
    assert length > 8*9
    assert 8*Q(2, 1)*2 < length-1-2  # log(3)<2, log(2)<1
    assert 8*Q(-8, 10)+11*Q(41, 100) < 0
    assert 11-20*Q(63, 100)*Q(7, 8) < 0


def check_period():
    r = Q(3, 4)
    y = r**64
    # Include points on the two boundaries, powers of the period, and midpoints.
    for first in [r**j for j in range(33)] + [Q(1, 10000), Q(1), Q(1, 2), Q(3, 5)]:
        score = 0
        for phase, mark in [(2, 11), (1, -9)]:
            u = phase*first
            count = 0
            for _ in range(330):
                count += y*r**256 < u <= y
                u *= r
            assert count == 256
            score += count*mark
        assert score == 512


if __name__ == "__main__":
    packed = check_pack()
    check_signs()
    check_period()
    print("Finite packing numerator with denominator 2^255", packed)
    print("Cycle signs and 256-period folds passed")
