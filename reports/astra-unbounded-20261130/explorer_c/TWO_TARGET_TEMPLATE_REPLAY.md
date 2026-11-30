# Compressed two-target terminal templates and modular switches

From the root of the repository run both commands.

~~~sh
python research/astra-unbounded-20261130/explorer_c/check_two_target_local_templates.py
python -O research/astra-unbounded-20261130/explorer_c/check_two_target_local_templates.py
~~~

The two exact runs produced the same output.

~~~text
compressed synchronized two-target templates: 384
maximum exact grade: 92
maximum binary length of a stored odd-date gap: 152
auxiliary unit-subset-sum moduli: 67
~~~

The program constructs actual lists of reverse odd gaps with the same length on both arms, for all admissible residues at ternary precision one or two under its target and real-correction settings. It evaluates the first correction as an exact rational, both corrections modulo the full power \(3^{K_B}\), both unit parts modulo the marked power, and the lower spacings that bound the other correction by a geometric series. The largest stored gap takes 152 binary digits; computing its contribution modulo powers of three uses modular exponentiation without expanding \(2^{h}\) as an ordinary integer. The modular subset-sum check is separate. The [theorem](../../../research/astra-unbounded-20261130/explorer_c/TWO_INDEPENDENT_TARGETS_AT_ALL_FINITE_PLACES.md) proves all sizes and the infinite real approximation. Its finite high-block input has a [separate exact replay](TWO_SIDED_SUM_REPLAY.md).
