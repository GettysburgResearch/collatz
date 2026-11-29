"""Replay signed anchors, one ordinary affine cylinder, and both visit-to-five outcomes."""
import json
from random import Random


def step(n):
    return (3*n+1)//2 if n % 2 else n//2


def move(n, ticks):
    count = 0
    for _ in range(ticks):
        count += n % 2
        n = step(n)
    return n, count


def visit_five(n):
    for _ in range(30000):
        if n == 5:
            return 1
        if n == 1:
            return 0
        n = step(n)
    raise ArithmeticError('ordinary control did not reach a deciding state')


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def cycle_census(limit):
    cycles = []
    for start in [-1, -5, -17]:
        value, cycle = start, []
        while value not in cycle:
            cycle.append(value)
            value = step(value)
        require(value == start, 'cycle entry')
        cycles.append(cycle)
    colors = {value: i for i, cycle in enumerate(cycles) for value in cycle}
    census, changes = [0, 0, 0], 0
    previous = None
    for index in range(1, limit+1):
        value, path = -index, []
        while value not in colors:
            path.append(value)
            require(len(path) < 10000, 'unclassified negative anchor')
            value = step(value)
        color = colors[value]
        for site in path:
            colors[site] = color
        census[color] += 1
        if color < 2:
            changes += int(previous is not None and color != previous)
            previous = color
    return {'limit':limit, 'cycles':cycles, 'cycle_counts':census,
            'transitions_forced_after_omitting_third_cycle':changes}


def cylinder_and_controls():
    marks = [-1,-4,-16,-5,-20]
    group_a = 3
    initial = 120
    end = 159
    extra = end-initial
    base = [move(n, initial) for n in marks]
    rng = Random(665998)
    for trial in range(50000):
        z = rng.randrange(2**extra)
        if not z:
            continue
        signatures = []
        for start, count in base:
            value, more = move(start+3**count*z, extra)
            signatures.append((value,count+more))
        if (len(set(signatures[:group_a]))==1 and len(set(signatures[group_a:]))==1
                and signatures[0][1] != signatures[-1][1]):
            break
    else:
        raise ArithmeticError('failed to find the two-group cylinder')
    low = 2**initial*z
    for i, mark in enumerate(marks):
        require(move(low+mark,end)==signatures[i], 'direct low-word mismatch')
        value, count = signatures[i]
        for high in [1,7,101]:
            require(move(low+mark+2**end*high,end)==(value+3**count*high,count),
                    'high-part lift mismatch')
    ordered = {}
    for high in range(1,20000):
        n=low+2**end*high
        pair=(visit_five(n+marks[0]),visit_five(n+marks[-1]))
        if pair[0] != pair[1] and str(pair) not in ordered:
            labels = [visit_five(n+mark) for mark in marks]
            require(labels == [pair[0]]*group_a+[pair[1]]*(len(marks)-group_a),
                    'full marker control')
            ordered[str(pair)]={'high':high,'translate':str(n),'colors':labels}
        if len(ordered)==2:
            break
    require(len(ordered)==2,'missing order')
    return {'marks':marks,'prefix_zeros':initial,'depth':end,'sample_index':trial,
            'cylinder_low':str(low),'affine_laws':[[str(v),q] for v,q in signatures],
            'visit_to_five':ordered}


if __name__=='__main__':
    print(json.dumps({'negative_anchor_census':cycle_census(2**18),
                      'positive_controls':cylinder_and_controls()},indent=2))
