"""Exact last-failure enumeration for First.md and Ghost.md."""

from dataclasses import dataclass


def require(condition):
    if not condition:
        raise ValueError("signed potential check failed")


@dataclass
class Potential:
    d: int  # odd denominator
    a: int  # grade is a * length - b * multiplications
    b: int
    bound: int
    limit: int
    anchors: dict

    def step(self, x):
        return (3*x - self.d)//2 if x % 2 else x//2

    def edit(self, x):
        return self.step(9*x - 4*self.d)

    def signature(self, x):
        """Return (anchor, grade) or certify an exit or a disjoint cycle."""
        seen = set()
        grade = 0
        while x > self.d and x not in seen:
            if x in self.anchors:
                return x, grade + self.anchors[x]
            require(len(seen) < 5000)
            seen.add(x)
            grade += self.a - self.b*(x % 2)
            x = self.step(x)
        return None

    def check(self, expected):
        d, a, b, bound, limit = self.d, self.a, self.b, self.bound, self.limit
        require(0 < a < b and 0 < d < bound < limit)
        require(d % 2 and d % 3)
        require((3*limit - d)**a >= (limit**a << b))
        for c, w in self.anchors.items():
            require(c > d and w >= 0 and max(bound, c)**a <= bound**a << w)
            # Next hit of any anchor must be a return with zero grade change.
            require(self.signature(self.step(c)) == (c, w - a + b*(c % 2)))

        # a*i - b*j = 1, so one solution at grade difference t is (t*i,t*j).
        i = pow(a, -1, b)
        j = (a*i - 1)//b
        unit = pow(2, i, d)*pow(3, -j, d) % d
        twist = pow(2, b, d)*pow(3, -a, d) % d
        require(pow(twist, 2, d) == 1)

        # At a last failing odd edge w(x) = k and w(Sx) = t = k+b-a ≥ 0.
        candidates = set()
        t = 0
        while (bound**a << t) < (limit**a << (b-a)):
            k = t + a - b
            for c, w in self.anchors.items():
                for factor in {1, twist}:
                    r = c * pow(unit, k-w, d) * factor % d
                    for x in range(r, limit+1, d):
                        if x <= d or x % 2 == 0:
                            continue
                        if (max(bound, x)**a << (b-a)) <= bound**a << t:
                            continue
                        if max(bound, self.step(x))**a > bound**a << t:
                            continue
                        candidates.add((x, k))
            t += 1
        require(len(candidates) == expected)
        for x, _ in candidates:
            require(self.signature(x) is None)
        print("Last-failure candidates excluded", len(candidates))
