# Exact checks of cycle-block denominator bounds

The same verifier ran under normal Python and optimized Python with identical results. It uses explicit exception-raising checks. The general theorems are mathematical arguments in the [proof](../../../research/astra-closure-20261130/explorer_c/CONVEX_DIGITS_FOR_CYCLE_BLOCKS.md). The program checks the finite part of the uniform power gap and exercises the remaining implications on exact rational states.

| Check | Count |
| --- | ---: |
| Abstract digit lists | 6,192 |
| Abstract lists attaining the diameter bound | 12 |
| Reduced odd counts in the finite gap proof | 254 |
| Primitive positive rational necklaces of raw length 4 through 16 and noncoprime counts | 3,787 |
| Proper projected windows over choices of common divisor | 1,314 |
| Projected windows satisfying the stated elementary exclusion threshold | 518 |
| Equal-grade raw partitions up to cyclic shift by a whole block | 9,061 |
| Two-sided boundary comparisons | 14,419 |
| Identical-block comparisons among them | 1,527 |
| Worked examples | 2 |

At each pair of boundaries the program finds the complete common forward prefix and backward suffix, checks the mixed binary/ternary divisibility of the rational difference after scaling, and checks its strict real bound. At each partition-independent projected window it computes the shortest cyclic covering interval directly. The two examples respectively cancel the entire plus factor and violate the raw within-one-grade hypothesis while satisfying the projected-support exclusion.

```sh
python research/astra-closure-20261130/explorer_c/check_convex_cycle_blocks.py
python -O research/astra-closure-20261130/explorer_c/check_convex_cycle_blocks.py
```

The large-exponent power gap uses the published irrationality measure in the proof. No Lean theorem is claimed for this module.
