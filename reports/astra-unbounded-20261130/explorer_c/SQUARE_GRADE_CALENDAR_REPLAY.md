# Exact quadratic-calendar replay

Normal and optimized Python gave the same output. The four schedules check every one of 2,048 intercepts at every one of 172 blocks using integer polynomial multiplication and exact counting.

```text
direction -1, coset 1, initial exponent 1, net exponent -256, minimum splits 10.
direction -1, coset 5, initial exponent 0, net exponent -256, minimum splits 39.
direction +1, coset 1, initial exponent 1, net exponent +256, minimum splits 5.
direction +1, coset 5, initial exponent 0, net exponent +256, minimum splits 31.
1,409,024 exact intercept tests; high multiplier >1, all positive sites through 18 reach 1.
```

[Exact check](../../../research/astra-unbounded-20261130/explorer_c/check_square_grade_calendars.py)
