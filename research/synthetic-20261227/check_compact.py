"""Finite replays for CompactWindows.md, using only standard Python integers."""


def require(test):
    if not test:
        raise AssertionError("CompactWindows finite identity failed")


def shortcut(x):
    return (3*x+1)//2 if x % 2 else x//2


def prescribed_bit(left, right):
    # For the next bit of the free quotient, all current slopes are odd.
    (q, x), (p, y) = sorted((left, right))
    require((q, x) != (p, y))
    if q == p:
        # Smaller state even, regardless of the parity of the offset.
        return x % 2
    if y == 3**(p-q)*x:
        return 1-y % 2
    return y % 2


def cylinder(K):
    labels = [(0, 0)] + [(j, c) for j in range(2, K+1) for c in range(3**j)]
    arms = labels[:]
    residue = m = 0
    for i in range(1, len(arms)):
        while arms[i] != arms[0]:
            bit = prescribed_bit(arms[0], arms[i])
            residue += bit << m
            m += 1
            require(m < 20000)
            values = [(q, x + bit * 3**q) for q, x in arms]
            arms = [(q + y % 2, shortcut(y)) for q, y in values]
    require(len(set(arms)) == 1)
    Q, offset = arms[0]
    require(Q >= K and offset % 3)
    # Pick an odd target in the common image class rather than specifying
    # a target in advance. This tests fusion, not the record density theorem.
    lift = (1 << (m*4+10)) + (1-offset % 2)
    x = residue + (lift << m)
    target = offset + lift * 3**Q
    require(target % 2 and target % 3)
    selected = set()
    for j, c in labels:
        w = 3**j*x+c
        v, q = w, j
        for _ in range(m):
            require(v != target)
            q += v % 2
            v = shortcut(v)
        require(v == target and q == Q)
        if j and w % 2 and w % 3:
            selected.add(w)
            # Check the exact compressed coordinate before taking log.
            require(0 <= 3**(Q-j)*w-3**Q*x < 3**Q)
    require(len(selected) == sum(3**(j-1) for j in range(2, K+1)))
    print(f"K={K}, {len(labels)} arms, {m} steps, common count {Q}, "
          f"{len(selected)} odd units selected")


def schedule():
    for m in range(1, 101):
        # e^s for k=m^2,...,(m+1)^2-1 is 5(6m+d)/(18m).
        require(5*(6*m)*3 == 5*18*m)
        require(5*(6*m+2*m)*9 == 20*18*m)
        for d in range(2*m+1):
            k = m*m + d
            require(m*m <= k < (m+1)**2)
    print('100 complete sample blocks checked')


if __name__ == '__main__':
    schedule()
    for K in range(2, 6):
        cylinder(K)
