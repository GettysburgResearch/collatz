"""Explicit contiguous first-descent matrices for CUT.md, standard library only.

The two low words are encoded by their final parity blocks. Least significant
digit first, 1 for odd, left-padded with zeros in ordinary binary notation.
No asymptotic noncollision conclusion is inferred from these examples.
"""
import sys
from math import comb

sys.dont_write_bytecode = True
from check_gap import A, B, local_sum, schedule
from check_communication import numerator, run


H = 1535
# (ordinary clock, binary length, two Dyck words)
WITNESSES = (
    (0, 12312,
     ("0x2501bba90d0f4b5beb91a21e29235d58b0fe5923a069170209e801630fc8c303ca64711b058f8b"
      "7c90a12f3e4f8ebd0598adebb8fb4584596b48155564cc293b093d65eb49d6f562b6b5d0349a2b6e"
      "fd6a0fe64f46ecdb45faf289141cb2e2159abd565fd27090505a83b18e44889e2cd1bca3b6274e9e"
      "9b8a7d7d7e54992fc0bcd95c94b231c565ab43667e4214660ffbc1b7cf4f99c15b75e0d905f3d6e1"
      "1fdf4c072f42791738e8b62cbe084a59607fc2f8dd9c70ec2705af9b306e5cd3d"),
     ("0x106c86dce90050d8a1fd9b1c15fc4aa47f011dae5a6ddaa82cb5d58a34a7c40e4388ab2d09cd71"
      "9aa82d2efc6f149a911881ac770529cbfc843193ea27a1bb2edca3cc3291bcd4bf11e699e6957883"
      "84def0c708caff689102d5237ed2a078cc2defb1d5efc32cb643d9522b9534bcae704f6657c71763"
      "5b61a9469138cca553a88f6a32b52854fc691b9336762f73db8ed30d40338bafb8d22059c816c8ca"
      "f32aa5cb70b9b48c04af240db14f6e9dfaf0972e43f2a6de9f09335a0bfd54fad7"),
    ),
    (1, 12293,
     ("0x6688a89941ef04568b33cb392758a09b335007f320c018bd86136cc541454e2bd5ba2b5871a0f9"
      "bc5a14bd29d9c662d96b236ede786369201c337fab34cb11b43164f4a658e147d77404ca6f91228e"
      "0dadd6fc45f6683804052c5e77cd5f0c4915304409dfd031dd77d3420f084d9366bd24ae04e19267"
      "19bd13e26cb63bc669ba22df43f7e857cc285fea60ef67deb6496379c5dcbd9334b8da26c581df2b"
      "0b43b776fae051f3a1fe536748985ba92f6271bd966f712f0b56ecd46ace6b4f3"),
     ("0xb4262665828c330670ec9437a7d6d88b986e08385d7f7043bcb33211bd1592e880a76caca78fd0"
      "0cd0bf3d655663c8f57a0e7907fd840b44d6e303474803ed0d3813620d472a7c700bd079e708b0a2"
      "5e14bda9374aeb57a361c3ad94421bd6a9e6dcc76b3c07db8ef6c2d2dcba191f845d73a3e3e721fb"
      "8240d611866db2d75a1b1046cf6512098eaa322d1dcdd50451b8bd06ff8330b877a367dfdd3673ce"
      "e4c532be931057f205f9f5155cd3bfb9e4808a89177dbf3367e10d31aa7fe3b17"),
    ),
)


def low_input(n, ordinary, h, word):
    S, t, b = schedule(n, ordinary)
    k = t-h
    D = (99999*h//100000) & ~1
    u = D//2
    m = 13*(h//(2*13*59))
    s = S-34*m
    assert k-D > s-u > 0
    assert len(word) == D and sum(word) == u
    assert all(2*sum(word[:j]) >= j for j in range(1, D+1))
    C = numerator(word)
    assert 0 < C < 1 << D
    # Initial run 1^(s-u) followed by zeros to the variable part.
    lead = 3**(s-u)
    offset = lead - (1 << (s-u))
    a0 = (-offset*pow(lead, -1, 1 << (k-D))) % (1 << (k-D))
    z0 = (lead*a0+offset) >> (k-D)
    v = (-(3**u*z0+C)*pow(3, -s, 1 << D)) % (1 << D)
    a = a0 + (v << (k-D))
    r, odd = run(a, k)
    assert odd == s and r << D == 3**u*z0 + 3**s*v + C
    return a, r


def witness(ordinary, n, w0, w1):
    h = H
    assert 8*h <= n <= 9*h
    S, t, b = schedule(n, ordinary)
    N = n-b
    k = t-h
    D = (99999*h//100000) & ~1
    d = h//(2*13*59)
    assert d == 1
    m = 13*d
    s = S-34*m
    p = h-59*m
    assert 1 << (2*h) <= 3**s <= 1 << (12*h)
    mod = 1 << h
    C = (B*pow(A, -1, mod)) % mod
    left = []
    for x, w in enumerate((w0, w1)):
        code = int(w, 16)
        assert code < 1 << D
        dyck = [(code >> i) & 1 for i in range(D)]
        a, r = low_input(n, ordinary, h, dyck)
        f = (local_sum([x], 0, C, m, h-1)-pow(C, m, mod)) % mod
        if x == 0:
            translation = (r-f) % mod
        assert (r-f) % mod == translation
        left.append(a)
    right = []
    for y in range(2):
        g = local_sum([y], 1, C, m, h-1)
        q = (1 << (n-k-1)) + (pow(3, -s, mod)*(g-translation)) % mod
        right.append(q)
    assert left[0] != left[1] and right[0] != right[1]
    for x, a in enumerate(left):
        for y, q in enumerate(right):
            launch = a + (q << k)
            assert launch.bit_length() == n
            z = launch
            for clock in range(1, n+n//16+1):
                if z & 1:
                    z = 3*z+1
                    if not ordinary:
                        z >>= 1
                else:
                    z >>= 1
                if clock == N-p:
                    assert z % (1 << p) == (x*y-1) % (1 << p)
                if clock == N:
                    if x*y:
                        assert launch < 2*z and 5*z < 4*launch
                        break
                    assert z > (launch << ((n+31)//32))
                assert z > launch
    print("IP1", "ordinary" if ordinary else "shortcut",
          "n", n, "k", k, "N", N, "late through", n+n//16)


def dyck_words(length, prefix=(), bal=0):
    if len(prefix) == length:
        assert not bal
        yield prefix
        return
    if bal:
        yield from dyck_words(length, prefix+(0,), bal-1)
    if bal < length-len(prefix):
        yield from dyck_words(length, prefix+(1,), bal+1)


def small():
    # Tiny parameters deliberately allow exceptional collisions. There are
    # no IP letters here. Count all residues instead of asserting injection.
    count = deficit = 0
    for h in range(6, 19):
        D = (99999*h//100000) & ~1
        words = list(dyck_words(D))
        assert len(words) == comb(D, D//2)//(D//2+1)
        for ordinary in (0, 1):
            n = 9*h
            rows = [low_input(n, ordinary, h, word) for word in words]
            num = len({r % (1 << h) for _, r in rows})
            count += len(rows)
            deficit += len(rows)-num
    print("Toy low words", count, "total residue deficit", deficit)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    small()
    for args in WITNESSES:
        witness(*args)
