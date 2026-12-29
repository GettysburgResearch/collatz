"""Search prescribed clocks with a cap on every prefix multiplier.

This module does not read a table. See Balance.md and Low.md for the
guarantee on grid instances. Input coordinates use signed integers.
"""


def capped(a, b, d, powers, height):
    """Test max Q_j <= 2**height. Try big legal digits first."""
    # At depth j at least need[j] multiplications must remain and the
    # offset must pay for at least the following b-j digits.
    need = [0]*(b+1)
    minimum = [0]*(b+1)
    cap = a
    for j in range(b, -1, -1):
        while powers[cap] > 1 << (height+j):
            cap -= 1
        need[j] = a-cap
    if need[b]:
        return None
    for j in range(b-1, -1, -1):
        minimum[j] = 2*minimum[j+1]+powers[need[j+1]]
    if d < minimum[0]:
        return None

    # Iterative depth-first search to avoid Python's recursion limit.
    # Cache only failures. Depth, remaining count and offset determine
    # all possible completions, independent of the earlier digits.
    # All offsets at (j,i) agree modulo 3**i. The quotient has
    # range at most d*2**height/3**a, so the low bits suffice.
    width = ((d << height)//powers[a]).bit_length()
    mask = (1 << width)-1
    failed = [set() for _ in range(b+1)]
    stack = [(a, d, min(a, 3))]
    while stack:
        i, w, k = stack[-1]
        j = len(stack)-1
        if j == b and i == w == 0:
            return ''.join(str(stack[h][0]-stack[h+1][0]) for h in range(b))
        if j == b or k < 0 or i-k > 3*(b-j-1):
            failed[j].add((i << width) | (w & mask))
            stack.pop()
            continue
        stack[-1] = i, w, k-1
        if i-k < need[j+1]:
            continue
        delta = w-powers[i-k]
        if delta < 2*minimum[j+1] or delta % 2:
            continue
        e = delta//2
        if j+1 < b and e % 2 == 0:
            continue
        if (((i-k) << width) | (e & mask)) not in failed[j+1]:
            stack.append((i-k, e, min(i-k, 3)))
    return None


def balanced(x, y, a, b):
    """Return a low-slope word with exact clocks, or raise if infeasible."""
    if a < 0 or b < 0 or a > 3*b:
        raise ValueError('impossible clocks')
    if not b:
        if x == y:
            return ''
        raise ValueError('no slots')
    powers = [1]
    for _ in range(a):
        powers.append(3*powers[-1])
    d = ((2*y+1) << b) - powers[a]*(2*x+1)
    if d <= 0 or not d % 2:
        raise ValueError('impossible offset')
    # Start a constant factor above the lower bound b*3**a/(2*d).
    height = max(0, (2*b*powers[a]//d).bit_length(), powers[a].bit_length()-b)
    top = powers[a].bit_length()
    for h in range(min(height, top), top+1):
        word = capped(a, b, d, powers, h)
        if word is not None:
            return word
    raise ValueError('no word with the requested clocks')
