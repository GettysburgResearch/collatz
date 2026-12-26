# Why polynomially many edits would matter for ordinary Collatz

**Proposed bridge to the project's ordinary prediction program.** This note has two parts. First, the P-complete examples in [ThreeUnitReturn.md](ThreeUnitReturn.md) and [AllFour.md](AllFour.md) can be arranged to use very weak input reductions. Second, if the number of edited arguments can be brought from $2^{O(n^\eta)}$ down to polynomial in $n$, a general transfer gives hardness for ordinary trajectory observations. A transfer to either single ordinary deadline question is conditional on the project's earlier single-query result.

## 1. The launch reductions can be projections

A logspace-uniform projection sends each bit of an output string to a fixed bit or a copy of a specified input bit. The length and wiring at each input size must be computable in logarithmic workspace with no input values. We allow separate constructions for each source language. Take any language in P and fix a deterministic polynomial-time machine for it. At each size use its usual polynomial-size Boolean computation tableau, in topological order. A tape cell at the next time is obtained by a fixed Boolean function of a bounded neighborhood of preceding cells, including the head and control symbols. At a halting configuration keep the machine stationary. A final Boolean tree tests for acceptance. Time and tape indices, bounded local gate numbers and the indices of predecessors use logarithmic space. The input-dependent constants are the input bits, with complements obtained by fixed NOT gates. Thus the padded circuit record string used in *ConstantCorrection* has a projection description. Specifically the two constant-gate labels can be 00 and 01, and a variable input changes only their last bit. Choose the publicly known parameter $P$ large enough for the gate count and record size. Every extra gate is a copy of the last value or fixed padding as before.

We give two harmless variants of the maps. The projections require no arithmetic on the variable input bits.

### Three-unit edits

In *ThreeUnits* and *ThreeUnitReturn* let $d_i$, $0\le i<P$, be the bit positions of the original circuit field, indexed from the least significant end. Replace its numerical value by
$$
                           v=\sum_{i<P}d_i\,2^{5i}.
$$
Extract the field by these positions and require zeros in the gaps. The launch is
$$
              x_0=6\cdot 2^{N-3}+5+24v .
$$
The high term and constant 5 use disjoint positions. Every $d_i$ is copied into positions $5i+3$ and $5i+4$ of the ordinary binary expansion. They do not overlap. The launch still has length $N$ for large $P$, and the smallest gap between initial $z$ values is unchanged.

The relative width of the launch band is now $O(2^{5P}/2^N)$, still negligible after normalizing out the common growth. In *ThreeUnitReturn* the error at release is less than $2^{11P}$ for large $P$, giving error below $2^{100P}$ throughout $128P$ steps exactly as needed. No change to the return rule, support exponent or three-unit bound is needed. For the parity mode take the circuit for the given language, since the final exchange gives odd output on acceptance. For descent use its circuit to select release on acceptance.

### Simultaneous deadline and halting tests

In *AllFour* write $M=2^h m$ with $m$ odd and choose a fixed integer $r$ with $2^r>m$. Now take
$$
             v=\sum_{i<P}d_i\,2^{ri},\qquad
             b\text{ sufficiently large that }2^r Gg^b<1.
$$
Use the same P center $A$ and schedule with this $b$. Let $\rho$ be the residue of the P growth grid reduced modulo $2^h$. Choose the least positive $x_{\rm base}\ge A+M$ in the growth grid satisfying
$$
                  x_{\rm base}\equiv\rho\pmod{2^{h+rP}}.
$$
There is one class modulo $M2^{rP}$ by coprimality of $m$ and 2. All these constants depend only on size. Their binary expansions have logspace generators by the uniform arithmetic used in *ConstantCorrection*. To implement the extra congruence, first fix the low residue $\rho$, then determine the coefficient of $2^{h+rP}$ modulo the constant $m$, then round up in the resulting progression.

Use $x_0=x_{\rm base}+Mv$. The $r$-bit blocks starting at positions $h+ri$ were zero in the base. Each now contains either zero or the constant $m$, according to $d_i$. Every output bit is a constant or a copy. The initial offset above $A$ is positive and at most $M(1+2^{rP+1})$, absorbed by $2^rGg^b<1$ in the contraction-index check. The distance of $A$ from the length boundary is still larger than this error. All other grid proofs apply unchanged. For parity complement the machine's output by a fixed final gate, since the contraction case gives even output. This modification leaves the H mode untouched.

