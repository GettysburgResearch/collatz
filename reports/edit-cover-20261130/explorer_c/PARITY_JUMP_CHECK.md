# Forward parity-jump replay

The exact implementation and the independent reference use positive shortcut trajectories. For specified starting heights the reference generates their words explicitly through the candidate depths and directly evaluates ordinary string edit distance. For unrestricted candidate starts it generates the full positive inverse tree through the maximal admissible depth and evaluates every resulting word. The test also exercises long arithmetic jumps and the repeated-date branch.

Run from `research/edit-cover-20261130/explorer_c/` with `PYTHONDONTWRITEBYTECODE=1 python check_parity_jump_cover.py`.

```
21440 fixed-seed/duration/budget/target decisions passed
1126 unrestricted whole-tree decisions passed
five exact parity jumps to length 1500 passed
standard-cycle control at disjoint and on-cycle targets passed
```

The Python replay checks finite examples. The complexity, uniformity, and fixed-source cycle exclusion are written mathematics. No example of a nonstandard positive cycle is available for a physical test.
