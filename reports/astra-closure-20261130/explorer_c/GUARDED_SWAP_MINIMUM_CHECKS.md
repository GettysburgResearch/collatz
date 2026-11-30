# Guarded consecutive-phase cycle check

The [verifier](../../../research/astra-closure-20261130/explorer_c/check_guarded_swap_minimum.py) ran in normal and optimized Python. It uses exact fractions, integers and explicit failure conditions.

| Observable | Result |
| --- | ---: |
| Short positive guarded orders with every boundary replayed and checked against the minimum cut | 1,532 |
| Large-row half length | 20,912 |
| Initial expanding run at the cyclic minimum cut | 1,303 |
| Exact reduced denominator bit length, leading IE | 20,901 |
| Exact reduced denominator bit length, leading EI | 20,904 |

The check tests the per-cell affine conjugacy, positivity, the returned minimum, the common denominator, and divisibility at the start of the expanding run. For the large row it composes integer affine coefficients, tests the divisibility and verifies the 0.74 exponent by integer powers. The other variable pairs alternate IE and EI in this replay. The [all-orders statement](../../../research/astra-closure-20261130/explorer_c/GUARDED_SWAP_MINIMUM.md) is a written theorem.

```sh
python research/astra-closure-20261130/explorer_c/check_guarded_swap_minimum.py
python -O research/astra-closure-20261130/explorer_c/check_guarded_swap_minimum.py
```
