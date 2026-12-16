"""Finite checks for LABELRANK.md and XOR.md. Requires NumPy."""
from math import isqrt
from itertools import product
import numpy as np

rng = np.random.default_rng(20261216)
tol = 1e-10


def parameters(f):
    n = len(f)
    h = isqrt(n)
    g = 1 - 2*f
    m = np.mean([np.roll(g,-j) for j in range(h)],axis=0)
    q = (m-g)/2
    d = m*(g-m)
    beta = np.max(abs(np.fft.fft(q)/n))**2
    return np.mean(q*q),beta,d


def example(n, m, ranks):
    """Independent random slice terms with designated legs i, j, k."""
    total = np.zeros((n,n,n),dtype=np.int64)
    colors = []
    for leg, r in enumerate(ranks):
        coefs = rng.integers(m,size=(n,r))
        planes = rng.integers(m,size=(r,n,n))
        total += np.moveaxis(np.einsum('sa,abc->sbc',coefs,planes),0,leg)
        colors.append(coefs)
    return total,colors


def check_binary(f,t,b,colors,d,ranks):
    n = len(f)
    s = np.arange(n)
    same = [np.all(c[:,None,:]==c[None,:,:],axis=2) for c in colors]
    i,j,h = np.indices((n,n,n))
    ii,jj = (i+h)%n,(j+h)%n
    w = same[0][i,ii] & same[1][j,jj]
    assert w.mean()+tol >= 2.0**(-sum(ranks[:2]))
    i,j,ii,jj,h = (z[w] for z in (i,j,ii,jj,h))
    a = (b[i,j]+b[ii,j]+b[i,jj]+b[ii,jj])%2
    middle = t[ii,j]
    assert np.array_equal(middle,t[i,jj])
    for k in s:
        assert np.all(a[:,same[2][k]]==a[:,k:k+1])
    predicted = t[i,j]+(1-2*t[i,j])*a
    assert np.array_equal(t[ii,jj],f[(i[:,None]+j[:,None]+2*h[:,None]+s)%n])
    mistakes = b != t
    assert np.all((predicted!=t[ii,jj]) <= (
        mistakes[i,j]|mistakes[ii,j]|mistakes[i,jj]|mistakes[ii,jj]))
    # Test the sign lift and projection bound for every pair in one cell.
    bound = 2.0**(sum(ranks[:2])/2)*np.max(abs(np.fft.fft(d)/n))
    for k,l in zip(*np.nonzero(same[2])):
        signs = 1-2*((b[:,:,k]+b[:,:,l])%2)
        assert len(np.unique(signs,axis=0)) <= 2**sum(ranks[:2])
        assert abs(np.mean(signs*d[(s[:,None]+s+k)%n])) <= bound+tol
    return len(i)


def real_optimum(f,t,delta,beta):
    """Fit the largest r Fourier modes after filtering the target."""
    n = len(f)
    q = f-np.mean([np.roll(f,-j) for j in range(isqrt(n))],axis=0)
    coeffs = np.fft.fft(q)
    for r,index in enumerate(np.argsort(abs(coeffs))[::-1]):
        assert delta <= r*beta+np.mean(abs(np.fft.ifft(coeffs))**2)+tol
        coeffs[index] = 0
    assert delta <= n*beta+tol


def main():
    rectangles = fits = 0
    for n in (4,5,8,9,11,12,15,16):
        indices = np.indices((n,n,n)).sum(axis=0)%n
        for f in (np.arange(n)%2,rng.integers(2,size=n),np.eye(n,dtype=int)[0]):
            t = f[indices]
            delta,beta,d = parameters(f)
            real_optimum(f,t,delta,beta)
            for m,ranks in product((2,3,4,5,6),product(range(2),repeat=3)):
                r,rk = sum(ranks),ranks[2]
                total,colors = example(n,m,ranks)
                e = np.mean((t-total)**2)
                assert delta <= r*beta+4*e+tol
                b = total%m
                loss = np.mean(t!=b)
                if m==2:
                    assert delta <= 2**(r-rk)*(2*(1+2**rk)*beta+16*loss)+tol
                    rectangles += check_binary(f,t,b,colors,d,ranks)
                else:
                    assert delta <= (m**rk+4*m**(r-rk))*beta+32*loss+tol
                fits += 1
    print(fits,"slice fits and",rectangles,"binary rectangles")


if __name__=="__main__":
    main()
