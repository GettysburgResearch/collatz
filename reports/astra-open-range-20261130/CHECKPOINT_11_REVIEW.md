# Checkpoint 11: the complete universal square criterion in the local Lean kernel

The nine-hour pass is still active. **Collatz remains open.** This checkpoint removes the written-composition dependency from the universal square criterion; it does not establish square compatibility itself.

## The exact statement now compiled locally

[FullSquareCriterion.lean](../../research/astra-open-range-20261130/explorer_b/FullSquareCriterion.lean) imports the locally checked SquareCompatibility module and Std. Its final theorem literally states
\[
 (\forall n\in\mathbb N,\ n>0\Rightarrow \exists t,\ T^t(n)=1)
 \quad\Longleftrightarrow\quad
 (\forall n\in\mathbb N,\ n>0\Rightarrow
   ((\exists t,\ T^t(n)=1)\Longleftrightarrow
    (\exists s,\ T^s(n^2)=1))).
\]
Here \(T(n)=n/2\) at even inputs and \(T(n)=(3n+1)/2\) at odd inputs. The two hitting times are independent. The code proves the required edge invariance of the literal hitting predicate, including the return from the successor of 1. There is no additional descent, density, analytic, finite-verifier, or termination premise hidden in the final statement.

The author compiled the files. The coordinator then copied their exact bytes into a fresh module directory, rebuilt SquareCompatibility.olean there, and compiled FullSquareCriterion.lean with that directory as LEAN_PATH. Both commands succeeded using Lean 4.36.0, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9. Explorer A and Explorer C also independently reconstructed the mathematical argument and checked its actual statement.

| New selected declaration | Axioms reported by the local build |
| --- | --- |
| FullSquareCriterion.square_implies_tripling | propext, Classical.choice, Quot.sound |
| FullSquareCriterion.tripling_implies_constant | propext, Classical.choice, Quot.sound |
| FullSquareCriterion.positive_collatz_iff_square_compatibility | propext, Classical.choice, Quot.sound |

These are conditional/equivalence theorems, not a declaration of unconditional convergence. The cumulative selected local Lean root count is **43**, with the two PR224 roots still counted separately. This is a count of fresh local verification roots, not of mathematically novel ideas. [Exact replay record](CHECKPOINT_11_REPLAY.json).

## How the full composition avoids an external descent premise

The [compact proof and provenance note](../../research/astra-open-range-20261130/explorer_b/FULL_SQUARE_CRITERION.md) gives the complete route. The previous polynomial square collision supplies tripling invariance for odd multiples of \(3^7\). Under universal square compatibility, raising any odd multiple of three to the eighth power reaches that guard. Eight tripling comparisons and the square identities at the endpoints then give tripling invariance for every odd nonunit.

For an odd ternary unit \(x\), set \(y=x^{128}\). The kernel checks \(y=1\bmod512\) and \(y\bmod9\in\{1,4,7\}\). The corresponding choices \(e=108,364,236\) give
\[
                  2^e y=1\bmod9,\qquad
                  3^e y=369\bmod512.
\]
The odd multiple of three \(w=(2^e y-1)/3\) has an ordinary path to \(y\). Tripling at \(w\), the identity \(f(2^e y-1)=f(3^e y-1)\), and the equal-grade adjacent merger at 368/369 connect \(f(y)\) to \(f(3^e y)\). Nonunit tripling removes the excess powers of three. Repeated square compatibility at \(x\) and \(3x\) transports this equality back to \(f(x)=f(3x)\). Even inputs halve.

The remainder is a local formalization of the elementary [PR146 three-ray descent](https://github.com/GettysburgResearch/collatz/blob/6863d298187af8b2619efbf78cc4b0aa8e627393/research/upper-bit-mergers/THREE_RAY.md), rather than an appeal to its truth. With \(G(v)=f(v-1)\), ordinary edges give \(G(2h)=G(3h)\), and tripling gives \(G(8h)=G(9h)=G(4h)\). Four small ternary phases reach one of two adjacent-merger classes at odd \(h\); even \(h\) halves. Thus \(f(4h-1)=f(h)\). Strong induction, using the ordinary descent of \(4h+1\), proves constancy on every positive input.

The narrower three-family criterion in checkpoint 10 remains a separate result with its written PR146 stabilized-descent composition and independently replayed finite certificate. The new file formalizes the universal criterion, not that narrower statement.

## A finite quadratic charge, separately verified

[Rational square charges](../../research/astra-open-range-20261130/explorer_c/RATIONAL_SQUARE_CHARGES.md) gives a bounded finite comparison for any exact ordinary invariant label. Each tripling failure at an odd multiple of nine forces a square-compatibility failure at one of finitely many positive rational polynomials of the input, of degree at most two. Consequently
\[
 \#\{x\le X: x\text{ odd},\ 9\mid x,\ f(x)\ne f(3x)\}
 \ll \#\{n\le C X^2:f(n)\ne f(n^2)\}.
\]
The finite comparison itself uses no asymptotic component estimate.

The construction allows odd-denominator rational anchors, but every square test in its conclusion is at a positive integer. Exact affine lifting takes the certified finite rational words to integer families. Their two square trajectories meet because the difference in odd grades cancels the ratio of the quadratic leading coefficients. A finite graph then connects the low ternary-valuation cases to the original 67/201 comparison.

The coordinator reviewed the written proof and standalone verifier and reran it locally. It recomputed **162** rational word witnesses and verified graph connectivity for all **243** square-unit residues modulo 729. Its largest anchor denominator is 729, largest numerator is 108397, and largest certified clock is 33. The clipping of high graph vertices is justified by a bounded list of explicit high-weight connections; the large-valuation case uses a fixed identity instead of an unbounded number of exchanges. Thus both polynomial size and bounded multiplicity hold uniformly.

The stated reciprocal-divergence consequence additionally imports the explicitly pinned historical odd-tripling harmonic obstruction and finite-affine reduction. Under failure of Collatz it yields divergence of the square-failure sum with weight \(n^{-1/2}\). This frequency conclusion is weaker than checkpoint 10's near-linear logarithmic subsequential count obtained using Paper 225. Its distinct contribution is the explicit finite quadratic charging argument.

## Remaining research target and evidence boundaries

No square-failure upper bound, one-way square closure, or actual root-to-square fate comparison has been proved. The team continues to investigate those interfaces and other possible global arguments. The new complete local kernel theorem narrows the verification gap; it does not remove the mathematical closing gap.

The outside-only Mazur build and the written analytic inputs in earlier checkpoints retain their explicitly recorded status. They are unnecessary for the universal equivalence compiled here. Repository integrity validation checks the complete frozen source tree and its bounded regression gates; it is not evidence for an unproved infinite premise.

## Previous publication identity

Checkpoint 10 was published as ad8fdad5eb1c43eb1cdab01ebee2d0bd078832b3, with tree c07120d2488c7b8568f1e89211c9e7f4827a2e85. That tree exactly equals the locally validated commit eb2f68c3fc9e98183da409c3aa02bd7e45ee3eaf. All 11 commands in its clean complete-tree validation passed. [Checkpoint 10 integrity receipt](CHECKPOINT_10_INTEGRITY.json).
