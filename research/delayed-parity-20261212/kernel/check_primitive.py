"""Integer checks of the primitive shell projection and endpoint telescoping."""
from fractions import Fraction


def sign(x, n):
    for _ in range(n):
        x = x // 2 if x % 2 == 0 else (3*x+1) // 2
    return 2*(x % 2)-1


def require(condition):
    if not condition:
        raise AssertionError("primitive projection control failed")


def shell():
    modes = endpoints = 0
    for n in range(1, 10):
        period = 2**(n+1)
        values = [sign(x, n) for x in range(period)]
        for k in range(n+1):
            num = pow(3**k, -1, period)
            den = pow(3**(k+1), -1, period)
            # Triple-resolution grid. The derivative measure of the
            # scaled second primitive has three equally weighted copies.
            mass = []
            for x in range(3*period):
                v = 3*values[(x//3)*num % period] if x % 3 == 0 else 0
                mass.append(v-values[x*den % period])
            for x in range(period):
                # Averaging over the three shifts removes all modes
                # except multiples of three. Here that average is zero.
                require(sum(mass[x::period]) == 0)
                modes += 1
            for x in range(3*period//2):
                require(mass[x]+mass[x+3*period//2] == 0)
                modes += 1
            running = 0
            for x in range(1, 3*period+1):
                running += mass[x % (3*period)]
                if x <= period and x % 3 == 0:
                    first = sum(values[y*num % period] for y in range(1, x//3+1))
                    second = sum(values[y*den % period] for y in range(1, x+1))
                    require(Fraction(running, x) ==
                            Fraction(first, x//3)-Fraction(second, x))
                    endpoints += 1
            require(running == 0)
    return modes, endpoints


if __name__ == "__main__":
    modes, endpoints = shell()
    print(dict(exact_period_checks=modes, exact_endpoint_checks=endpoints))
