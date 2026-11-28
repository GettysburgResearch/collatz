"""Exact finite controls for the raw mixed Mellin conditional drift."""

from fractions import Fraction as Q
import json


def require(ok, label):
    if not ok:
        raise RuntimeError(label)


def kernel(s, z, u):
    return s ** (u - 1) * (s + z) ** (-u)


def physical(n, time):
    for _ in range(time):
        n = (3 * n + 1) // 2 if n % 2 else n // 2
    return n


def main():
    nodes = [(1, 1, 0, Q(1), Q(0))]
    drift_checks = 0
    physical_checks = 0
    moment_checks = 0
    for time in range(11):
        require(sum(Q(1, 3**q) for _, _, q, _, _ in nodes) / len(nodes)
                == Q(2, 3)**time, 'binomial reciprocal moment')
        require(sum(z for _, _, _, _, z in nodes) / len(nodes)
                == (Q(2, 3)**time - Q(1, 2)**time) / 2,
                'real-coordinate expectation')
        moment_checks += 2
        children = []
        for source, endpoint, grade, s, z in nodes:
            require(s + z == Q(endpoint, 3**grade), 'native coordinate relation')
            epsilon = Q(1, 3**(grade+1))
            pair = []
            for bit in (0, 1):
                parity = (endpoint + bit) % 2
                nxt_source = source + bit * 2**time
                nxt_endpoint = (3**parity * (endpoint + bit * 3**grade)
                                + parity) // 2
                nxt = (nxt_source, nxt_endpoint, grade + parity,
                       (s+bit)/2, (z+parity*epsilon)/2)
                require(physical(nxt_source, time+1) == nxt_endpoint,
                        'independent ordinary endpoint')
                physical_checks += 1
                children.append(nxt)
                pair.append(nxt)
            for u in (0, 1, 2):
                direct = sum(kernel(v[3], v[4], u) for v in pair)/2 - kernel(s, z, u)
                predicted = kernel(s+1, z, u)
                if endpoint % 2:
                    predicted -= kernel(s, z, u) * (1-Q(3*endpoint, 3*endpoint+1)**u)
                else:
                    predicted -= kernel(s+1, z, u)-kernel(s+1, z+epsilon, u)
                require(direct == predicted, 'exact mixed conditional drift')
                drift_checks += 1
        nodes = children
    print(json.dumps({'exact_conditional_drifts': drift_checks,
                      'independent_physical_endpoints': physical_checks,
                      'exact_coordinate_moments': moment_checks}, sort_keys=True))


if __name__ == '__main__':
    main()
