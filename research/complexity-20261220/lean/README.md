# Arithmetic verification

[Readout.lean](Readout.lean) formalizes the numerical part of the [gap argument](../programs/REDUCTION.md) for $p=32m$. Use a Mathlib checkout at [v4.24.0](https://github.com/leanprover-community/mathlib4/tree/f897ebcf72cd16f89ab4577d0c826cd14afaafc7) and Lean 4.24.0, commit `797c613eb9b6d4ec95db23e3e00af9ac6657f24b`. With the Mathlib cache available, run from the Mathlib root

~~~sh
lake env lean /path/to/research/complexity-20261220/lean/Readout.lean
~~~

The local replay used the Lean executable with `LEAN_PATH` from that Lake environment. The source prints the axioms of the four main results. They use at most `propext`, `Classical.choice` and `Quot.sound`.

* `initial_ones` proves the formula and odd count of the ascent from $2^r q-1$.
* `price` chooses $r\le66m$ satisfying the two strict multiplier inequalities for every $m\ge1$, $s\le m$. The lower comparison is strict because an odd power of three cannot equal the required even power of two.
* `signed_odd_count` shows that a nonzero integer of magnitude at most $2^{2m}$ produces at least $15m$ odd departures in $32m$ steps. The signed map is used only for the residue calculation.
* `readout` uses the structure `Budget`, which exposes the price, the lower bound $2^{r+33m}\le x$, the $r$ odd departures and the lower bound $r+s$ for the odd count through the middle section. For acceptance, assume equality at the middle and a zero terminal residue modulo $2^{32m}$. For rejection, supply a nonzero signed representative in the indicated range. The conclusions include the entire pre-crossing inequality, the acceptance height interval, and the rejection height and extended survival.

The construction of the two terminal forms, their encoded residue, the circuit complexity and the passage from subsections of the source program to these hypotheses are written mathematics. The Lean theorem has no hidden premise concerning Collatz convergence.

## Compressing an unbounded incoming clock

[LastEntrance.lean](LastEntrance.lean) verifies a finite theorem used in [Transition §1](../growth/TRANSITION.md). Run it the same way, replacing the filename by `LastEntrance.lean`. The proof is independent of the program readout above.

Suppose $t\le B$. Let $X$ be a finite set of starts below $N$ staying at least their initial value through $t$ and whose date-$t$ endpoint is reached by no smaller launch through its first $B$ steps. Each start in $X$ nevertheless has a smaller ancestor of its date-$t$ state at some finite depth and falls below half its start by $K$. Let $W$ contain every positive start below $N$ staying at or above itself through $B$. Then
$$
                          |X|\le K|W| .
$$
The theorem `extend` covers a meeting at any earlier target date, `certificate` constructs a pair consisting of the last smaller value and a bounded distance from its first drop, and `unique` proves that such a pair determines its target. The general result `count` works for any map preserving positive integers and satisfying $F(w)\le2w$. The specialization `shortcut_count` discharges those properties for shortcut Collatz. The axioms printed by Lean are contained in the same three listed above. No Subspace Theorem, entropy bound or asymptotic count is formalized in this file.

## The fixed source and the critical dip

[Signal.lean](Signal.lean) checks the implications in [Signal §1](../oracle/SIGNAL.md). In namespace CollatzSignal, the theorem signal uses the stated code conditions, encode supplies an encoded launch, and certificate and fixed_source give the two bounds and the convergence criterion. The criterion uses an existential accepting encoding at each indicated size. The statement that every permitted high word works after the early cutoff follows directly from the pointwise theorem. This file uses elementary estimates instead of an external verification record. It leaves open whether every fixed source ever has an accepting encoding.

[Dip.lean](../critical/Dip.lean) checks the row arithmetic, the one-date dip for lifts under stated incoming conditions and the forced smaller partner of the late label. See [Dip §7](../critical/DIP.md). Both files print their axiom dependencies. They use at most the same three standard axioms as above.

The packet runner with the --lean option invokes all six files separately. It requires the environment described at the top of this note.

## Two ordinary counts and a nonlinear gate

[TwoCounts.lean](TwoCounts.lean) starts with three independent interfaces. Run it in the same Lean environment as above. The results are in namespace TwoCounts.

* reaches_small uses SmallLoss on segments with distinct inputs above 4096. See [Two counts §§1–2](../response/TWO_COUNTS.md) and the [integer product proof](../flip_audit/GUARD.md) for the written justification. The exhaustive table giving the further time bound 150 is in [check_counts.py](../response/check_counts.py).
* later_certificate checks the later [guard](../flip_audit/GUARD.md) with no loss bound assumed. The budget parameters are inputs satisfying explicit integer inequalities. The proof includes the product estimate over distinct positive integers, partition into blocks, exclusion of a short repeat, and the contradiction. The theorem concludes a visit to 1 by the earlier date.
* exact_deadline uses the stronger SharpLoss on distinct segments above 2. The [exact decision argument](../response/EXACT.md) uses the first row in [Balance](../residue/BALANCE.md) for this hypothesis. No empirical claim or conjecture about convergence is a Lean premise.

[Gate.lean](../collective/Gate.lean) verifies a construction for four target residues and one small example with two AND outputs. See the [register guide](../collective/README.md) for the scope of the formal results and the separate proposed circuit bounds.

## The short interval and the word test

The later part of [TwoCounts.lean](TwoCounts.lean) contains three additional results.

* `middle_period` proves that $21\cdot4^m\le10x3^m<23\cdot4^m$ and $Q_{2m}(x)=m$ force a terminal period strictly between 0 and $2m$ at a state above 2. It uses the explicit `Loss17` hypothesis. See [Cycles §2](../signed/CYCLES.md).
* `bridge_word` uses the prefix w obtained by omitting the two fixed zero departures in [Bridge (1)](../signed/BRIDGE.md). It proves that the congruence modulo three to the power of the count is equivalent to existence of a positive launch with that prefix and a first visit to 1 two steps later. It works for any count. The lemma `decode` starts with a signed integer and derives positivity from the terminal value and the affine equation.
* `bridge_unique` proves uniqueness of that launch. These two word results have no assumptions on large integer dynamics. The weights in the sum, the estimates for binomial kernels and the asymptotic formula for the basin mass are outside Lean.
