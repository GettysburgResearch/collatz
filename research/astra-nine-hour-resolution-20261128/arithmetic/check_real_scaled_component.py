"""Replay finite positive copies of the real-scaled component with exact fractions."""

from fractions import Fraction
import json


def valuation_two(n):
    return (n & -n).bit_length() - 1


def odd_step(n):
    numerator = 3 * n + 1
    exponent = valuation_two(numerator)
    return exponent, numerator >> exponent


def positive_anchor(k, ternary_parameter):
    modulus = 3 ** (2 * k + 1)
    expected = (-1 + 3 ** (k + 1) * pow(2 ** (k + 1), -1, modulus)
                * ternary_parameter) % modulus
    exponent = 0
    value = 1
    while value != expected:
        value = 2 * value % modulus
        exponent += 1
        assert exponent <= 2 * 3 ** (2 * k)
    assert exponent % 2 == 1
    exponent += 2 * 3 ** (2 * k)
    final_gap = exponent + 1
    end = ((1 << final_gap) - 1) // 3
    anchor = Fraction(2, 3) ** k * (end + 1)
    assert anchor.denominator == 1
    p = anchor.numerator
    assert valuation_two(p) == k + 1
    assert (p - ternary_parameter) % 3 ** k == 0
    return p, final_gap, end


def vertices(ternary_parameter):
    roots = {(Fraction(1), Fraction(3, 2) ** i) for i in range(3)}
    graph = set(roots)
    frontier = roots
    edges = set()
    for _ in range(3):
        next_frontier = set()
        for q, r in frontier:
            for gap in range(1, 7):
                prior_q = ((1 << gap) * q + 1) / 3
                prior_r = r * (1 << gap) / 3
                coord = -prior_q + ternary_parameter * prior_r
                if coord.denominator % 3:
                    prev = (prior_q, prior_r)
                    edges.add((prev, (q, r), gap))
                    next_frontier.add(prev)
        graph.update(next_frontier)
        frontier = next_frontier
    return graph, edges


def run():
    copies = 0
    checked_edges = 0
    largest_bits = 0
    configurations = 0
    for parameter in (1, 2, 7, 17):
        graph, edges = vertices(parameter)
        for k in (3, 4, 5):
            p, final_gap, end = positive_anchor(k, parameter)
            target = p - 1
            for _ in range(k):
                gap, target = odd_step(target)
                assert gap == 1
            assert target == end and odd_step(target) == (final_gap, 1)
            numbers = {}
            for vertex in graph:
                q, r = vertex
                n = r * p - q
                assert n.denominator == 1 and n > 1 and n.numerator % 2
                numbers[vertex] = n.numerator
                largest_bits = max(largest_bits, n.numerator.bit_length())
                # The tree depth is at most three before its known ray entry.
                value = n.numerator
                elapsed = 0
                letters = 0
                while value != 1:
                    assert letters < 3 + k + 1
                    gap, value = odd_step(value)
                    elapsed += gap
                    letters += 1
                height = Fraction(1 << elapsed, 3 ** letters)
                assert height == r * (p - Fraction(2, 3) ** (k + 1))
                copies += 1
            for prev, target_vertex, gap in edges:
                assert odd_step(numbers[prev]) == (gap, numbers[target_vertex])
                checked_edges += 1
            configurations += 1
    print(json.dumps({
        "configurations": configurations,
        "positive_vertex_copies": copies,
        "exact_odd_edges": checked_edges,
        "largest_positive_copy_bits": largest_bits,
    }, indent=2))


if __name__ == "__main__":
    run()
