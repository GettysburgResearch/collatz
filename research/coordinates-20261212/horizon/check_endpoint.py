"""Bounded exact arithmetic tests for Endpoint.lean and ENDPOINT.md."""

from fractions import Fraction as Q


def check(n: int, N: int) -> None:
    states = [n]
    for _ in range(N):
        x = states[-1]
        states.append((3 * x + 1) // 2 if x % 2 else x // 2)
    word = "".join(str(x % 2) for x in states[:-1])
    runs = word.split("0")
    r = len(runs) - 1
    H = r + sum(min(len(bits), r - i) for i, bits in enumerate(runs))
    if 2 * H > r * (r + 3):
        raise ArithmeticError(("H", n, N))
    a = bill = 0
    errors = []
    evens = r
    distances = Q(0)
    for t, x in enumerate(states):
        phase = Q(2, 3) ** (N - t) * (states[-1] + 1)
        e = phase - Q(x + 1, 3**evens)
        errors.append(e)
        if e < 0:
            raise ArithmeticError(("negative", n, N, t))
        distances += abs(phase - round(phase))
        charged = t < N and (x % 2 == 0 or a < evens)
        if not charged and (x + 1) % 3**evens:
            raise ArithmeticError(("divisibility", n, N, t))
        bill += charged
        if x % 2:
            a += 1
        else:
            a = 0
            evens -= 1
    if bill != H or distances > Q(H + 3, 2):
        raise ArithmeticError(("cost", n, N))
    if 2 * sum(errors) + 4 * errors[0] + Q(3, 3**r) != 3:
        raise ArithmeticError(("balance", n, N))


if __name__ == "__main__":
    count = 0
    for horizon in range(13):
        for n in range(1, (1 << horizon) + 1):
            check(n, horizon)
            count += 1
    for n in (1, 2, 3, 27, 871, 2**139, 2**149 - 1, 3**151 - 1):
        check(n, 256)
        count += 1
    print(f"checked {count} source/horizon pairs with exact fractions")
