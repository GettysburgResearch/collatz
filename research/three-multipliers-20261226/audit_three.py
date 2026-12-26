"""Additional routing certificate for three_rules.py. Run with Python 3.10+.

Use the compiler's actual integer-site paths. Traverse every directed control
edge from its reference port and stop at the *first* reference or terminal
tile. Cache only the local entry-to-exit walks. The total single-site length
includes the source reference tile and excludes the destination tile.
"""

from collections import Counter
from functools import lru_cache

from three_rules import (
    E, JUMP, K, Layout, MID, N, OPP, P1, P2, SIDE, TERMINAL, VEC,
    branch, counter_program, inside, number_cell, plus, scale, signature, tile,
)


def port_exit(pos):
    dst = [out for out in VEC if pos == plus(
        scale(VEC[out], 64), number_cell(OPP[out], True))]
    assert len(dst) == 1
    return dst[0]


@lru_cache(None)
def local_walk(ports, source):
    site = tile(ports)
    pos = number_cell(source, True)
    seen = set()
    while inside(pos, 64):
        assert pos not in seen
        seen.add(pos)
        move = site[pos]
        assert move in (E, N, JUMP)
        pos = plus(pos, move)
    dest = port_exit(pos)
    assert dict(ports)[source] == dest
    return dest, len(seen)


@lru_cache(None)
def guard_walk(axis, zero):
    site, test, _, _ = branch(axis)
    source = 'N' if axis else 'E'
    seen = set()
    pos = number_cell(source, True)
    while inside(pos, 64):
        assert pos not in seen
        seen.add(pos)
        move = JUMP if pos == test and not zero else site[pos]
        assert move in (E, N, JUMP)
        pos = plus(pos, move)
    assert test in seen
    dest = port_exit(pos)
    assert dest == (('S', 'E') if axis else ('W', 'N'))[int(zero)]
    return dest, len(seen)


def check_terminal(layout):
    pos = number_cell('N', True)
    seen = set()
    while pos != (0, 0):
        assert inside(pos, 64) and pos not in seen
        seen.add(pos)
        x, y = pos
        pos = plus(pos, layout.action(x, y, (x == 0, y == 0)))
    steps = len(seen)
    for target in [(1, 0), (2, 0), (2, 1), (0, 0)]:
        x, y = pos
        pos = plus(pos, layout.action(x, y, (x == 0, y == 0)))
        assert pos == target
    return steps


def audit():
    assert signature(K // 2, 0) == (P1-1, 1)
    assert signature(0, K // 2) == (P1-1, P2-1)
    program = counter_program()
    layout = Layout(program)
    entry = layout.center[('pc', 1)]
    for i in range(6):
        for j in range(6):
            x, y = layout.initial(i, j)
            assert divmod(x, K) == (3**i * 5**j, 64 * entry)
            assert divmod(y, K) == (0, 64 * MID + 28)
    reference = {(x, MID): v for v, x in layout.center.items()}
    assert len(reference) == len(program)

    steps = visits = crossings = longest = 0
    count = Counter()
    for vertex, choice in layout.edges:
        exits = program[vertex]
        dx, dy, destination = exits[choice]
        delta = dx, dy
        axis = None
        if len(exits) == 2:
            assert exits[0][:2] in ((-1, 0), (0, -1))
            assert exits[1][:2] == (0, 0)
            axis = 0 if exits[0][0] < 0 else 1
        else:
            assert len(exits) == 1 and delta in ((0, 0), (1, 0), (0, 1))
        cell = (layout.center[vertex], MID)
        source = 'W'
        guards = 0
        winding = [0, 0]
        for distance in range(8 * SIDE + 1):
            # No unexpected intermediate program point, even in a translated
            # copy of the controller. The path must finish at the correct port.
            if distance and (cell in reference or cell == (0, 0)):
                if destination == TERMINAL:
                    assert cell == (0, 0) and source == 'N'
                else:
                    assert reference[cell] == destination and source == 'W'
                break
            if cell in layout.guard:
                assert layout.guard[cell] == axis
                assert guards == 0 and not any(winding)
                assert source == ('E' if axis == 0 else 'N')
                assert cell[axis] == 0
                guards += 1
                dest, length = guard_walk(axis, bool(choice))
            else:
                ports = layout.routes(cell, (False, False))
                if len(ports) == 2 and ports[0][1] != ports[1][1]:
                    crossings += 1
                dest, length = local_walk(ports, source)
            steps += length
            visits += 1
            new = plus(cell, VEC[dest])
            for j in range(2):
                if new[j] < 0:
                    assert cell in layout.guard and axis == j and choice == 0
                    count['decrement', j] += 1
                elif new[j] >= SIDE:
                    assert delta[j] == 1
                    count['increment', j] += 1
                winding[j] += new[j] // SIDE
            source = OPP[dest]
            cell = (new[0] % SIDE, new[1] % SIDE)
        else:
            raise AssertionError('control edge exceeds length limit')
        assert guards == int(axis is not None)
        assert tuple(winding) == delta
        longest = max(longest, distance)

    assert (len(program), len(layout.edges)) == (715, 911)
    assert (steps, visits, crossings, longest) == (642885179, 6286497, 1902016, 10381)
    assert (count['increment', 0], count['increment', 1]) == (316, 182)
    assert (count['decrement', 0], count['decrement', 1]) == (157, 39)
    print(f"{len(layout.edges)} edges, {visits} tile visits, {steps} single-site steps")
    print(f"{crossings} crossing visits, longest edge {longest} tiles")
    print("seam crossings", sorted(count.items()))
    print("cached local paths", local_walk.cache_info().currsize, "plus four guard cases")
    print("additional terminal steps from entry to 1", check_terminal(layout))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable Python assertions")
    audit()
