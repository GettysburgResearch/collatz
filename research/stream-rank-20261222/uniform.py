"""Elementary checks for UNIFORM.md. Python 3.11, assertions enabled."""
from cmath import exp, pi
from joint import run


def spectrum():
    for m in range(4, 10):
        size = 1 << (m+1)
        words = [(-1)**(run(j, m)[0] & 1) for j in range(size)]
        assert words[size//2:] == [-x for x in words[:size//2]]
        l = m//2
        length = size >> l
        short = [(-1)**(run(j, m-l)[0] & 1) for j in range(length)]
        roots = [exp(-2j*pi*j/size) for j in range(size)]
        hat = [sum(a*roots[j*i % size] for i, a in enumerate(words))/size
               for j in range(size)]
        smallhat = [sum(a*roots[(j*i*(1 << l)) % size]
                        for i, a in enumerate(short))/length for j in range(length)]
        for j in range(size):
            total = 0j
            for u in range(1 << l):
                c, q = run(u, l)
                freq = (j * pow(3**q, -1, length)) % length
                total += roots[(j*u - freq*c*(1 << l)) % size]*smallhat[freq]
            assert abs(hat[j] - total/(1 << l)) < 1e-9
        print("Fourier m, largest coefficient", m, max(map(abs, hat)))


def coupling():
    for m in range(2, 8):
        k = 2*m
        n = m+k
        step = int(n**(1/3))
        total = agree = coalesced = 0
        for v in range(1 << k):
            b, q = run(v, k)
            a = q - q % step
            s, t = 3**q, 3**a
            c = t*v >> k
            assert 0 <= b*(1 << k)-s*v
            assert 0 <= b*t-s*c
            assert (b*t-s*c)*(1 << k) <= t*(b*(1 << k)-s*v)+s*(1 << k)
            for u in range(1 << (m-1), 1 << m):
                x = (u << k) + v
                assert x.bit_length() == n
                assert run(x, k) == (b+s*u, q)
                y, q1 = run(b+s*u, m-1)
                z, q2 = run(c+t*u, m-1)
                f = run(x, n)[0] & 1
                assert (run(y, 1)[0] & 1) == f
                equal = f == (run(z, 1)[0] & 1)
                if y == z and q+q1 == a+q2:
                    assert equal
                    coalesced += 1
                total += 1
                agree += equal
        print("n, inputs, merged by cut, equal answers", n, total, coalesced, agree)


if __name__ == "__main__":
    spectrum()
    coupling()
