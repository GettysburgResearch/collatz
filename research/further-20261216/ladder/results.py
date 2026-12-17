"""Summarize independent batches of split.cpp. No dependence across batches is assumed."""
import statistics as stats
import sys


def read(path):
    with open(path) as lines:
        data = [line.split() for line in lines if line.strip()]
    depth = next(r[2:] for r in data if r[:2] == ['#', 'depths'])
    vals = [[float(x) for x in r] for r in data if r[0] != '#']
    assert len(vals) >= 2 and all(len(r) == len(depth) for r in vals)
    return list(map(int, depth)), list(zip(*vals))


if __name__ == '__main__':
    d, v = read(sys.argv[1])
    print('replicates', len(v[0]))
    print('depth    estimate    std_error    median      min        max')
    for k, col in zip(d, v):
        print(f'{k:5d}', *(f'{s:11.6f}' for s in (
            stats.mean(col), stats.stdev(col) / len(col)**0.5,
            stats.median(col), min(col), max(col))))
