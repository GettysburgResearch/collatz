"""Check the exact positive run alternatives and the three possible launches."""
from check_bounded_interval import require


def shortcut(n):
    return n // 2 if n % 2 == 0 else (3*n + 1) // 2


def advance(n, k):
    for _ in range(k):
        n = shortcut(n)
    return n


def run(z):
    v = z + 1
    m = (v & -v).bit_length() - 1
    a = v >> m
    end = 3**m * a
    return m, a, end


def check():
    mers, recentered = 0, 0
    for z in range(3, 20001, 2):
        m, a, end = run(z)
        require(advance(z, m) == end - 1, "odd run")
        if end % 4 == 1:
            require(advance(z, m+2) == advance((z-1)//2, m+1), "lower comparison")
        else:
            require(advance(z, m+2) == advance(2*z+1, m+3), "upper comparison")
            require(advance(z,m+1) == (end-1)//2 and ((end-1)//2) % 6 == 1,
                    "actual singleton landing")
        if z % 3 == 0 and z > 15 and (z//3) % 3:
            u = z // 3
            if end % 4 == 3:
                if m == 1:
                    first = (9*u+1)//4
                    require(first == advance(z,2), "first short run")
                    m1, a1, end1 = run(first)
                    if m1 >= 2:
                        require(a1 < u, "second cofactor")
                    elif end1 % 4 == 3:
                        second = (27*u+7)//16
                        require(second == advance(first,2) and second < 2*u-1,
                                "two short runs")
                else:
                    require(a < u, "first long run")
                mers += 1
            if z % 4 == 3:
                s = (z-1)//2
                require(s < 2*u-1 and (s+1)//2 < u, "recentered core")
                recentered += 1
    return mers, recentered


if __name__ == "__main__":
    print("ordinary direct and recentered arithmetic controls", check())
