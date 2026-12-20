# Replay of the two calibrations

These are finite checks of the setup and consistency checks on [Local](LOCAL.md) and [Tail](TAIL.md). Run from this directory. Use Python 3.11+, LP64 C++17 with GCC and GMP (including C++ headers), and leave assertions enabled.

~~~sh
python3 -B check_rotation.py
g++ -std=c++17 -O3 -Wall -Wextra -Werror pairs.cpp -lgmpxx -lgmp -o /tmp/pairs250
g++ -std=c++17 -O3 -Wall -Wextra -Werror tape.cpp -lgmpxx -lgmp -o /tmp/tape250
for row in '32 3 200000' '128 5 200000' '512 8 200000' '2048 12 160000' \
           '8192 18 60000' '16384 24 24000'
do
    /tmp/pairs250 $row 2601220
done | diff -u pairs-stat.txt -
/tmp/tape250 220000 17221 | diff -u tape-stat.txt -
~~~

For the formal check run the standalone source [Rotation.lean](Rotation.lean) with Lean 4.24.0 and mathlib revision `f897ebcf72cd16f89ab4577d0c826cd14afaafc7` on the import path. The script prints axioms of both rotation bounds.

## Finite grids

[check_rotation.py](check_rotation.py) exhausts $n=1,\ldots,9$ including the lift, the rotation permutation and every short link. At $n=9$ there are 52,488 starts, 35,498 unequal integer landings and 3,087 missing meetings with budget nine. The budget uses independent clocks including date zero.

[pairs.cpp](pairs.cpp) samples the grid in Rotation and, using the same base unit, the angular pair in Small shifts. It groups odd gaps using the low 64 numerator bits, regrouping before a gap starts at bit 32. The additive coefficient is bounded by $\sum_{j=0}^{31}3^{31-j}2^j<3^{32}$, padding initial slots if needed. A zero low word triggers an exact valuation. The first 300 samples of each run cross-check every landing and clock with the full-integer single-gap recursion.

[pairs-stat.txt](pairs-stat.txt) records n, trials, angular exponent (zero denotes the adjacent experiment), unequal landing count, unordered pair $\{1,3\}$ count, no meeting by 8, no meeting by n, distinct record count, positive gap count, negative gap count, distinct count with squared gap at most n, and sum of absolute gaps. The gap uses the angular correction if applicable. Distinct means unequal landing or nonzero gap.

| n | Adjacent distinct records | $\sqrt n$ times fraction distinct | $\sqrt n$ times fraction unequal | Small gap among distinct |
|---:|---:|---:|---:|---:|
| 128 | 108612 | 6.14 | 4.58 | 31.2% |
| 512 | 73996 | 8.37 | 6.16 | 27.0% |
| 2048 | 35074 | 9.92 | 7.33 | 22.5% |
| 8192 | 7038 | 10.62 | 7.65 | 18.7% |
| 16384 | 1955 | 10.43 | 7.71 | 15.5% |

The proposed limiting small-gap fraction is $1-e^{-1/8}=11.75\%$. There is visible finite-depth drift. At the last depth the standard error for the scaled distinct fraction, treating the pseudorandom draws as independent, is about 0.23. None of these comparisons controls finite-depth bias.

## Binary tape

[tape.cpp](tape.cpp) uses a separate random generator. It first exhausts all inputs through 16 bits and checks every chart transition against the two integer paths, and the identity between sums of absolute gaps and tie departures. At the last exact cutoff $H_{16}=138194/65536$. The stochastic run uses one fresh lower-grade parity per step, with the second parity determined by the intercept. It stops paths at fusion.

[tape-stat.txt](tape-stat.txt) after the exact line records cutoff, trials, sum of departure counts, sum of their squares, sum of final absolute gaps, surviving pairs, mean departure count and its estimated standard error. The same draws are used across cutoffs. At 131072 steps the estimate of $H_m$ is $12.9148$ (standard error $0.0256$), giving $10.30$ after multiplication by $\sqrt{2/\pi}$. The population truncated means increase to the conjectured landing coefficient after this scaling. A sample estimate need not bound the limit. The truncation estimate in Tail has an unevaluated constant. Neither simulation tests absence of an exceptional integer component.
