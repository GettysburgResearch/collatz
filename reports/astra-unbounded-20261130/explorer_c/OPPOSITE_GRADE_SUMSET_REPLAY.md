# Exact opposite-grade finite replay

The verifier was run with the ordinary Python interpreter and with optimization at `-O`. Both enumerations and all explicit guards ran in both modes with identical output.

```text
2048 residue sums, ordered splits with equal grade >=7 in 11 raw steps.
Smallest count 10, largest 124, total 139272.
Residues attaining the minimum: [1107, 1563, 1791].
Individual grade frequencies: {0: 1, 1: 11, 2: 55, 3: 165, 4: 330, 5: 462, 6: 462, 7: 330, 8: 165, 9: 55, 10: 11, 11: 1}.
```

[Source verifier](../../../research/astra-unbounded-20261130/explorer_c/check_opposite_grade_sumset.py)
