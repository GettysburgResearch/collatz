"""Direct integer replay of RECORDS.md. The encoder never runs the tested orbit."""
from functools import lru_cache
from itertools import product
import random


def trajectory(x, t):
    q = 0
    for _ in range(t):
        if x & 1:
            q += 1
            x = 3*x + 1
        x >>= 1
        yield q, x


def descent(x):
    return any(z < x for _, z in trajectory(x, x.bit_length()))


@lru_cache(None)
def schedule(t, h, k):
    R = h + k + 4*t + 10 + 2*(t+2)**2
    # Keep trying consecutive counts until the penultimate ratio is safe.
    for a in range(2*R+4*t, 2*R+4*t+5):
        v = 3**a
        b = v.bit_length()
        if 7*(1 << b) <= 10*v and 20*v <= 19*(1 << b):
            return a, b
    raise AssertionError("rotation")


def query(x, t, y, q, spike=None):
    m = int(spike is not None)
    a, b = schedule(t, x.bit_length(), y.bit_length())
    r = a-q-m
    L = b-r-t
    M = 3**r
    u = ((x+1)*pow(M, -1, 1 << t) - 1) % (1 << t) + 1
    J0 = (M*u-1-x) >> t
    h = 0 if spike is None else -(1 << spike)*pow(3, -1, 1 << L)
    high = ((h-y-3**q * J0) * pow(3**(q+r), -1, 1 << L)) % (1 << L)
    X = ((u + ((high+(1 << L)) << t)) << r)-1
    assert X.bit_length() == b+1
    return X


def test(x, t, y, q):
    if not descent(query(x,t,y,q)):
        return False
    return all(descent(query(x,t,y,q,i)) for i in range(y.bit_length()+1))


def minima(x, horizon):
    z = x
    for t in range(1, horizon+1):
        for q in range(t+1):
            a = (x*3**q) >> t
            for y in range(max(1, a), min(a+t+1, x)):
                if descent(query(x,t,y,q)):
                    z = min(z, y)
        yield z


def main():
    count = false = 0
    for t in range(1,6):
        for x in range(1, 17):
            actual = list(trajectory(x,t))[-1]
            targets = set(range(1,15)) | {actual[1]}
            for q, y in product(range(t+1),sorted(targets)):
                yes = descent(query(x,t,y,q))
                if yes:
                    false += (q,y) != actual
                    yes = all(descent(query(x,t,y,q,i)) for i in range(y.bit_length()+1))
                assert yes == ((q,y) == actual), (x,t,y,q,actual)
                count += 1
    print("exact claims", count, "wrong claims passing the first query", false)
    rng = random.Random(20261220)
    for _ in range(24):
        x = rng.randint(1,2**32)
        t = rng.randint(1,32)
        q,y = list(trajectory(x,t))[-1]
        assert test(x,t,y,q)
        # Fabricate a false claim whose scaled difference is -2^i/3.
        if q < t:
            i = rng.randrange(y.bit_length()+1)
            fake = 3*y + (1 << i)
            assert descent(query(x,t,fake,q+1))
            assert not descent(query(x,t,fake,q+1,i))
    for x in range(1,41):
        z = x
        for candidate, (_,y) in zip(minima(x,6),trajectory(x,6)):
            z = min(z,y)
            assert z == candidate
    print("24 seeded larger instances and 240 running minima")
    x,t,y,q = 2,1,4,1
    A = query(x,t,y,q)
    B = query(x,t,y,q,0)
    print("false witness (x,t,y,q)", (x,t,y,q), "bits",A.bit_length(),
          "ordinary test",descent(A),"spike at zero",descent(B))
    assert descent(A) and not descent(B)


if __name__ == "__main__":
    main()
