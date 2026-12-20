"""Exact launch checks for SLABS and a separate seeded test of (2) with target 5."""
from argparse import ArgumentParser
from math import erf, log2, sqrt
from random import Random
from check_spectrum import hit, step


def run(x, k):
    grade = 0
    for _ in range(k):
        grade += x % 2
        x = step(x)
    return x, grade


def explicit(w, k, a):
    return (w+1)*2**k - 2**(k-a)


def verify():
    cases = 0
    for k in range(13):
        for r in range(2**k):
            b, a = run(r, k)
            assert 0 <= b < 2*(3**a)
            for w in (0, 1, 31, 227):
                assert run(2**k*w + r, k) == (3**a*w+b, a)
                cases += 1
    for k in range(61):
        for a in range(k+1):
            for w in (1, 5, 999, 2**70-1):
                x = explicit(w, k, a)
                assert 2**k*w <= x < 2**k*(w+1)
                assert run(x, k) == (3**a*(w+1)-1, a)
    print("Exact lifts checked", cases)
    print("Explicit grade rows through k=60 agree.")
    # A real aligned block must first merge. Then insert every grade.
    found = None
    for l in range(1, 22):
        for a in range(0, 2**l, 4):
            if len(set(run(a+z, l) for z in range(4))) == 1:
                found = l, a
                break
        if found:
            break
    assert found
    l, a = found
    b, g = run(a, l)
    t = 8
    for q in range(t+1):
        z = (explicit(0, t, q) - b)*pow(3**g, -1, 2**t) % 2**t
        for w in (37, 61, 2**120+1):
            base = (w << (l+t)) + (z << l) + a
            answers = {run(base+j, l+t) for j in range(4)}
            assert len(answers) == 1 and answers.pop()[1] == g+q
    print("Merged row", l, a, b, g, "with all 9 continuation grades")
    assert run(5053, 20)[1] - run(3**4*5053, 20)[1] - 4 == 6
    print("The finite order reversal has adjusted size six.")


def sample(n, trials):
    rng = Random(13942+n)
    rho = 1-log2(3)/2
    ks = (1, round(sqrt(n)), round(3*sqrt(n)), n//2)
    stats = {k: [0, 0] for k in ks}
    total = 0
    for _ in range(trials):
        w = (1 << n) + rng.getrandbits(n)
        f = hit(w, 12*n)
        assert f >= 0
        total += f
        for k in ks:
            # The endpoints of a block of length 2**k after k steps.
            g = hit(3**k*(w+1)-1, 12*(n+k))
            assert g >= 0
            stats[k][0] += g
            stats[k][1] += (g != f)
    p = total/trials
    print("free high bits", n, "trials", trials)
    print("k    mean left    mean right    split     scaled split   prediction")
    for k, (q, count) in stats.items():
        split = count/trials
        print(f"{k:4d}   {p:.5f}       {q/trials:.5f}      {split:.5f}      "
              f"{split/(2*p*(1-p)):.5f}       {erf(sqrt(rho/n)*k):.5f}")


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--trials", type=int, default=0)
    args = parser.parse_args()
    verify()
    if args.trials:
        for n in (256, 1024, 4096):
            sample(n, args.trials)
