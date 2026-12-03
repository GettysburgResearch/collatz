"""Exact signed coefficients and positive CRT lifts of the two mixed-anchor transfers."""


def require(ok, reason):
    if not ok:
        raise ArithmeticError(reason)


def walk(x, t):
    odds = 0
    for _ in range(t):
        b = x % 2
        odds += b
        x = (3*x+1)//2 if b else x//2
    return x, odds


def main():
    require(walk(-15929,29) == (-5,11) and walk(-5,18) == (-5,12), 'signed identities')
    base = ((pow(2,-1,3**7)+1)*pow(2,-17,3**7)) % (3**7)
    for lift in (1,2,3):
        w = 2**17 * (base+lift*3**7)-1
        y = 36864*(w+1)-15929
        require(walk(y,29)[0] == walk(6*w+1,18)[0], 'ordinary six-lap merger')
        require((y-1)%(2*3**9)==0 and 0<(y-1)//(2*3**9)<w, 'smaller upper input')
    gaps = (2,3,4,2,2,1,2,2,1,2,2)
    for w in (23,23+2*3**18,23+4*3**18):
        k = 6*w+1
        y = k
        for gap in gaps:
            numerator = 2**gap*y-1
            require(numerator%3==0, 'positive reverse integrality')
            y = numerator//3
        require(y*3**10 == 2**24*(w+1)-15232695 and walk(y,sum(gaps))[0]==k,
                'direct mixed-intercept physical merger')
        require(y%3**8==0 and y//3**8<w, 'smaller bare cofactor')
    print('both ternary anchors and their exact positive mergers verified')


if __name__ == '__main__':
    main()
