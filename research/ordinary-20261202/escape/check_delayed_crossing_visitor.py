"""Check the exact one-step change and the simultaneous delayed progressions."""
from fractions import Fraction
import importlib.util
from pathlib import Path


def require(condition, name):
    if not condition:
        raise ArithmeticError(name)


def endpoint(value, steps):
    odds = 0
    for _ in range(steps):
        odd = value % 2
        odds += odd
        value = (3 * value + 1) // 2 if odd else value // 2
    return value, odds


def suffix(value, steps):
    count = offset = 0
    for i in range(steps):
        if value % 2:
            value = (3 * value + 1) // 2
            offset *= 3
            count += 1
        else:
            value //= 2
            offset += 2**i
    return count, offset


def all_shifts(count, offset, steps):
    # Reverse the offset recursion independently of the forward word calculation.
    def visit(remaining, residual):
        if not remaining:
            return {0} if residual == 0 else set()
        possible = set()
        if residual % 3 == 0:
            possible.update(a + 1 for a in visit(remaining - 1, residual // 3))
        if residual >= 2 ** (remaining - 1):
            possible.update(visit(remaining - 1, residual - 2 ** (remaining - 1)))
        return possible
    return {count - a for a in visit(steps, offset)}


def unit_exponent(u, depth):
    # Find k with 2^(k-1) u = 1 mod 3^depth, lifting a single ternary digit.
    k = 1 if u % 3 == 1 else 2
    period = 2
    for j in range(2, depth + 1):
        modulus = 3**j
        k = next(k + d * period for d in range(3)
                 if pow(2, k + d * period - 1, modulus) * u % modulus == 1)
        period *= 3
    return k, period


def select_exponent(k0, binary_period, u, e):
    ternary_k, ternary_period = unit_exponent(u, e)
    require((ternary_k - k0) % 2 == 0, "compatible parity")
    odd_period = ternary_period // 2
    lift = (ternary_k - k0) // 2 * pow(binary_period // 2, -1, odd_period)
    return k0 + binary_period * (lift % odd_period), binary_period * odd_period


def check_fixed_jump():
    for k in (323, 835, 1347):
        crest = 3**k - 1
        for step, count, offset, shifts in [(10, 2, 1037, {0, 1}),
                                             (11, 3, 3111, {-2, -1, 0, 1})]:
            require(suffix(crest, step) == (count, offset), "physical offset")
            require(all_shifts(count, offset, step) == shifts, "complete shifts")
        x = 2**k - 1
        require(endpoint(x, k + 11) == endpoint(2 ** (k - 2) - 1, k + 9),
                "quarter-sized physical visitor")
        require(3**k - 1 > (2 * (2 * x + 1) << 11), "native height floor")
    for e in range(2, 65):
        k, period = select_exponent(323, 512, 1, e)
        require(pow(2, k - 1, 3**e) == 1, "fixed jump positive center")
        require(k % 512 == 323 and period == 512 * 3 ** (e - 1), "jump CRT")


def check_physical_inverse(k, h, e):
    # Every positive visitor with z <= x has r <= E + 3 log_(3/2)(2) < E+6.
    x = 2**k - 1
    dest, native_count = endpoint(x, k + h)
    odd_cap = native_count + e
    even_cap = e + 5
    todo = [(dest, 0, 0)]
    visits = 0
    while todo:
        value, odd_count, even_count = todo.pop()
        visits += 1
        require(value >= x, "smaller physical inverse")
        if even_count < even_cap:
            todo.append((2 * value, odd_count, even_count + 1))
        if odd_count < odd_cap and value % 3 == 2:
            todo.append(((2 * value - 1) // 3, odd_count + 1, even_count))
    return visits


def check_delayed_progressions():
    source = Path(__file__).resolve().parents[1] / "sibling" / "force_delayed_sibling.py"
    spec = importlib.util.spec_from_file_location("forced_recovery", source)
    compiler = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(compiler)
    classes = 0
    for u in (1, 11, 13, 23, 25, 35, 37, 47):
        for h in range(5, 22):
            delta = 3 if u % 8 in (1, 3) else 1
            center = 5 if delta == 3 else 1
            if center == 5:
                k0, binary_period, seed, length = compiler.exponent_class(h, u)
            else:
                seed, length = compiler.compile_odd_seed(h - 1)
                precision = h + length
                binary_period = 1 << (precision - 2)
                target = ((seed << h) - 1) * pow(u, -1, 1 << precision)
                k0 = 0 if target % 8 == 1 else 1
                for i in range(3, precision):
                    if pow(3, k0, 1 << (i + 1)) != target % (1 << (i + 1)):
                        k0 += 1 << (i - 2)
            k, period = select_exponent(k0, binary_period, u, h)
            modulus = 1 << (h + length)
            k += period
            residue = pow(3, k, modulus) * u % modulus
            require((residue + center) % modulus == (seed << h), "exact delayed phase")
            require(pow(2, k - 1, 3**h) * u % 3**h == 1, "positive reference")
            upper, upper_odds = endpoint(3 ** (h - delta) * seed - 1, length)
            lower, lower_odds = endpoint(seed, length)
            require(upper == lower and lower_odds - upper_odds == h - delta,
                    "ordinary recovery slope and endpoint")
            shifted_crest = (seed << h) - center
            actual_upper, _ = endpoint(shifted_crest - 1, h)
            # Raise the odd seed by 0, 2^L or 2^(L+1) to obtain a multiple of three.
            lifted_seed = seed
            while ((lifted_seed << h) - center) % 3:
                lifted_seed += 1 << length
            lifted_crest = (lifted_seed << h) - center
            actual_lower, _ = endpoint(lifted_crest // 3 - 1, h)
            require(actual_upper == 3 ** (h - delta) * seed - 1
                    and actual_lower == lifted_seed, "two actual center trajectories")
            classes += 1
    return classes


def main():
    require(3**7 > 2**11, "log_(3/2) 2 < 7/4")
    require(3 * (Fraction(7, 4) + Fraction(7, 4) ** 2) < 15, "cut slack")
    check_fixed_jump()
    checks = sum(check_physical_inverse(k, h, e) for k, h, e
                 in [(31, 4, 2), (43, 7, 2), (55, 4, 3), (67, 5, 2)])
    print("finite ordinary inverse nodes", checks)
    print("joint binary and ternary growing-delay classes", check_delayed_progressions())
    print("post-crest shifts at dates 10 and 11", [0, 1], [-2, -1, 0, 1])


if __name__ == "__main__":
    main()
