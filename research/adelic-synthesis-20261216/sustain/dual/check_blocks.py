"""Validate the small launch shells and tabulate concentration at a fixed cutoff."""
import csv
import math
from fractions import Fraction
from sys import argv

if not __debug__:
    raise RuntimeError("Run with assertions enabled. Remove -O and unset PYTHONOPTIMIZE.")


def exact(k, depth):
    states = [(y, y, 0) for y in range(2**k | 1, 2**(k+1), 2)]
    for q in range(depth+1):
        samples = [(Fraction(3**q, z << n)**2, y, z) for y,z,n in states]
        yield (math.fsum(v for v,y,z in samples),
               math.fsum(v*v for v,y,z in samples),
               math.fsum(v for v,y,z in samples if z != 1),
               max(v for v,y,z in samples),
               sum(1 for v,y,z in samples if z != 1), states)
        nxt = []
        for y, z, n in states:
            t = 3*z+1
            a = (t & -t).bit_length()-1
            nxt.append((y, t >> a, n+a))
        states = nxt


def read(paths):
    data = {}
    for path in paths:
        with open(path, newline="") as f:
            for r in csv.DictReader(f):
                key = int(r["shell"]), int(r["q"])
                if key in data:
                    raise ValueError("overlapping CSV inputs")
                data[key] = {name: (float(r[name]) if name in
                        {"mass", "maximum", "ongoing", "fourth"} else int(r[name]))
                        for name in r}
    return data


def check(data):
    last = max(k for k,q in data)
    depth = max(q for k,q in data)
    if last < 0 or depth < 0 or len(data) != (last+1)*(depth+1):
        raise ValueError("expected a complete rectangle starting at (0,0)")
    for k in range(last+1):
        a = [data[k,q] for q in range(depth+1)]
        for r in a:
            m, u, v = r["mass"], r["maximum"], r["fourth"]
            assert all(math.isfinite(t) and t > 0 for t in (m, u, v))
            # For positive weights, max(w)^2 <= sum(w^2) <= max(w) * sum(w).
            assert u*u <= v*(1+2.e-11) and v <= u*m*(1+2.e-11)
            assert (1 << k) <= r["launch"] < (2 << k) and r["launch"] % 2
            assert r["endpoint"] > 0 and r["endpoint"] % 2
            assert 0 <= r["ongoing_count"] <= max(1, (1 << k)//2)
            assert (r["ongoing_count"] == 0) == (r["ongoing"] == 0)
        assert all(0 <= r["ongoing"] <= r["mass"]*(1+1.e-11) for r in a)
        assert all(r["maximum"] <= r["mass"]*(1+1.e-11) for r in a)
        assert all(s["mass"] <= r["mass"]*(1+1.e-11) and
                   s["ongoing_count"] <= r["ongoing_count"] for r,s in zip(a,a[1:]))
        assert all(math.isclose(s["mass"], 9*r["mass"]/16, rel_tol=2.e-11)
                   for r,s in zip(a,a[1:]) if r["ongoing_count"] == 0)
    for k in range(min(7,last+1)):
        for q,(m,t,o,b,c,states) in enumerate(exact(k,depth)):
            a = data[k,q]
            for name,val in (("mass",m),("fourth",t),("ongoing",o),("maximum",b)):
                assert math.isclose(a[name],float(val),rel_tol=3.e-12,abs_tol=1.e-300)
            assert c == a["ongoing_count"]
            [(z,n)] = [(z,n) for y,z,n in states if y==a["launch"]]
            assert z == a["endpoint"]
            assert math.isclose(float(Fraction(3**q, z << n)**2), float(b), rel_tol=3.e-12)
    return last+1, depth


def table(data,k,depth):
    for q in [5,32,60,80,100,125,150,175,200,225,250,275,300,325,350,375,400,425,450,475,500]:
        if q>depth:
            break
        a = [data[i,q] for i in range(k)]
        s = math.fsum(x["mass"] for x in a)
        p = max(a, key=lambda x:x["maximum"])
        f = math.fsum(x["fourth"] for x in a)
        print(k, q, "%.9g" % s, p["launch"], "%.10g" % (p["maximum"]/s),
              "%.6g" % (s*s/f) if f else "-", sum(x["ongoing_count"] for x in a))


if __name__ == "__main__":
    data = read(argv[1:])
    last, depth = check(data)
    print("Validated complete CSV to shell",last-1,"at",depth,
          "odd steps. Exact sample shells 0 through", min(last-1,6))
    print("cutoff_bits q truncated_mass max_launch max_share effective_count ongoing_count")
    for k in sorted({min(last, i) for i in [24,31,33,35,37,last]}):
        table(data,k,depth)
