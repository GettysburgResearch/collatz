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
