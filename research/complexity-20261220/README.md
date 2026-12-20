# First descent and computation in Collatz

**Exploratory research · 20 December 2026. Collatz remains open.** We work with the shortcut map $T(2x)=x$, $T(2x+1)=3x+2$ on ordinary positive integers. No changes to accepted project results are requested.

## Source guide

1. [Finite computation](sources/computation.md) covers Stérin’s five-label table and the pending logspace draft. It includes arithmetic checks, pointers to upstream code and a warning about the growth required of a least counterexample.
2. [Mergers](sources/mergers.md) compares the repo’s earlier results and records the precise freedom to choose a continuation.
3. [Machine models](sources/machines.md) covers the Principia archive, Busy Beaver examples, feedback and the binary-time question.
4. [Cycle lengths](sources/cycles/README.md) separates Banthia’s proposed lower bound, its computational inputs and an independent rational reconstruction of candidate periods.

## Starting point

[First descent at the binary horizon](descent/Collatz_first_descent.md) gives a proposed nonuniform NC¹ lower bound, an upper bound for its encoded family and a typical-input parallel algorithm. It is independent of the pending L-hardness draft. The statements are arguments on paper. Finite checks establish the indicated finite facts only.

From this directory, with Python 3.10 or later, run

~~~sh
python3 -B descent/check_collatz_descent.py
python3 -B sources/cycles/replay.py
~~~

The optional [full table test](sources/computation.md) additionally takes a local copy of a pinned CSV. All other source material is referenced in place with attribution.

## New investigations

The following are proposed proofs subject to review. The code checks finite identities and examples. The Lean entry below has a narrower scope.

* [Logspace computation in first descent](programs/REDUCTION.md) uses [moving affine records](programs/PHYSICAL.md), [steering](logspace_audit/STEERING.md) and [pair absorption](logspace_audit/PAIR.md). [Arithmetic verification in Lean](lean/README.md) checks the height readout. [Randomized](logspace_audit/SYNTHESIS.md) and [deterministic](programs/DERANDOMIZATION.md) generation address the cost of constructing the constants offline.
* [Logspace on typical inputs](space/RECORDS.md) uses simultaneous bounds at all record minima.
* [Survival through equal-time comparisons](growth/SYNCHRONOUS.md) studies the growth-biased parity law and ordinary integers.
* [Returns between thin automatic sets](feedback/RETURNS.md) and [variable return times](feedback/WINDOW.md) concern candidate machine descriptions.
* [Incoming intercept](incoming/README.md) compares the optimum at consecutive inverse depths to the total contribution of escaping components.
