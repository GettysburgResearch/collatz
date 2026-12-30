# What transfers from constantterm/gln?

This is a source reading of [commit 9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451),
29 December 2026. Paths in the links below are pinned to that revision.
None of its mathematical claims is an assumption in the Collatz notes.

## How much of the announcement can be checked here?

The [README](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/README.md) describes the claims. The [comparator configuration](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/comparator.json)
separates Challenge from Results.All, lists 3,858 theorem names
(including auxiliary statements), and allows the usual propext,
Classical.choice and Quot.sound. There are 129,497 Lean source files,
about 18.2 million newline characters. A simple textual import traversal
from Results.All reached all except Challenge.lean. A token scan found
516 occurrences of the word sorry in Challenge.lean, and no standalone
sorry, admit, axiom or native_decide in the other Lean sources.
This is **not** an axiom report. Macros, elaboration, dependencies,
build environment and exact types still matter. I have not compiled or
kernel-replayed this Lean 4.34.1 development, run its comparator, or
established that the custom definitions encode every advertised theorem.

A particularly concrete spot check is [Results/Main.lean, lines 111–137](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L111-L137).
There is a theorem called words with existence and comparison clauses,
a Ramanujan/Selberg bundle, and a theorem whose final conjunct is
literally the root RiemannHypothesis. The latter conjunct lies **outside**
the implication about local Langlands data. Follow its proof term
GaussianFoundations.Main.riemann to [RiemannHypothesisAndCodes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/RiemannHypothesisAndCodes.lean),
then [Assembly](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Assembly/RiemannHypothesis.lean),
then [Theta/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/Main.lean).
This matters because a theorem merely saying suitable data would imply RH
would leave existence open. Reading the actual exported proposition
settles that narrow question about its shape. It does not settle correctness.

If auditing it next, independently pin the compiler, dependencies and
source revision. Build the solution, replay the comparison against a
trusted challenge, and inspect the axioms of a separate projection of
the root RH statement. Check the more specialized dictionaries and their
nonemptiness separately. One projection cannot certify the entire list.

## Four ideas and their limits

1. **Faithful limiting codes.** In [Code](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/Code.lean)
   and [Theta/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/Main.lean), large
   matrices and separating marks feed a rescaled ultralimit. The target
   has a Lie flow and a faithful Lipschitz code. The assembly uses
   independence of prime data and a separate codes-to-Weil implication.
   For Collatz, multiplying the slopes forgets the order. The maps
   $x/2$ and $(3x+1)/2$ in opposite orders differ by $1/4$.
   [Rank](Rank.md) asks what it costs to retain the affine translation
   in an actual representation. The obstruction is to one linear readout
   of the whole product. It leaves room for intermediate observations.
2. **Near returns versus exact returns.** [ExactReturn](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/ExactReturn.lean#L63)
   has a useful elementary lemma. If the bad set at each date has
   measure at most $\varepsilon$, then except on a set of measure
   $4\varepsilon$, every nonnegative lag is a difference of good dates.
   For lags up to K, failure for one lag forces at least K/2 bad dates
   among the first 2K dates by counting the K pairs. Integrate and
   take the increasing union. The surrounding argument also uses
   separation and the absence of small subgroups in a Lie group.
   The 2-adic integers have arbitrarily small open subgroups, and a
   measure exception can contain the very launch in question. [Itineraries](Itineraries.md)
   shows how far even exact gap data can be from integrality.
3. **Intersection accounting.** [Shtuka](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Defs/Shtuka.lean)
   packages subspaces indexed by linear forms and profiles. It asks
   that taking a maximum of profiles correspond to intersection, and
   provides complement and addition rules. [Bezout](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/Bezout.lean)
   relates local crossings to rank and height costs. The relevant question
   here is whether the two congruences of [Pairs §7](Pairs.md) can hold
   for the same words. Separate counts cannot do it. The analogy supplies
   no verified Collatz version of these axioms, and I am not identifying
   this definition with any other author's absolute shtuka.
4. **A sign constraint on a form.** The [Lefschetz clauses](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Defs/Lefschetz.lean)
   and the Weil-bound route suggest tracking the sign of a quadratic form
   instead of trying to bound each orbit statistic separately. [Inertia](Inertia.md)
   constructs the form directly from shortcut parity. A single exception
   forces arbitrarily many bad directions, including after any fixed-rank
   correction. A uniform bound on the remaining negative spectrum would
   prove the conjecture. The missing step is a bound on a signed Fourier
   sum with its phases intact. No prime independence or automorphy input
   is justified for this sum.

## Most useful experimental controls

Any proposal to use an affine trace should identify how it avoids
[Rank §2](Rank.md). Any argument that detects an integer cycle from
high recurrence degree plus very large cancellation should be run on
[Five](Five.md). A proof from many paired near returns must explain why
it distinguishes a rational orbit with prescribed gaps from one integral
orbit. A criterion depending only on independent random parity bits
must explain its control of an individual positive starting integer.
