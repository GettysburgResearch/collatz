"""Small unconditional replays of the identities in PHASE, PATHS and TERMINAL.

No claim about asymptotic error terms. Fourier values use double precision.
"""
from cmath import exp, pi
from math import comb, cos, sqrt
from fractions import Fraction


def shortcut(x):
    return (3 * x + 1) // 2 if x & 1 else x // 2


def advance(x, j):
    for _ in range(j):
        x = shortcut(x)
    return x


def phase(a, m):
    return exp(2j * pi * ((a % m) / m))


def freq(j):
    m = 2 << j
    signs = [(-1) ** advance(x, j) for x in range(m)]
    return [sum(s * phase(-x * k, m) for x, s in enumerate(signs)) / m
            for k in range(m)]


def norm2(v):
    return sum(abs(x)**2 for x in v)


def centered(k, m):
    return k if 2*k <= m else k-m


def v3(k):
    assert k
    a = 0
    while k % 3 == 0:
        k //= 3
        a += 1
    return a


def edges(k1, m):
    """Output index k1 at level size 2m, input indices at size m."""
    r = pow(3, -1, 2*m) * k1 % (2*m)
    for b, k, c in [(0, k1 % m, 0.5), (1, r % m, phase(r, 2*m) / 2)]:
        delta = centered(k1, 2*m) - 3**b * centered(k, m)
        assert delta % m == 0
        yield k, c, delta != 0


def transform(v, wrapped=None):
    m = len(v)
    return [sum(c * v[k] for k, c, w in edges(k1, m)
                if wrapped is None or w == wrapped) for k1 in range(2*m)]


def adjoint(v, mask=lambda _: True):
    m = len(v) // 2
    out = [0j] * m
    for k1, a in enumerate(v):
        if mask(k1):
            for k, c, _ in edges(k1, m):
                out[k] += c.conjugate() * a
    return out


def close(x, y, tol=2e-10):
    assert len(x) == len(y)
    assert max(abs(a-b) for a, b in zip(x, y)) <= tol


def phase_replay(spectra):
    for j in range(1, len(spectra)):
        m = 2 << j
        for l in range(1, j + 1):
            qrs = []
            for w in range(1 << l):
                q = 0
                r = Fraction(0)
                for i in range(l):
                    if w >> i & 1:
                        q += 1
                        r += Fraction(1 << i, 3**q)
                qrs.append((q, int(r * 3**l)))
            # PHASE (8), including the inverse powers of three at the new level.
            values = []
            inv = pow(3**l, -1, m)
            for k in range(m):
                terms = [phase(k * inv * R, m) *
                         spectra[j-l][k * pow(3**q, -1, m >> l) % (m >> l)]
                         for q, R in qrs]
                values.append(sum(terms) / (1 << l))
            close(values, spectra[j])
            # Reversing one mixed pair changes only that pair's phase.
            for w, (q, r) in enumerate(qrs):
                for u in range(0, l-1, 2):
                    if (w >> u) & 3 == 1:
                        a, s = qrs[w ^ (3 << u)]
                        p = (w % (1 << u)).bit_count()
                        assert q == a and s-r == 2**u * 3**(l-1-p)


def operator_replay(spectra):
    for j, v in enumerate(spectra[:-1]):
        close(transform(v), spectra[j+1])
        other = [phase(k*k + k + 2, 3*len(v)) for k in range(len(v))]
        close(adjoint(transform(other)), other)
        if j < 1:
            continue
        # Test each two-step column, including every subset of its two
        # intermediate vertices. Coincident mixed paths add before taking abs.
        m = len(v)
        for k1 in range(2*m):
            z = [0j] * (2*m)
            z[k1] = 1
            middle = adjoint(z)
            choices = sorted({k for k, _, _ in edges(k1, m)})
            for subset in range(1 << len(choices)):
                mask = {k for i, k in enumerate(choices) if subset >> i & 1}
                col = adjoint(middle, mask.__contains__)
                high = 16*abs(centered(k1, 2*m)) >= 2*m
                bound = (1+cos(pi/48))/2 if high else 1.0
                assert sum(map(abs, col)) <= bound + 1e-12


