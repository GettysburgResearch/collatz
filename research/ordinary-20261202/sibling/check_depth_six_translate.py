"""Physical replay for the exact depth-six crossing and its signed lift."""


def require(condition, message):
    if not condition:
        raise ValueError(message)


def trace(x, steps):
    odd = 0
    for _ in range(steps):
        if x % 2:
            odd += 1
            x = (3 * x + 1) // 2
        else:
            x //= 2
    return x, odd


def check():
    require(trace(-9, 5) == (-7, 3), "minus-nine pilot")
    require(trace(-5, 7) == (-7, 5), "minus-five pilot")
    require(trace(-53, 12) == (-1, 4), "minus-fifty-three pilot")
    for t in range(1000):
        b = 8 * t + 7
        require(trace(27 * b, 3)[0] == trace(4 * b - 1, 5)[0] == 81 * t + 71,
                "first positive merger")
        b = 32 * t + 31
        require(trace(9 * b, 5)[0] == trace(4 * b - 1, 7)[0], "second positive merger")
    print("2,000 positive depth-six mergers")
    for j in range(4, 15):
        power = 3**j
        v0 = 187 * pow(power, -1, 256) % 256
        for i in range(45):
            v = v0 + 256 * i
            if v % 3 == 0:
                continue
            r = power * v
            b = (r + 5) // 64
            d = (r // 27 - 1) // 32
            require(r == 64 * b - 5 and b % 4 == 3, "exact depth")
            require(r == 864 * d + 27 and d % 8 == 7 and d > 0, "smaller base")
            require(trace(9 * d, 1)[0] == b and 4 * b - 1 == 54 * d + 1, "actual labels")
            if 4 <= j <= 6:
                require(d < v, "first three exponents")
            if j == 4:
                require(18 * d + 1 < 2 * v - 1 and 3 * b < 4 * v, "first exponent")
    print("selected exponent arithmetic and physical smaller-base labels")
    for e in range(11, 170):
        for c in range(1, 36, 2):
            d = (1 << e) * c - 1
            require(trace(54 * d + 1, e + 1) == (3**(e - 4) * c - 1, e - 7),
                    "growing positive lift")
    print("2,862 positive continuations of the minus-fifty-three pilot")


if __name__ == "__main__":
    check()