In particular the hardness holds under nonuniform $\mathrm{TC}^0$ many-one reductions and also under deterministic logspace reductions. The claim of uniformity for the projection wiring here is logarithmic space.

## 2. A transfer theorem for polynomial support

For $T$ the ordinary shortcut, suppose a map $W$ on positive integers satisfies
$$
 \#\{x<2^m:W(x)\ne T(x)\}\le \operatorname{poly}(m).
$$
Suppose also that every length-$n$ input followed for $n$ steps under $W$ stays within a fixed polynomial bit bound $p(n)$, which we take at least $n+1$. A constant additive perturbation has this property. We allow arbitrary positions of the edits.

**Unconditional, with advice.** Both $W$ deadline questions reduce by nonuniform $\mathrm{AC}^0$ postprocessing to bits of the **single ordinary trajectory from the same input** through the same deadline. To see this, supply as advice the polynomial list of changed arguments below $2^{p(n)}$ and the first $n$ iterates from each such argument under $W$, stopping an advice path if it exceeds the bit bound. A special overflow symbol suffices, since such suffixes cannot be used at a reachable time. Given the input's ordinary trajectory, test equality with every edit at every date in parallel. Choose the earliest equality before the deadline with a conjunction excluding all earlier matches. If there is none, use the original trajectory. Otherwise use the ordinary prefix and the stored trajectory suffix from the matched edit. These operations are parallel comparisons, selection by a Boolean mask and Boolean disjunctions, so even the entire resulting trajectory is in the stated postprocessing class. For first descent compare all selected integers against the input simultaneously.

An immediate consequence is that nonuniform $\mathrm{TC}^0$ hardness for P of either modified decision implies P-hardness of the ordinary polynomial-horizon trajectory problem under nonuniform $\mathrm{TC}^0$ truth-table reductions. The queries here refer only to individual bits of one ordinary trajectory. No claim about deciding hard advice uniformly is needed.

**Uniform alternative.** Assume the edits below each bit bound and their images can be listed in deterministic logspace. Obtain in parallel the ordinary trajectory from the launch and, for each possible edit $e$, the ordinary trajectory from $W(e)$ through time $n$. Ignore origins past the bit bound and restart only at reachable images. Prefixes stay polynomial in length because the ordinary shortcut gains at most one bit per step. A logspace postprocessor keeps an index for the current ordinary trajectory and a relative time. If the current value is an edit $e$, the next step restarts at $W(e)$ at date zero. Otherwise advance the index within that trajectory. Reading any requested bit, comparing to the launch or an edit, and maintaining the clocks use only logarithmic work space. One can also use polynomial-size branching programs by expanding this bounded computation into its configuration graph.

### Conditional single-query consequence

[PR 258, at f06ded6b](https://github.com/GettysburgResearch/collatz/blob/f06ded6be2b64010ec554a5057154bbed834d8fb/research/stream-rank-20261222/README.md) proposes compiling a fixed polynomial list of polynomial-horizon ordinary trajectory observations with deterministic branching-program postprocessing into one ordinary parity or one ordinary first-descent instance. Under that proposal the advice version above gives a nonuniform $\mathrm{TC}^0$ many-one reduction to either ordinary problem. Indeed the displayed Boolean postprocessing uses polynomially many iterated conjunctions and disjunctions at constant depth, readily expanded into a polynomial-size formula and then a branching program. Its extra constants are just part of the size advice. Only one variable ordinary launch is supplied.

The uniform alternative fits the reusable-random-string version of that proposal when the edit lists have the stated logspace constructors. This does not supply deterministic uniform single-query preprocessing.

Thus achieving the same type of weak hardness as §1 with a single fixed map whose edited support is polynomial in bit length would already transfer to the ordinary problem in the specified reduction model. The quantifier matters. A family of constructions indexed by arbitrarily small fixed $\eta>0$ does not give that polynomial bound. The current examples do not establish ordinary P-hardness.


## 3. Finite checks

Run **check_support.py** with the other scripts in this directory. For both projection schemes the script checks the exact integer blocks of every 10-bit field. For a sample map made by 63 disjoint odd swaps it compares the two reconstruction algorithms against direct trajectories from the first 4,096 launches. Of those, 1,934 encounter an edit before their actual binary-length deadlines. The checks concern the projections and reconstruction, not the conditional single-query compiler.
