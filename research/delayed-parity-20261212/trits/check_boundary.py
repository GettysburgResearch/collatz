"""Exact compatible layers on finite Gram forms with a fixed terminal depth."""

from fractions import Fraction

from check_gram import gram, inner, pull, push, require, sub


def multiple(c, f):
    return [c * x for x in f]


def lifted(f, l):
    return [f[i % len(f)] for i in range(3**l)]


def test():
    projections = extensions = 0
    total_depth = 4
    for terminal in range(1, total_depth + 1):
        for l in range(1, terminal + 1):
            m = 3**(l-1)
            f = [((x + l) ** 2 % 11) - 5 for x in range(m)]
            f = f + multiple(-1, f) + [0] * m

            def gram_at(i, v):
                return gram(terminal - i, v)

            for sign in (-1, 1):
                layers = {l: gram_at(l, f)}
                energy = inner(f, layers[l])
                for j in range(l - 1, 0, -1):
                    layers[j] = multiple(sign, pull(layers[j + 1]))
                g = f
                for j in range(l + 1, terminal + 1):
                    g = multiple(sign, push(g))
                    layers[j] = gram_at(j, g)
                    require(pull(layers[j]) == multiple(sign, layers[j - 1]))
                    require(inner(g, layers[j]) == energy)
                    extensions += 1

                h = [sum(row) for row in zip(*(lifted(v, terminal)
                                                for v in layers.values()))]
                require(sum(h) == 0)
                require(inner(h, h) == sum(inner(v, v) for v in layers.values()))
                require(inner(h, lifted(f, terminal)) == energy)
                c = pull(layers[1])[0]
                low_h = sub(h, layers[terminal])
                target = [sign * t + c for t in low_h[:3**(terminal-1)]]
                require(pull(h) == target)
                projections += len(target)
    return projections, extensions


def spikes():
    count = 0
    for j in range(1, 8):
        for low in range(j):
            selected = [k + (2 * k % (3**(j - low))) * 3**low
                        for k in range(0, 3**low, 2)]
            f = [0] * 3**j
            for k in selected:
                f[k] = 1
            q = 3**(j - low)
            proj = [Fraction(sum(f[k::3**low]), q) for k in range(3**low)]
            require(inner(proj, proj) == inner(f, f) / q)
            count += 1
    return count


if __name__ == "__main__":
    projections, extensions = test()
    print(f"trit boundary: {projections} projected entries,"
          f" {extensions} extensions, {spikes()} sparse projections")
