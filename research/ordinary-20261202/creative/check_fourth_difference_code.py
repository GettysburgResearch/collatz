"""Finite rational constants for the fourth-difference entropy certificate."""

from fractions import Fraction as F


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def main():
    require(33*5000 < 2**18, 'endpoint multiplicity')
    require(2*(120+16*2**120) < 2**126, 'diameter bound')
    require(11*2**(28800+26+13)<2**33554432, 'finite row padding')
    require(2**158496 < 3**100000, 'lower logarithm enclosure')
    require(3**1000000 < 2**1584963, 'upper logarithm enclosure')
    require(F(584963,10**6)+F(1,10**9)+F(1,15601) < F(585028,10**6), 'active row rounding')
    rho = F(585028,10**6)
    rate = F(2556,1000)*rho/F(158496,100000)
    slope = rate*F(1055,1000)
    constant = 44+1+57600+F(2556,1000)*(2+2*rho)+128*rate
    require(slope < 1 and (1-slope)*33554432>constant, 'upper-tail contradiction')
    print('diameter, row padding and clock constants pass; minimum margin', int((1-slope)*33554432-constant), 'bits')


if __name__ == '__main__':
    main()
