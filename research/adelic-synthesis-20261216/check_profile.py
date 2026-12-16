"""Small exact controls for PROFILE sections 1-3 and CYCLE section 1."""
from itertools import combinations, product
from random import Random
from math import gcd
from check_synthesis import det, vp, require


def smith_layers(matrix, p):
    # Elementary divisors independently via gcds of all nonempty square minors.
    n = len(matrix)
    last = 0
    orders = []
    for k in range(1, n+1):
        squares = list(combinations(range(n), k))
        g = gcd(*(det([[matrix[i][j] for j in cols] for i in rows])
                  for rows in squares for cols in squares))
        order = vp(g, p)
        orders.append(order-last)
        last = order
    require(orders == sorted(orders))
    require(sum(orders) == vp(det(matrix), p))
    return orders


def check_profile(rng):
    count = 0
    for p in (2, 3, 5, 7):
        for n in range(2, 5):
            for _ in range(18):
                def positive():
                    return rng.randint(1, 13)
                # Different retained components at different precisions.
                while True:
                    u = [[positive() for _ in range(n)] for _ in range(n)]
                    v = [[positive() for _ in range(n)] for _ in range(n)]
                    if det(u)*det(v):
                        break
                e = [rng.randrange(6) for _ in range(n)]
                m = [[sum(u[i][h]*p**e[h]*v[h][j] for h in range(n))
                      for j in range(n)] for i in range(n)]
                orders = smith_layers(m, p)
                lower = 0
                for a in range(1, 7):
                    # Also permit missing whole columns at each new depth.
                    cols = [j for j in range(n) if rng.random() < .87]
                    active = [h for h in range(n)
                              if any(p**e[h]*v[h][j] % p**a for j in cols)]
                    capacity = len(active) + n-len(cols)
                    require(sum(s < a for s in orders) <= capacity)
                    lower += max(0, n-capacity)
                    count += 1
                require(lower <= vp(det(m), p))
    return count


def check_column_selection(rng):
    count = 0
    for n in (2, 3, 4):
        for _ in range(40):
            # A signed third-leg difference applied to actual time-sum rows.
            x = [rng.randint(1, 20)]
            for _ in range(4*n):
                y = x[-1]
                x.append((3*y+1)//2 if y % 2 else y//2)
            k = [rng.randrange(n+1) for _ in range(n)]
            def square(shifts):
                return [[x[2*i+k[j]+shifts[j]] for j in range(n)]
                        for i in range(n)]
            differences = [[x[2*i+k[j]+1]-x[2*i+k[j]]
                            for j in range(n)] for i in range(n)]
            d = det(differences)
            values = []
            for shifts in product(range(2), repeat=n):
                z = det(square(shifts))
                if z:
                    require(len({k[j]+shifts[j] for j in range(n)}) == n)
                values.append((-1)**(n-sum(shifts))*z)
            require(d == sum(values))
            if d:
                require(any(values))
                count += 1
    require(count > 0)
    return count


def check_rectangle():
    count = 0
    for a,b,c in product(range(1, 31), repeat=3):
        d = b+c-a
        if d <= 0 or len({a,b,c,d}) < 4:
            continue
        # If the additive identity survives the shortcut, all bits agree.
        y = [(3*x+1)//2 if x % 2 else x//2 for x in (a,b,c,d)]
        if y[0]+y[3] == y[1]+y[2]:
            require(len({x % 2 for x in (a,b,c,d)}) == 1)
            count += 1
    return count


if __name__ == "__main__":
    rng = Random(24416)
    print("Smith layers tested", check_profile(rng))
    print("nonzero derived minors", check_column_selection(rng))
    print("surviving positive rectangles", check_rectangle())
