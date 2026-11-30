# Exact replay of positive first-visit templates and ordinary midpoint controls

Run both commands from the repository root with Python 3.

~~~sh
python research/astra-unbounded-20261130/explorer_c/check_synchronous_positive_pairs.py
python -O research/astra-unbounded-20261130/explorer_c/check_synchronous_positive_pairs.py
~~~

Both runs gave the same output.

~~~text
512 targets, certified asymmetric seeds: 8172
10 nearest-lattice positive brackets at center 1, target 3; max precision 19
additional exact bracket: t=1, s=22, k=13, delta=106/1594323
additional exact bracket: t=3, s=20, k=12, delta=904/531441
additional exact bracket: t=5, s=22, k=13, delta=3616/1594323
additional exact bracket: t=7, s=22, k=13, delta=23168/1594323
~~~

The first nearest-lattice paths are \(25/27,17/9,10/3,5/3,3\) and \(29/27,19/9,11/3,6,3\). In the first path the odd departures occur at dates 0, 1 and 3; in the second they occur at dates 0, 1 and 2. Neither path has an earlier ordinary odd departure. The center follows \(1,2,1,2,1\) and does not reach 3. The midpoint path follows the center for one tick and is \(7/2\) after the next. Each finite control is verified with exact rational arithmetic from its stated input by the true branch map. The [underlying high/low word and interval computation](TWO_SIDED_SUM_REPLAY.md) supplies the finite dependency for the infinite dense-pair theorem.