def damping_replay(n, D, eps):
    def high(k, m):
        return 16 * abs(centered(k, m)) >= m

    def retain(k, m):
        x = centered(k, m)
        return m < (2 << D) or not (
            (x % 3 and (abs(x) << D) <= m)
            or (x % (3**D) == 0 and high(k, m)))

    def damp(v):
        m = len(v)
        return [a * retain(k, m) * (1 - eps * high(k, m))
                for k, a in enumerate(v)]

    rows = [[0j, 1+0j]]
    sources = rows[:]
    root_cost = 0.0
    band_cost = 0.0
    for j in range(1, n+1):
        m = 2 << j
        v = transform(rows[-1])
        band_cost += sum(abs(a)**2 for k, a in enumerate(v)
                         if high(k, m) and retain(k, m))
        sources.append(damp(transform(rows[-1], wrapped=True)))
        h = damp(v)
        assert norm2(h) <= norm2(rows[-1]) + 1e-12
        rows.append(h)
        for k, a in enumerate(sources[-1]):
            if abs(a) > 1e-12:
                x = centered(k, m)
                assert x & 1 and v3(x) <= D and (abs(x) << D) >= m
        root_cost += norm2(sources[-1])
    assert band_cost <= 1/eps + 1e-10
    assert root_cost <= 40/eps

    total = sources[0]
    for j in range(1, n+1):
        leg = damp(transform(total, wrapped=False))
        total = [a+b for a, b in zip(leg, sources[j])]
        close(rows[j], total)
    # Check all final single-source kernels by aggregating exact magnitudes
    # before cancellation. Each source k has distinct prospective labels 3^b k.
    for s, a in enumerate(sources):
        r = n-s
        for k, weight in enumerate(a):
            if abs(weight) < 1e-12:
                continue
            x = centered(k, len(a))
            states = {x: 1.0}
            for j in range(s+1, n+1):
                m = 2 << j
                next_states = {}
                for y, p in states.items():
                    for z in (y, 3*y):
                        if not -m//2 < z <= m//2 or not retain(z % m, m):
                            continue
                        mag = p * (1 - eps * high(z % m, m)) / 2
                        next_states[z] = next_states.get(z, 0.0) + mag
                states = next_states
            assert norm2(states.values()) <= comb(2*r, r) / 4**r + 1e-10


def walsh(a):
    t = a[:]
    r = 1
    while r < len(t):
        for j in range(0, len(t), 2*r):
            for k in range(j, j+r):
                t[k], t[k+r] = t[k]+t[k+r], t[k]-t[k+r]
        r *= 2
    return t


def walsh_replay():
    for n in range(8, 15):
        m = 2 << n
        Y = list(range((4*n+4)//5, 19*n//20+1))
        mask = sum(1 << i for i in Y)
        for A, b in [(0, 0), (n, -5), (n//2, 2**n-3)]:
            v = [(-1) ** advance((3**A*x+b) % m, n) for x in range(m)]
            W = walsh(v)
            assert sum(a*a for a in W) == m*m
            lhs = sum((len(Y)-2*(s & mask).bit_count())**2 * a*a
                      for s, a in enumerate(W))
            rhs = sum(v[x]*v[x ^ (1 << i) ^ (1 << j)] for i in Y for j in Y
                      for x in range(m)) * m
            assert lhs == rhs
            # Masking a leading-digit slice commutes with the degree projection
            # in Y. Check the squared norms by summing over each exact degree.
            sl = walsh(v[m//4:m//2])
            for d in range(len(Y)+1):
                def mass(w):
                    return sum(a*a for s, a in enumerate(w)
                               if (s & mask).bit_count() == d)
                assert mass(sl) * 4 <= mass(W)
        if n == 14:
            print("Walsh replay through", n, "steps on", m, "residues")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions must be enabled")
    spectra = [freq(j) for j in range(8)]
    phase_replay(spectra)
    operator_replay(spectra)
    for D in (5, 6):
        damping_replay(11, D, 1/4)
    walsh_replay()
    print("Passed frequency, paired-phase, column, damping and Walsh identities")
