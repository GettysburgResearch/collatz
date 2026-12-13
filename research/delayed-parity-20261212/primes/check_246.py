"""Integer certificate for SHARP. No conjectural prime counts are used."""

from itertools import accumulate, product
from math import comb, factorial


def require(ok):
    if not ok:
        raise ArithmeticError("failed finite variational check")


# Values on the integer cells are obtained by linear interpolation of
# these knots followed by rounding towards minus infinity.
P_KNOTS = [*range(0, 904, 20), *range(904, 1004, 3), *range(1004, 1036, 10), 1035]
G_KNOTS = [
    *range(25), *range(25, 50, 2), *range(50, 100, 4), *range(100, 190, 8),
    *range(190, 350, 14), *range(350, 640, 20), 639,
]

P0 = [
    0, 0, 0, 0, -40, -48, -53, 5045, 6042, 7023,
    8078, 9133, 10165, 11185, 12207, 13238, 14279, 15323, 16348, 17356,
    18346, 19285, 20165, 21010, 21827, 22617, 23378, 24106, 24796, 25443,
    26041, 26582, 27057, 27457, 27774, 27999, 28127, 28169, 28114, 27952,
    27679, 27288, 26772, 26125, 25337, 24394, 24185, 24024, 23858, 23688,
    23513, 23334, 23150, 22962, 22768, 22569, 22364, 22154, 21937, 21714,
    21484, 21247, 21002, 20748, 20484, 20208, 19710, 18517, 17595, 16805,
    16100, 15459, 14870, 14323, 13812, 13333, 12880, 12452, 12046, 11659,
    11534, 10379, 9369, 8471, 8387,
]
G0 = [
    135502, 112112, 95660, 83454, 74035, 66546, 60447, 55383, 51112, 47460,
    44301, 41542, 39111, 36953, 35024, 33289, 31721, 30296, 28996, 27805,
    26710, 25699, 24764, 23895, 23087, 22333, 20966, 19760, 18689, 17730,
    16868, 16087, 15378, 14730, 14136, 13590, 13085, 12618, 12398, 11589,
    10883, 10261, 9709, 9216, 8773, 8372, 8008, 7676, 7372, 7092,
    6834, 6713, 6269, 5884, 5547, 5249, 4983, 4746, 4532, 4338,
    4162, 4001, 3853, 3818, 3592, 3394, 3219, 3064, 2926, 2801,
    2689, 2587, 2494, 2408, 2330, 2298, 2200, 2112, 2033, 1961,
    1896, 1836, 1781, 1731, 1684, 1642, 1602, 1565, 1531, 1499,
    1485,
]
P1 = [
    0, 0, 0, 0, -329, -358, -366, -1170, -1398, -1642,
    -1919, -2216, -2526, -2850, -3190, -3548, -3924, -4317, -4720, -5130,
    -5549, -5973, -6390, -6808, -7229, -7653, -8079, -8504, -8925, -9340,
    -9744, -10132, -10498, -10833, -11131, -11381, -11579, -11735, -11838, -11881,
    -11858, -11762, -11588, -11331, -10983, -10534, -10430, -10350, -10266, -10180,
    -10091, -9999, -9904, -9805, -9704, -9599, -9490, -9378, -9262, -9142,
    -9018, -8890, -8757, -8619, -8477, -8329, -8137, -7810, -7472, -7117,
    -6758, -6400, -6050, -5708, -5375, -5052, -4739, -4435, -4140, -3853,
    -3759, -2867, -2047, -1286, -1213,
]
G1 = [
    141845, 117245, 99682, 86544, 76360, 68247, 61637, 56153, 51533, 47591,
    44189, 41225, 38620, 36313, 34258, 32415, 30753, 29248, 27879, 26628,
    25480, 24425, 23450, 22548, 21711, 20931, 19524, 18289, 17197, 16224,
    15353, 14568, 13857, 13211, 12621, 12080, 11583, 11124, 10907, 10118,
    9434, 8835, 8306, 7836, 7416, 7038, 6696, 6386, 6103, 5844,
    5606, 5495, 5089, 4739, 4434, 4167, 3931, 3720, 3531, 3361,
    3207, 3068, 2940, 2910, 2715, 2546, 2398, 2267, 2151, 2047,
    1953, 1869, 1792, 1722, 1658, 1632, 1552, 1481, 1417, 1360,
    1307, 1260, 1216, 1176, 1140, 1106, 1074, 1045, 1018, 993,
    983,
]

