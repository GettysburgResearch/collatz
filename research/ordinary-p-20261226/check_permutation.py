"""Both directions of the triangular permutation on ordinary launch bits."""
from itertools import product
from random import Random

def samples(x, m):
    for _ in range(m):
        for j in range(10):
            if j == 2:
                yield x%2
            x = (3*x+1)//2 if x%2 else x//2


def perm(x, b, t, inverse):
    w = 2*t+1
    m = t*w
    modulus = 1 << (10*m)
    rho = 1024*pow(81,-1,modulus) % modulus
    factor = 86*pow(rho,w,modulus) % modulus
    y = x
    # The inverse reads samples only after all needed lower digits are fixed.
    for i in range(m):
        if i%w == 0:
            seq = list(samples(y if inverse else x, min(i+w,m)))
        e = seq[i]
        y = (y + (1 if inverse else -1)*factor*e) % modulus
        factor = factor*rho % modulus
    return y, b^1^e


def encode(data):
    w = len(data)
    t = (w-1)//2
    m = t*w
    modulus = 1 << (10*m)
    rho = 1024*pow(81,-1,modulus) % modulus
    y = 0
    for j in reversed(range(m)):
        c = data[j] if j < w else 1
        y = ((355 if c else 441)+rho*(y-35)) % modulus
    return y


if __name__ == '__main__':
    assert __debug__
    rng = Random(262)
    total = 0
    for t in range(1,8):
        w = 2*t+1
        n = 10*t*w
        for _ in range(20):
            x,b = rng.getrandbits(n),rng.randrange(2)
            for direction in [True,False]:
                y,c = perm(x,b,t,direction)
                assert perm(y,c,t,not direction) == (x,b)
        rows = product((0,1),repeat=w) if t<=3 else [
            [rng.randrange(2) for _ in range(w)] for _ in range(8)]
        for row in rows:
            y = encode(row)
            x,c = perm(y,0,t,True)
            assert perm(x,c,t,False) == (y,0)
            for _ in range(t):
                row = [(110 >> (4*a+2*b+d))&1 for a,b,d in zip(row,row[1:],row[2:])]
            assert c == row[0]
            total += 1
    print("ordinary permutation",total,"predictions and 280 round trips")
