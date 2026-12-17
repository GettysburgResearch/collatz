"""Finite replay of ERASURE.md using actual shortcut cycles."""
from collections import Counter
from math import log2
from check_fair import orbit, entropy, intercept


def h(data, *keys):
    return entropy([tuple(x[k] for k in keys) for x in data])


def conditional(data, targets, known):
    return h(data, *known, *targets) - h(data, *known)


def erasure(states, r, m):
    return log2(len(states)) - entropy([(x >> (r+m), x % 2**r) for x in states])


def audit(c, start):
    states = orbit(c, start)
    N = len(states)
    H = max(states).bit_length()
    D = max(states) / min(states)
    K = int(log2(D)) + 1
    assert 2**K > D
    # The small tests can use the forbidden zero string of length K.
    data_count = 0
    for r in range(H):
        for m in range(1, H + 1):
            P = 2**m
            data = []
            for i, x in enumerate(states):
                B = tuple(states[t % N] % 2 for t in range(i-m, i))
                Q = 3**sum(B)
                z = (x >> r) % P**2
                a = z * pow(Q, -1, P) % P
                b = (z - Q*a) // P
                assert -Q < b < P
                U, V, W = a, (P*b//Q) % P, (z//Q) % P
                assert z == Q*a + P*b and (U + V) % P == W
                assert (P*x-c*intercept(B)) % Q == 0
                L = x >> (r+2*m)
                L0 = states[(i-m)%N] >> (r+2*m)
                lo = x % 2**r
                C = (lo, L, Q)
                assert x % 2**(r+m) == (2**r * Q * U + lo) % 2**(r+m)
                data.append(dict(X=x,L=L,L0=L0,B=B,lo=lo,Q=Q,U=U,V=V,W=W,
                                 b=b,z=z,a=a,midh=z//P,midlo=z%P,C=C))
            e,e0,e1 = erasure(states,r,2*m),erasure(states,r,m),erasure(states,r+m,m)
            assert e+1e-8 >= e0+e1
            assert abs(conditional(data,["z"],["lo","L"])-e) < 1e-8
            assert abs(conditional(data,["midlo"],["lo","L"])-(e-e1)) < 1e-8
            assert abs(conditional(data,["midh"],["lo","L"])-(e-e0)) < 1e-8
            assert abs(conditional(data,["U"],["C"])-
                       conditional(data,["midlo"],["C"])) < 1e-8
            hu,hv,hw = [conditional(data,[k],["C"]) for k in ("U","V","W")]
            huv = conditional(data,["U","V"],["C"])
            gap = 2*(hu+hv+hw)-3*huv
            assert gap >= -1e-8
            assert abs(huv - conditional(data,["V","W"],["C"])) < 1e-8
            assert abs(huv - conditional(data,["U","W"],["C"])) < 1e-8
            cost = max(conditional(data,["L0"],["L"]),conditional(data,["L"],["L0"]))
            assert conditional(data,["B"],["L","lo"]) <= e-e1+cost+1e-8
            # Charge every finite information term explicitly in (5).
            assert hu <= e-e1+1e-8
            cv = conditional(data,["V"],["B","C"])
            cw = conditional(data,["W"],["midh","C"])
            assert hv <= e-e1+cost+cv+1e-8
            assert hw <= e-e0+cw+1e-8
            assert gap <= 3*e-4*e1-2*e0+2*(cost+cv+cw)+3*(e-huv)+1e-8
            # Local gaps summed over all overlapping K-blocks.
            local_sum = 0
            for j in range(m-K+1):
                grouped = {}
                for i,d in enumerate(data):
                    d["Pj"] = d["C"], d["U"] % 2**j, d["V"] % 2**j
                    for key in ("U","V","W"):
                        d[key+"j"] = (d[key] >> j) % 2**K
                    word = tuple(states[t % N] % 2 for t in range(i+r+j,i+r+j+K))
                    assert any(word)
                    labels = grouped.setdefault(d["Pj"], {})
                    assert labels.setdefault(d["Uj"],word) == word
                for labels in grouped.values():
                    assert len(set(labels.values())) == len(labels) < 2**K
                a,b,w = [conditional(data,[k+"j"],["Pj"]) for k in ("U","V","W")]
                ab = conditional(data,["Uj","Vj"],["Pj"])
                local_sum += 2*(a+b+w)-3*ab
            assert local_sum <= K*gap+1e-7
            data_count += 1
    print(f"c={c:3d} min={start:4d} period={N:2d} K={K:2d} tests={data_count:3d}")


if __name__ == "__main__":
    for c,x in [(1,1),(5,19),(5,23),(5,187),(5,347),(13,259),(13,319),
                (17,23),(23,41),(25,1735),(55,3817),(73,19),(127,41)]:
        audit(c,x)