TUPLE = (
    0, 4, 6, 16, 30, 34, 36, 46, 48, 58, 60, 64, 66, 70, 84, 88, 90, 94, 100,
    106, 108, 114, 118, 126, 130, 136, 144, 148, 150, 156, 160, 168, 174, 178,
    184, 190, 196, 198, 204, 210, 214, 216, 220, 226, 228, 234, 238, 240, 244, 246,
)


def interpolate(xs, ys):
    require(len(xs) == len(ys) and xs[0] == 0 and xs == sorted(set(xs)))
    out = []
    for a, b, p, q in zip(xs, xs[1:], ys, ys[1:]):
        out.extend((p * (b - i) + q * (i - a)) // (b - a) for i in range(a, b))
    return [*out, ys[-1]]


def multiply(a, b, n):
    out = [0] * n
    for i, v in enumerate(a):
        if v:
            for j in range(min(n - i, len(b))):
                out[i + j] += v * b[j]
    return out


def power(a, r, n):
    """Truncated polynomial power from A (A^r)' = r A' A^r."""
    if r == 0:
        return [1] + [0] * (n - 1)
    require(a[0] > 0 and n >= 1)
    out = [a[0] ** r]
    terms = [(j, (r + 1) * j, t) for j, t in enumerate(a) if j and t]
    for i in range(1, n):
        value = 0
        for j, h, t in terms:
            if j > i:
                break
            value += (h - i) * t * out[i - j]
        z, rem = divmod(value, i * a[0])
        require(rem == 0)
        out.append(z)
    return out


def moments(a, r, n):
    """At index j return sum over i < j of a[i] times (j-i)^r."""
    # Eulerian numerator of sum_{i>=1} i^r X^i, including r=0.
    h = [0, 1]
    for l in range(2, r + 1):
        h = [0] + [
            j * (h[j] if j < l else 0) + (l + 1 - j) * h[j - 1]
            for j in range(1, l + 1)
        ]
    out = multiply(h, a, n)
    for _ in range(r + 1):
        out = list(accumulate(out))
    return out


def inner(p, g, u, cutoff):
    """Values of the piecewise linear marginal on the integer grid."""
    extended = p + [0] * (cutoff + 1)
    return [
        sum(g[i] * extended[j + i] for i in range(cutoff))
        for j in range(u + 1)
    ]


def integral(k, a, u, q, w):
    """Integrate q times w against the convolution on the other k-1 arms."""
    base = moments(a, k - 1, u + 1)
    first = moments(a, k, u + 1)
    second = moments(a, k + 1, u + 1)
    value = k * (k + 1) * q[u] * w[u] * base[u]
    for j in range(1, u + 1):
        left_q, left_w = q[j] - q[j - 1], w[j] - w[j - 1]
        right_q = q[j + 1] - q[j] if j < u else 0
        right_w = w[j + 1] - w[j] if j < u else 0
        jump = q[j] * (right_w - left_w) + w[j] * (right_q - left_q)
        curvature = left_q * left_w - right_q * right_w
        value += (k + 1) * jump * first[j] + 2 * curvature * second[j]
    return value


def differences(values):
    return [b - a for a, b in zip([0] + values, values + [0])]


def pair(k, v, u, b, c, p, g, r, h):
    t = [x * y for x, y in zip(g, h)]
    a = differences(t[:c])
    large = [0] * c + differences(t[c:])
    all_k = a + [0] * (b - c)
    all_k = [x + k * y for x, y in zip(all_k, large)]
    common = power(a, k - 2, v)
    none = multiply(a, common, v)
    one = [(k - 1) * x for x in multiply(large, common, v)]
    den = moments(multiply(all_k, none, v), k, v + 1)
    I = sum(p[j] * r[j] * (den[j + 1] - den[j]) for j in range(v))
    J = integral(k, none, u, inner(p, g, u, b), inner(r, h, u, b))
    J += integral(k, one, u, inner(p, g, u, c), inner(r, h, u, c))
    return I, J


def loss(k, u, b, c, z, p, g):
    """Upper bound for the omitted subset-sum configurations, one product."""
    sq = [x * x for x in g]
    a = differences(sq[:c])
    tail = list(accumulate(sq[::-1]))[::-1] + [0]
    q0, q1 = inner(p, g, u, b), inner(p, g, u, c)
    max_sq = [max(x * x, y * y) for x, y in zip(q0, q1)]
    max_sq = list(accumulate(max_sq[::-1], max))[::-1]
    total = 0
    for q in range(2, k):
        r = k - 1 - q
        end = min((u + q) // (q + 1), c - z)
        counts = moments(power(a, r, end), r, end + 1)
        subtotal = 0
        for s in range(end):
            length = (u - (q + 1) * s - q * z + 2 * q) // (2 * q + 1)
            if length <= 0:
                break
            require(counts[s + 1] >= counts[s] >= 0)
            if q == 2:
                weight = 0
                for j in range(s + z, c):
                    lo = max(j, (2 * u + z - s - 3 * j - 4) // 2)
                    hi = min(b, u - s - j)
                    if lo < hi:
                        weight += 2 * sq[j] * (tail[lo] - tail[hi])
            else:
                weight = tail[s + z] ** q
            subtotal += (counts[s + 1] - counts[s]) * weight * max_sq[u - length]
        total += subtotal * comb(k - 1, q) * (factorial(k + 1) // factorial(r))
    return total


def small_checks():
    """Compare the recurrence and the integration with direct finite sums."""
    for r in range(12):
        a = [4, -3, 2, -3]
        direct = [1] + [0] * 19
        for _ in range(r):
            direct = multiply(a, direct, len(direct))
        require(power(a, r, len(direct)) == direct)
        require(
            moments(direct, r, 20)
            == [sum(direct[i] * (j - i) ** r for i in range(j)) for j in range(20)]
        )
    k, u, v, b, c = 4, 5, 8, 4, 2
    p, g = [1, -4, 2, 5, 7, 2, -1, 3], [2, 3, 4, 1]
    r, h = [4, 2, 7, -1, 2, -3, 5, 1], [1, 3, 2, 5]
    I, J = pair(k, v, u, b, c, p, g, r, h)
    # Direct box decomposition, integrating with the volume of a clipped
    # unit cube for I and the density of the sum of k-1 uniforms for J.
    check_i, check_j = 0, 0
    for t in product(range(b), repeat=k):
        if sum(i >= c for i in t) > 1:
            continue
        weight = 1
        for i in t:
            weight *= g[i] * h[i]
        for j in range(sum(t), v):
            volume = sum(
                (-1) ** l * comb(k, l)
                * (max(0, j + 1 - sum(t) - l) ** k - max(0, j - sum(t) - l) ** k)
                for l in range(k + 1)
            )
            check_i += p[j] * r[j] * volume * weight
    for t in product(range(b), repeat=k - 1):
        large = sum(i >= c for i in t)
        if large > 1:
            continue
        weight = 1
        for i in t:
            weight *= g[i] * h[i]
        left = inner(p, g, u, b if not large else c)
        right = inner(r, h, u, b if not large else c)
        for j in range(sum(t), u):
            for l in range(min(k - 1, j - sum(t)) + 1):
                m = j - sum(t) - l
                a1, b1 = left[j], left[j + 1] - left[j]
                a2, b2 = right[j], right[j + 1] - right[j]
                coeff = (a1 * a2, a1 * b2 + a2 * b1, b1 * b2)
                for i in range(k - 1):
                    factor = weight * (-1) ** l * comb(k - 1, l) * comb(k - 2, i)
                    factor *= m ** (k - 2 - i) * k * (k - 1) * (k + 1)
                    for order, value in enumerate(coeff):
                        check_j += factor * value // (1 + i + order)
    require((I, J) == (check_i, check_j))


def witness():
    k, n, e, b, z = 50, 1000, 36, 640, 2
    u, v = n - e, n + e
    c = u - b
    require(c > 0 and c <= b and 3 * b <= 2 * n)
    require(len(set(TUPLE)) == k and max(TUPLE) - min(TUPLE) == 246)
    for modulus in range(2, k + 1):
        require(len({t % modulus for t in TUPLE}) < modulus)
    data = [
        (interpolate(P_KNOTS, py), interpolate(G_KNOTS, gy))
        for py, gy in ((P0, G0), (P1, G1))
    ]
    denominator, numerator, omitted = 0, 0, 0
    for i, (p, g) in enumerate(data):
        require(len(p) == v and len(g) == b and min(g) > 0)
        for j, (r, h) in enumerate(data[: i + 1]):
            I, J = pair(k, v, u, b, c, p, g, r, h)
            factor = 1 if i == j else 2
            denominator += factor * (k + 1) * n * I
            numerator += factor * k * J
        omitted += 2 * k * loss(k, u, b, c, z, p, g)
    require(denominator > 0 and 0 <= omitted < numerator)
    require((numerator - omitted) * n > (4 * n + z) * denominator)
    return tuple(
        10**9 * x // denominator for x in (numerator, omitted, numerator - omitted)
    )


if __name__ == "__main__":
    small_checks()
    print("independent small box integrals agree")
    print("raw ratio, loss bound and lower bound in billionths", witness())
