"""Construct and replay relaxed paths with the December 25 data.
Run: python -B paths.py /path/to/relaxed-collatz-conjecture 123456 23
The external files are treated as data. No third-party code is imported.
"""
import argparse
from collections import defaultdict
from functools import lru_cache
import gzip
from pathlib import Path


def check(condition):
    if not condition:
        raise ValueError("failed certificate or path check")


def replay(x, word, y):
    violations, peak = 0, x
    for c in word:
        if c == 'U':
            violations += (x % 2 == 0)
            x = 3*x + 1
            peak = max(peak, x)
        else:
            check(c == 'D' and x % 2 == 0)
            x //= 2
    check(x == y)
    return len(word), violations, peak


@lru_cache(None)
def short(i, k, c):
    # The offset is 2^k times the image of zero.
    if i == 0:
        return 'D'*k if c == 0 else None
    h = (3**i - 1)//2
    if not h <= c <= h << k or c % 3 == 0:
        return None
    u = short(i-1, k, c-3**(i-1))
    if u is not None:
        return 'U' + u
    if k and c % 2 == 0:
        d = short(i, k-1, c//2)
        if d is not None:
            return 'D' + d
    return None


class Router:
    def __init__(self, folder):
        self.rows = []
        for line in (folder/'windows.txt').read_text().splitlines():
            r, *v = map(int, line.split())
            check(r == len(self.rows) and len(v) > 0 and len(v) % 2 == 0)
            check(0 < v[0] and v[-1] < 400 and sorted(set(v)) == v)
            self.rows.append(list(zip(v[::2], v[1::2])))
        check(len(self.rows) == 128)
        self.cuts = defaultdict(list)
        with gzip.open(folder/'cuts.txt.gz', 'rt') as f:
            for line in f:
                s, u, t, v, i, k, c, j, w, e = map(int, line.split())
                check(3 <= s <= 10 and 0 <= t <= 7 and 1 <= i+j <= 15)
                check(min(i,k,c,j,w,e) >= 0 and k+w <= 24)
                self.cuts[s, u, t, v].append((i, k, c, j, w, e))

    def fits(self, x, y, p, q):
        if min(x,y) < 1 or y % 3 == 0 or 200*q < 133*p:
            return False
        z = 200*(q*y-p*x) - 100*p
        return any(l*p <= z <= h*p for l, h in self.rows[x % 128])

    def split(self, x, y, a, b):
        for s in range(3, 11):
            for t in range(8):
                key = s, x % (1 << s), t, y % 3**t
                for i, k, c, j, w, e in self.cuts.get(key, ()):
                    aa, bb = a-i-j, b-k-w
                    if aa < 2 or bb < 0:
                        continue
                    X, rx = divmod(3**i*x + c, 1 << k)
                    Y, ry = divmod((y << w)-e, 3**j)
                    if not rx and not ry and self.fits(X,Y,3**aa,1 << bb):
                        left, right = short(i,k,c), short(j,w,e)
                        check(left is not None and right is not None)
                        return left, right, X, Y, aa, bb
        return None

    def link(self, x, y, a, b):
        start, dest, counts = x, y, (a,b)
        prefix, suffix = [], []
        while True:
            p = 3**a
            check(a >= 2 and self.fits(x, y, p, 1 << b))
            while 100*(1 << b) >= 133*p:
                b -= 1
                y *= 2
                suffix.append('D')
            pair = self.split(x,y,a,b)
            if pair is None:
                check(a <= 16)
                middle = short(a, b, (y << b) - p*x)
                check(middle is not None)
                break
            left, right, x, y, a, b = pair
            prefix.append(left)
            suffix.append(right)
        word = ''.join(prefix+[middle]+suffix[::-1])
        check((word.count('U'),word.count('D')) == counts)
        replay(start, word, dest)
        return word

    def contract(self, x, budget, backward):
        for a in range(2, budget+1):
            p = 3**a
            b = p.bit_length() - int(backward)
            q = 1 << b
            if backward:
                v = x*q//p
                for u in range(max(1,v-2), v+1):
                    if u % 3 and 20*u <= 17*x and self.fits(u,x,p,q):
                        return u, self.link(u,x,a,b)
            else:
                v = x*p//q
                for u in range(max(1,v), v+4):
                    if 4*u <= 3*x and self.fits(x,u,p,q):
                        return u, self.link(x,u,a,b)
        return None

    def direct(self, x, y, budget):
        for i in range(budget+1):
            if x == y:
                return 'U'*i
            for a in range(2,budget+1):
                p = 3**a
                # q lies between p*x/y and p*(x+2.5)/y.
                b0 = (p*x).bit_length()-y.bit_length()
                for b in range(max(0,b0-1), b0+4):
                    if self.fits(x,y,p,1 << b):
                        return 'U'*i + self.link(x,y,a,b)
            x = 3*x+1
        return None

    def path(self, start, dest):
        check(min(start,dest) >= 1 and dest % 3)
        if start == dest:
            return ''
        budget = 2
        while True:
            x,y = start,dest
            first,last = [],[]
            while (v := self.contract(x, budget, False)) is not None:
                x, word = v
                first.append(word)
            while (v := self.contract(y, budget, True)) is not None:
                y, word = v
                last.append(word)
            middle = self.direct(x, y, budget)
            if middle is not None:
                word = ''.join(first+[middle]+last[::-1])
                replay(start, word, dest)
                return word
            budget *= 2


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("data", type=Path)
    ap.add_argument("source", type=int, nargs="?", default=123456)
    ap.add_argument("target", type=int, nargs="?", default=23)
    ap.add_argument("--word", action="store_true")
    ap.add_argument("--test", action="store_true")
    args = ap.parse_args()
    router = Router(args.data)
    if args.test:
        cases = [(x,y) for x in range(1,13) for y in range(1,13) if y%3]
        cases.extend([(2**k-1,1) for k in (16,32,64,128,256)])
        cases.extend([(1,2**k) for k in (16,32,64,128,256)])
        # Exercise both sides of the covering at larger exponents.
        for x,y in cases:
            word = router.path(x,y)
            length, errors, peak = replay(x,word,y)
            if max(x,y) > 12:
                print(x.bit_length(), y.bit_length(), length, errors, peak.bit_length())
        print(f"{len(cases)} relaxed paths checked")
    word = router.path(args.source,args.target)
    print("length, even U, peak:", *replay(args.source,word,args.target))
    if args.word:
        print(word)


if __name__ == "__main__":
    main()
