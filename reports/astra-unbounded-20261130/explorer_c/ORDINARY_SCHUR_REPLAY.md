# Exact ordinary Schur triples and additive resets

The two commands from the repository root produced identical output.

~~~sh
python research/astra-unbounded-20261130/explorer_c/check_ordinary_schur_triples.py
python -O research/astra-unbounded-20261130/explorer_c/check_ordinary_schur_triples.py
~~~

~~~text
fully evaluated ordinary strict Schur triples: 900
additional triples with no common even dilation: 450
exact eleven-tick additive displacement resets: 19
~~~

The code follows each of the three actual integer orbits through its declared endpoint and checks strict inequalities at every earlier date. The finite displacement test records the four actual odd dates for each of three words by searching the 330 possible eleven-tick carries and their pair sums. The prior [grade-calendar replay](INDEPENDENT_GRADE_REPLAY.md) gives the separate uniform residue-block existence used to reach the nineteen possible displacements.

The companion [Std-only Lean kernel](../../../research/astra-unbounded-20261130/explorer_c/SchurCarryKernel.lean) was compiled with Lean 4.36.0 and imported from a fresh process. It proves that the ordinary affine equation forces the whole true native word at its integer start, the two-odd additive carry identity for every pair of date parameters, and the modulo-nine swap test. For the nineteen displacements it checks all 57 eleven-bit tapes, their four odd dates and grades, the equality of their native intercepts with the listed carries, and the exact reset equations. All five checked roots use at most \(\mathtt{propext}\), \(\mathtt{Classical.choice}\), and \(\mathtt{Quot.sound}\); the index list equality uses no axioms. This kernel does not formalize the full real-window theorem or the full earlier grade-calendar table.

~~~sh
mkdir -p /tmp/collatz-schur-lean
lean -o /tmp/collatz-schur-lean/SchurCarryKernel.olean research/astra-unbounded-20261130/explorer_c/SchurCarryKernel.lean
~~~
