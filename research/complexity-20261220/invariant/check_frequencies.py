"""Small exact input checks and double-precision weighted Fourier identities."""
import argparse
from cmath import exp, pi
from math import comb, log, log2

from check_shifts import paths, finite_label
from check_transition import landing, rational_steps


def fft(v):
    if len(v) == 1:
        return v
    l = fft(v[::2])
    r = fft(v[1::2])
    a = len(l)
    return [(l[k % a] + exp(-1j*pi*k/a)*r[k % a])/2 for k in range(2*a)]


def norm2(v):
    return sum(abs(z)**2 for z in v)


def near(a, b):
    assert abs(a-b) <= 2e-10, (a, b)


def entropy(law):
    return -sum(x*log2(x) for x in law if x > 0)


def phase_bit(law, c):
    M = len(law)
    return sum(p*(1 - exp(2j*pi*((k*c) % M)/M).real)/2 for k, p in enumerate(law))


def center(k, M):
    return k if 2*k <= M else k-M


def run(d):
    n, N = 2*d, 4**d
    asc = pow(3**d, -1, N)
    count = [rational_steps(m, d, n)[0] for m in range(N, 2*N)]
    y = [landing(m, d) for m in range(N, 2*N)]
    test = [1 if ((y[k] + count[k]) % 5 < 2) else -1 for k in range(N)]
    # Prefix couplings for the true table.
    high = []
    for i in range(n+1):
        M = 1 << i
        t = n-i
        current = []
        for a in range(1 << t):
            q = rational_steps(N+a, d, t)[0]
            coef = pow(3, d-q, M)
            row = [test[a + ((u*coef % M) << t)] for u in range(M)]
            law = [abs(z)**2 for z in fft(row)]
            if i:
                children = [high[a], high[a+(1 << t)]]
                hh = entropy(law) - sum(entropy(v) for _, v in children)/2
                assert hh > -1e-9
                for c in [1, 3]:
                    u, v = [phase_bit(probs, c*3**(b-q)) for b, probs in children]
                    assert hh+1e-9 >= (u-v)**2/(8*log(2)*max(u, v, 1e-20))
                for k in range(M//2):
                    rhs = 0
                    for b, probs in children:
                        rhs += probs[k*pow(3, q-b, M//2) % (M//2)]/2
                    near(law[k]+law[k+M//2], rhs)
            current.append((q, law))
        high = current
    for k, z in enumerate(fft(test)):
        near(abs(z)**2, high[0][1][k*3**d % N])

    # Cut at an even i0, using the row table of the non-invariant finite mark.
    i0 = 2*((d+1)//2)
    rows = {}
    for r in range(d-(n-i0), d+1):
        M = 1 << i0
        row = [0]*M
        if .45*i0 <= r <= .55*i0:
            for u in range(M):
                m = M + 3**r*u % M
                q = d-r+rational_steps(m, r, i0)[0]
                row[u] = 1 if (q + landing(m, r)) % 5 < 2 else -1
        rows[r] = row
    # Weights, isometry, direct recursion and the adjoint identity.
    for i in range(i0, n):
        M = 1 << i
        incoming = {r: fft(x) for r, x in rows.items()}
        outgoing = {}
        new = {}
        back = {r: [0j]*M for r in rows}
        before = after = 0
        for r in rows:
            before += comb(n-i, d-r)*norm2(incoming[r])/(1 << (n-i))
        for r in range(d-(n-i-1), d+1):
            row = []
            for x in range(M):
                row.extend([rows[r][x], rows[r-1][(3*x+2) % M]])
            new[r] = row
            outgoing[r] = fft(row)
            weight = comb(n-i-1, d-r)/(1 << (n-i-1))
            after += weight*norm2(outgoing[r])
            for k, v in enumerate(outgoing[r]):
                s = k*pow(3, -1, 2*M) % (2*M)
                w = (incoming[r][k % M] + exp(1j*pi*s/M)*incoming[r-1][s % M])/2
                near(v, w)
                for a, j, phase in [(0, k % M, 1), (1, s % M, exp(-1j*pi*s/M))]:
                    weight0 = comb(n-i, d-(r-a))/(1 << (n-i))
                    back[r-a][j] += v*phase*weight/(2*weight0)
                    mul = center(k, 2*M) - 3**a*center(j, M)
                    assert mul % M == 0
                    if mul:
                        assert k and (abs(center(k, 2*M)) >= 2*M/16
                                      or center(k, 2*M) % 3 != 0)
        near(before, after)
        for r in incoming:
            for x, z in zip(incoming[r], back[r]):
                near(x, z)
        rows = new
    masks = matched = 0
    for k in range(N):
        t = n-i0
        a = k % (1 << t)
        q = rational_steps(N+a, d, t)[0]
        r = d-q
        if .45*i0 <= r <= .55*i0:
            masks += 1
            X = ((N+k)*asc) % N
            for _ in range(t):
                X = (3*X+1)//2 if X & 1 else X//2
            lifted = (1 << i0) + 3**r*X % (1 << i0)
            num, den, g, _ = paths(N+k, d, t)[-1]
            assert g == q and den == 3**r and lifted % (1 << i0) == num % (1 << i0)
            if lifted == num:
                assert rows[d][k*asc % N] == test[k]
                matched += 1
    # Fejer average used to remove the residual low frequencies.
    spec = fft(test)
    step = 3**max(1, d//3)
    offsets = [step << j for j in range(max(2, d))]
    lhs = sum(sum(test[(k+s) % N] for s in offsets)**2 for k in range(N))/N
    rhs = sum(abs(z)**2*abs(sum(exp(2j*pi*((k*s) % N)/N) for s in offsets))**2
              for k, z in enumerate(spec))
    near(lhs, rhs)
    wc = [1 if q >= d else -1 for q in count]
    wp = [abs(z)**2 for z in fft(wc)]
    for c in [1, 3, 9]:
        off = c*3**d
        rate = sum(wc[k] != wc[(k+off) % N] for k in range(N))/N
        near(rate, phase_bit(wp, off))
    assert entropy(wp) <= n+1e-10
    late = [finite_label(m, d, n) if wc[m-N] == -1 else 0 for m in range(N, 2*N)]
    mp = [abs(z)**2 for z in fft([2*x-1 for x in late])]
    dw = sum(wc[k] != wc[(k+3**d) % N] for k in range(N))
    dl = sum(late[k] != late[(k+3**d) % N] for k in range(N))
    assert dw > 0
    near(dl/dw, phase_bit(mp, 3**d)/phase_bit(wp, 3**d))
    print(f"{d:2}  {N:6}   {i0:3}     {matched:5}/{masks:<5}  {lhs/len(offsets)**2:.6f}  {entropy(wp):.6f}    {dl}/{dw}")


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--depth", type=int, default=5)
    args = p.parse_args()
    print(" d     N    cut    matched/kept   shift energy  W entropy    D(L)/D(W)")
    for d in range(2, args.depth+1):
        run(d)


if __name__ == "__main__":
    main()
