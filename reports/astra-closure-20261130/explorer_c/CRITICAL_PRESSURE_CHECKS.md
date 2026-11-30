# Critical pressure proof and replay scope

The working base is PR226, `659b2cd58306ef98ba78571a73402f7da55d4107`. The postcritical argument credits the earlier ordinary grade-clock obstruction in PR225, `def68702d650c69f778c8e043defcf243273691f`. The new contribution combines an even-total word identity, a bounded virtual reset and a prospective ordinary marker transfer. [Binary argument](../../../research/astra-closure-20261130/explorer_c/FIXED_TOTAL_RESET_MARKERS.md) · [Ordinary argument](../../../research/astra-closure-20261130/explorer_c/CRITICAL_ORDINARY_PRESSURE.md).

Run from the complete worktree, with Python's ordinary and optimized modes separately:

```bash
python -B research/astra-closure-20261130/explorer_c/check_even_continuation.py
python -B -O research/astra-closure-20261130/explorer_c/check_even_continuation.py
python -B research/astra-unbounded-20261130/explorer_c/check_fixed_sum_cycle_repair.py
python -B -O research/astra-unbounded-20261130/explorer_c/check_fixed_sum_cycle_repair.py
python -B research/astra-unbounded-20261130/explorer_c/check_independent_grade_blocks.py
python -B -O research/astra-unbounded-20261130/explorer_c/check_independent_grade_blocks.py
lean research/astra-closure-20261130/explorer_c/EvenCarry.lean
```

Both Python modes checked 24,573 signed and positive lifts of even total residues through every duration 1 to 13. At total 2 the matching residues modulo four are 0,2 for duration one and 1 for duration two. Thus the theorem's choice of split extension may depend on the specified final date.

Both PR226 checker replays recovered the 65 bounded virtual sums, maximum four ten-tick blocks to one and three to two. Both independent-calendar replays recovered 16,777,216 cells (512 scales, 2,048 sums, and 16 ordered grade pairs) with original minimum table rows (8,21,32,17), (21,24,54,33), (32,54,50,30), (17,33,30,8).

Lean 4.36.0 compiled `EvenCarry.lean` locally. The three roots `appendEvenGrade`, `appendEvenCarry`, `evenTotalContinuation` each report only `propext`. They concern the finite-word algebra. The marker, probability bounds, physical transfer and infinite statements are written. Shaik's external high-rank transport is cited at the large-block failure stage, with the needed all-prefix grade consequence derived in the manuscript. No author-provided Lean build is counted here. The source of Leen's first-minimum and tightness inputs is identified in the postcritical proof and its pinned predecessor; this pass did not reprove or formally verify those laws.

## Terminal repair

The [universal terminal argument](../../../research/astra-closure-20261130/explorer_c/UNIVERSAL_TERMINAL_CARRY_REPAIR.md) removes the reset-template restriction for ordinary targets. Both commands below completed successfully and produced identical output.

```bash
python -B research/astra-closure-20261130/explorer_c/check_terminal_intercepts.py
python -B -O research/astra-closure-20261130/explorer_c/check_terminal_intercepts.py
```

The integer recurrence matched independent direct enumeration for every grade through seven ticks. It checked every integer from 19,456 through 98,304 as a base carry sum, every terminal residue modulo 59,049 in each of five intermediate intervals, and every one of the 4,782,969 high reverse residues below the 8.8-block ceiling. No floating-point transform is used for any certified inclusion. The finite table and the entropy proof are outside the three local Lean roots recorded above.
