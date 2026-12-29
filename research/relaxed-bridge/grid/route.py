"""Construct a cap-three route by reading the validated grid from Three.md.

    python3 -B route.py /path/to/slots.bin 27 67

Each output digit k means k multiplications followed by one division.
See Routes.md for the reductions, complexity and independent checker.
"""
import argparse
from bisect import bisect_right
from functools import lru_cache
from pathlib import Path
import sys

from check_route import audit
from balanced import balanced

EDGE = tuple((20 + i % 20) << (i // 20) for i in range(201))
POW = (1, 3, 9, 27)
NEG_NUM = 114962422877824607023620274604964787023
NEG_DEN = 55151031807494932493868457447015841792
PREFIXES = ('2', '20', '201', '2010', '0', '02', '020', '0201',
            '02010', '203', '2030', '2012', '20300', '20121', '203001')


def step(x, k):
    if k % 2 != x % 2:
        raise ValueError('illegal slot')
    return (POW[k]*(2*x+1)-1)//4


@lru_cache(None)
def base(a, b, c):
    # Rebuild only the small representation. The endpoint identity then
    # forces every intermediate division to be legal, for either sign.
    if a < 0 or b < 0 or c < -1 or a > 3*b:
        return None
    if b == 0:
        return '' if a == 0 and c == -1 else None
    for k in range(min(3, a)+1):
        d, r = divmod(c-3**(a-k), 2)
        if not r:
            s = base(a-k, b-1, d)
            if s is not None:
                return str(k)+s
    return None


def negative_prefixes():
    def tree(x, word, depth):
        yield x, word
        if depth:
            for k in (x % 2, 2+x % 2):
                yield from tree(step(x, k), word+str(k), depth-1)
    x, word = -1, ''
    for _ in range(33):
        yield from tree(x, word, 6)
        k = 2+x % 2
        x, word = step(x, k), word+str(k)


def grade(word):
    return sum(map(int, word))


class Router:
    def __init__(self, path, low=False):
        self.low = low
        self.table = Path(path).read_bytes()
        if len(self.table) != 200*180*243*8:
            raise ValueError('expected the binary export of slots.cpp')
        self.grid_paths = self.signed_loops = 0

    def hit(self, x, y, p, b):
        # p=3**a. Avoid floating point and reductions of huge fractions.
        if b < 0 or y % 3 == 0:
            return False
        c = (y << (b+1)) - p*(2*x+1)
        if c <= 0:
            return False
        i = bisect_right(EDGE, (640*c)//p)-1
        j = bisect_right(EDGE, (320*c) >> (b+1))-1
        if not (0 <= i < 200 and 0 <= j < 180):
            return False
        at = ((180*i+j)*243 + y % 243)*8 + (x % 64)//8
        return bool(self.table[at] >> (x % 8) & 1)

    def decode(self, x, y, a, b):
        """Only decode the selected word. No backtracking above the base."""
        self.grid_paths += 1
        if self.low:
            return balanced(x, y, a, b)
        head, tail = [], []
        p = 3**a
        while True:
            c = (y << (b+1))-p*(2*x+1)
            if not self.hit(x, y, p, b):
                raise ValueError('unretained entry in grid word')
            if c <= 288:
                middle = base(a, b, c)
                if middle is None:
                    raise ValueError('missing base word')
                return ''.join(head)+middle+''.join(reversed(tail))
            for k in (x % 2, x % 2+2):
                z = step(x, k)
                if self.hit(z, y, p//POW[k], b-1):
                    head.append(str(k))
                    x = z
                    break
            else:
                for k, r in enumerate(POW):
                    z, rem = divmod(4*y+1-r, 2*r)
                    if not rem and self.hit(x, z, p//r, b-1):
                        y = z
                        tail.append(str(k))
                        break
                else:
                    raise ValueError('no next grid step')
            p //= POW[k]
            a -= k
            b -= 1

    def negative(self, a, b):
        """Construct the signed return supplied by Clocks.md."""
        self.signed_loops += 1
        pad = 0
        p = 3**a
        while a > 0 and (p//3)*NEG_DEN >= NEG_NUM << (b-1):
            a -= 1
            b -= 1
            p //= 3
            pad += 1
        for x, head in negative_prefixes():
            i, j = grade(head), len(head)
            if i > a or j > b:
                continue
            power = p // 3**i
            for d in range(min(255, b-j)+1):
                if self.hit(x, -(1 << d), power, b-j-d):
                    core = self.decode(x, -(1 << d), a-i, b-j-d)
                    return head+core+'0'*d+'1'*pad
        raise ValueError('no signed return in the clock cover')

    def materialize(self, seed):
        if seed is None:
            return ''
        if len(seed) == 2:
            return self.negative(*seed)
        first, x, y, a, b = seed
        return first+self.decode(x, y, a, b)

    def forward(self, x):
        """Get a reducing word, using at most one grid or loop seed."""
        m = ((x+1) & -(x+1)).bit_length()-1
        limit = 3*(x+1).bit_length()+333
        # Keep the freshest copy of a grade/endpoint pair. The initial
        # short tree is deliberately not pruned by the moving cutoff.
        front = {(0, x): (None, '')}
        start, a, p = 1, 0, 1
        if m >= 14:
            start = m
            front = {}
        for b in range(start, limit+1):
            while 300000*p <= 99999 << b:
                a += 1
                p *= 3
            cap = max(13, a+5) if b <= 13 else a+5
            now = {}
            for (i, w), (seed, tail) in front.items():
                if len(tail) >= (77 if seed is None else 64):
                    continue
                for k in (w % 2, 2+w % 2):
                    if i+k > cap:
                        continue
                    z = step(w, k)
                    key = i+k, z
                    if key not in now or len(now[key][1]) > len(tail)+1:
                        now[key] = seed, tail+str(k)
            if m >= 14 and b == m:
                e = 1 if 10*p >= 7 << b else 2
                i = a+e
                now[i, 3**i*((x+1) >> b)-1] = (i, b), ''
            if b >= 6:
                power = p
                for i in range(a, a+6):
                    floor = (power*(2*x+1)) >> (b+1)
                    for z in range(floor+1, floor+33):
                        if self.hit(x, z, power, b):
                            now[i, z] = ('', x, z, i, b), ''
                    if i == a and any(j <= a for j, _ in now):
                        break
                    power *= 3
            choice = min(now, default=(a+1, 0))
            if choice[0] <= a:
                seed, tail = now[choice]
                return self.materialize(seed)+tail
            front = now
        raise ValueError('forward bound exceeded')

    def to_one(self, x):
        pieces = []
        while x >= 1 << 26:
            word = self.forward(x)
            y = x
            for b, digit in enumerate(word, 1):
                y = step(y, int(digit))
                # The first slope crossing suffices. Stop sooner if
                # the actual value has already dropped enough.
                if y*200000 <= 199999*x:
                    break
            else:
                raise ValueError('slope witness did not reduce the start')
            pieces.append(word[:b])
            x = y
        tail = []
        while x != 1:
            if len(tail) >= 592:
                raise ValueError('finite endgame bound exceeded')
            tail.append(str(x % 2))
            x = step(x, x % 2)
        return ''.join(pieces+tail)

    def inverse_seeds(self, y, a, b0, power):
        # Use a small auxiliary lift before the grid residues stabilize.
        # The lift changes the source by exactly 2**b times an integer.
        Y = y
        if a < 5:
            Y += 243*(64+(-y*pow(243, -1, 64)) % 64)
        for e in range(7):
            b = b0+e
            offset = ((Y-y)//power) << b
            k = ((Y << (b+1))-power)//(2*power)
            for X in range(k, k-16, -1):
                x = X-offset
                if x > 0 and x % 3 and self.hit(X, Y, power, b):
                    yield (b, x, int(X % 2 == 0)), ('', X, Y, a, b)
            # For e<=5 there is at most one multiple of 64 with
            # 0 <= Q*y-x <= 1.74*Q. Its prefix may enter a smaller grid.
            if a >= 4 and e <= 5:
                x = ((y << b)//power) & ~63
                if x <= 0 or x % 3 == 0:
                    continue
                for word in PREFIXES:
                    i, j = grade(word), len(word)
                    if i > a or j > b:
                        continue
                    z = x
                    for digit in word:
                        z = step(z, int(digit))
                    if self.hit(z, y, power//3**i, b-j):
                        yield (b, x, 1), (word, z, y, a-i, b-j)
                        break

    def inverse(self, y):
        """Find z<y and a full forward word from z to y."""
        # One inverse transition is k doublings and one inverse U.
        # Tail tuples record k in inverse chronological traversal order.
        front = {(0, y, 0): (None, ())}
        power, b0 = 1, 0
        for a in range(1, 1436+34*y.bit_length()):
            power *= 3
            while 100000 << (b0+1) <= 99999*power:
                b0 += 1
            now = {}
            for (b, x, g), (seed, tail) in front.items():
                if len(tail) == 40:
                    continue
                k0 = x % 3-1
                for k in range(k0, b0+7-b, 2):
                    if k == 0 and not g:
                        continue
                    w = ((x << k)-1)//3
                    if w % 3 == 0:
                        continue
                    key = b+k, w, 2 if k else g-1
                    if key not in now or len(now[key][1]) > len(tail)+1:
                        now[key] = seed, tail+(k,)
            if not any(b <= b0 for b, _, _ in now):
                for key, seed in self.inverse_seeds(y, a, b0, power):
                    now[key] = seed, ()
                    if key[0] <= b0:
                        break
            best = min(now, default=(b0+1, y, 0))
            if best[0] <= b0:
                seed, tail = now[best]
                s = self.materialize(seed)
                for k in tail:
                    if k:
                        s = '1'+'0'*(k-1)+s
                    else:
                        s = str(int(s[0])+1)+s[1:]
                if best[1]*100000 > 99999*y:
                    raise ValueError('inverse contraction failed')
                return best[1], s
            front = now
        raise ValueError('inverse bound exceeded')

    def route(self, x, y):
        if x < 1 or y < 1 or y % 3 == 0:
            raise ValueError('need x, y positive and 3 not dividing y')
        if x == y:
            return ''
        left = self.to_one(x)
        right = []
        while y > 1:
            y, word = self.inverse(y)
            right.append(word)
        return left+''.join(reversed(right))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('table')
    parser.add_argument('x', type=int)
    parser.add_argument('y', type=int)
    parser.add_argument('--balanced', action='store_true',
                        help='search grid words with bounded prefix multipliers')
    args = parser.parse_args()
    solver = Router(args.table, low=args.balanced)
    word = solver.route(args.x, args.y)
    counts = audit(args.x, args.y, word)
    print(word)
    print(counts, 'grid words', solver.grid_paths,
          'signed returns', solver.signed_loops, file=sys.stderr)


if __name__ == '__main__':
    main()
