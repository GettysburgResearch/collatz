"""Compare arithmetic parity jumps to exhaustive ordinary string distances."""

from check_grade_projection import distances_to_words, inverse_levels, make_trie
from parity_jump_cover import NativePrefix, cycle_reject, fixed_seed, minimum


def ordinary_distances(a, b):
    row = list(range(len(a)+1))
    answers = [row[-1]]
    for bit in b:
        new = [row[0]+1]
        for i, x in enumerate(a, 1):
            new.append(min(row[i]+1, new[i-1]+1, row[i-1]+(bit != x)))
        row = new
        answers.append(row[-1])
    return answers


def fixed_pair_checks():
    queries = 0
    for n in (0, 1, 3, 7, 11, 16, 23):
        for x in (1, 2, 3, 5, 7, 16, 17, 27, 38, 97):
            native = NativePrefix(x, n)
            a = tuple(z%2 for z in native.states[:-1])
            for y in (1, 2, 3, 5, 7, 13, 17, 25, 27, 37, 81, 101):
                for s in (0, 1, 2, 3, 4):
                    other = NativePrefix(y, n+s)
                    costs = ordinary_distances(a, [z%2 for z in other.states[:-1]])
                    endpoints = {1, 2, 11, *other.states[max(0,n-s):n+s+1]}
                    for b in endpoints:
                        truth = min((cost for z,cost in zip(other.states,costs)
                                     if z==b and cost<=s), default=None)
                        result = fixed_seed(native, y, b, s)
                        if (None if result is None else result.distance) != truth:
                            raise RuntimeError((x,y,n,b,s,truth,result))
                        if result is not None:
                            j = result.comparator_length
                            if other.states[j]!=b or costs[j]!=truth:
                                raise RuntimeError(('returned endpoint',x,y,n,b,s,result))
                        queries += 1
    print(f'{queries} fixed-seed/duration/budget/target decisions passed')


def global_checks():
    count = 0
    for n in range(7):
        for b in (1, 2, 3, 5, 11):
            tree = make_trie(inverse_levels(b, 2*n)[-1])
            for x in range(1, (1<<n)+1):
                native = NativePrefix(x,n)
                truth = distances_to_words(''.join(str(z%2) for z in native.states[:-1]),tree)
                for s in sorted({min(3,truth), min(3,max(0,truth-1))}):
                    result = minimum(native,b,s)
                    if (None if result is None else result.distance)!=(truth if truth<=s else None):
                        raise RuntimeError((x,n,b,s,truth,result))
                    count += 1
    print(f'{count} unrestricted whole-tree decisions passed')


def long_jumps():
    # A forward displacement by 2^L gives exactly L matching parity letters.
    x = 27
    n = 1500
    native = NativePrefix(x,n)
    for length in (0, 1, 300, 1200, n):
        other = x+(1<<length)
        exact = NativePrefix(other,n)
        if native.match_length(0,other)!=length or native.jump(0,other,length)!=exact.states[length]:
            raise RuntimeError(('jump',length))
        result = fixed_seed(native,other,exact.states[n],3)
        truth = ordinary_distances(tuple(z%2 for z in native.states[:-1]),
                                   tuple(z%2 for z in exact.states[:-1]))[-1]
        if truth<=3 and (result is None or result.distance>truth):
            raise RuntimeError(('deep comparable',length,truth,result))
    print('five exact parity jumps to length 1500 passed')
    for seed, target in ((1,3),(2,5),(3,5)):
        native = NativePrefix(seed,10000)
        if not cycle_reject(native,target,2):
            raise RuntimeError(('disjoint-cycle test',seed,target))
    for target in (1,2):
        if cycle_reject(NativePrefix(27,1000),target,3):
            raise RuntimeError(('target lies on eventual cycle',target))
    print('standard-cycle control at disjoint and on-cycle targets passed')


if __name__=='__main__':
    fixed_pair_checks()
    global_checks()
    long_jumps()
