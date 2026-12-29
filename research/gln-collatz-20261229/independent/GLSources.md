# Source map beyond the headline GL claims

**SOURCE-QUALIFIED.** These are readings from the pinned public
[constantterm/gln revision](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451).
The source paths below are relative to that revision. I examined the
statements and selected proof bodies listed here. I did not rebuild the
development, verify its interfaces globally, or import an unverified
claim into a proof about Collatz.

## 1. Infinite digit machines and arithmetic poles

The last main clauses of [Results/Main.lean](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean)
include a p-curvature theorem. [PCurvature/GrothendieckKatz/Final.lean](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/GrothendieckKatz/Final.lean)
reduces its displayed variants to a line theorem.
[PCurvature/Conditional.lean](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Conditional.lean)
assembles an irreducible case, algebraic monodromy, a hull theorem and
a units condition. Follow that last condition through
[Units/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Units/Main.lean) to
[Units/Eigenvalues/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Units/Eigenvalues/Main.lean).
Its route is via Frobenius eigenvalue ratios. It uses a class of
geometric coefficient arrays, a dual basis and an overconvergent orbit.

The key reusable definition for finite output questions is
[Units/Defs](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Units/Defs.lean). The index set of a
machine may be infinite and the field is $\mathbb C_p$. Every digit is
a matrix bounded entrywise by a function of the **target** index tending
to zero outside finite sets. The initial row is null, the final column
bounded. This definition is substantially stronger than just supplying
a countable automaton with an input-dependent stopping rule. Its
additional integral condition concerns the traces of all nonempty words,
encoded at each length using scaled sums of characters. The finite
output obstruction in [CompactMachines](CompactMachines.md) does
not need that additional condition.

* [Units/Automata/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Units/Automata/Main.lean)
  constructs sums, products, coordinate renamings and an adder. The
  adder itself has two carry states. This permits any fixed list of
  Collatz steps to be tested. There is no closure rule here giving
  unconstrained transitive closure of an automatic relation.
* [Units/GeometricArrays/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Units/GeometricArrays/Main.lean)
  works with multiplication of power series by summing coefficients on
  the appropriate antidiagonal. A repeated substitution with an
  unbounded iteration index needs a separate proof.
* [Units/GaussDworkTraceFormula/DworkAutomaton](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Units/GaussDworkTraceFormula/DworkAutomaton.lean)
  is particularly instructive. The matrix from i to j for digit d
  contains the coefficient at $pj+d$ of $X^i\theta$ multiplied by
  $\kappa\rho^{i-j}$ (there is also a reversed-digit variant).
  Geometric coefficient decay of $\theta$ gives a uniform target bound
  $|\kappa||\rho|^j$. Multiplication of words keeps the same boundary
  weights and replaces the series by a product along powers of p.
  Check **both** endpoint weights before using this trick for an
  infinite Collatz carry graph. A small transition matrix is useless
  if its terminal column has to undo all the decay.
* [Units/Borel/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Units/Borel/Main.lean) sums
  matrices of words of a fixed length n with weights $\alpha^a$, where
  a is the word value and $\alpha^{p^n}=\alpha$. Powers of the twist
  then enumerate longer digit words with the same weights.
  [Units/BorelDwork/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Units/BorelDwork/Main.lean)
  uses an entire determinant, its logarithmic derivative and bounded
  arithmetic data for the traces. This concerns a strong analytic
  continuation and height package. An integral Taylor series with
  a single rational p-adic value falls short. See the project's prior
  [PR 175 attempt](https://github.com/GettysburgResearch/collatz/pull/175).

A concrete open path is to construct the separated basin coefficient
by a sum over all first visits to 1, with a genuinely uniform compact
digit operator after the time variable is eliminated. Naive operator
sums over growing computation lengths do not suffice. Prior all-base
nonautomaticity is [PR 200](https://github.com/GettysburgResearch/collatz/blob/eb91086951b66923787f696801f0c3ca52a0077d/research/regularity-rigidity-20261124/AUTOMATA.md)
and prior binary/ternary dilation consequences include
[PR 238](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/labels/AUTOMATIC.md).

## 2. A period bound at the prime two

[AnabelianGeometry/ProPReciprocityLaw/PrimeTwo/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AnabelianGeometry/ProPReciprocityLaw/PrimeTwo/Main.lean)
incorporates a one-disc bound among several hypotheses.
[PeriodBound/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AnabelianGeometry/ProPReciprocityLaw/PrimeTwo/PeriodBound/Main.lean)
and [NormalisedTower/DyadicPeriodBound](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AnabelianGeometry/ProPReciprocityLaw/PrimeTwo/PeriodBound/NormalisedTower/DyadicPeriodBound.lean)
feed a more general [Bound/Assembly](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AnabelianGeometry/ProPReciprocityLaw/Bound/Assembly.lean).
Its wide period bound has the rough shape
$\rho\le C(\delta+1)^d\dim U$, where d bounds a transcendence degree
and $\rho$ measures a quotient spanned to controlled local index by
Galois translates, not the length of a binary orbit. The assembly
combines a cut, nearby conjugates, agreement of readings and a rank
bound. See [Bound/Window/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AnabelianGeometry/ProPReciprocityLaw/Bound/Window/Main.lean)
for the common-image argument and [Bound/Rank/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AnabelianGeometry/ProPReciprocityLaw/Bound/Rank/Main.lean)
for reduction to chain data.

Possible transfer. Use different exact legal readings to expose the
same projected integer, with a separation modulus and a rank cost.
An array of arbitrary parity words has no evident algebraic family
with bounded d, or a supply of conjugates of one ordinary launch.
Even the word “period” has a different meaning here. Replacing that
supply by independent launches would erase the main issue.

## 3. Product entropy and recovery from many votes

The [MonodromyGroup/Entropy](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/MonodromyGroup/Entropy)
directory under Reciprocity/FontaineMazur uses a complete metric
lattice with a valuation. [LevelClosure](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/MonodromyGroup/Entropy/LevelClosure.lean)
balances a linear size penalty against a relative defect and constructs
a minimizing hull. [NearlyFlatPiece](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/MonodromyGroup/Entropy/NearlyFlatPiece.lean)
sums relative losses across geometric levels. [SublinearBound](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/MonodromyGroup/Entropy/SublinearBound.lean)
forms many products, seeking a piece of small normalized loss.
[Majority](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/FontaineMazur/MonodromyGroup/Entropy/Majority.lean)
constructs an at-least-j subspace on copies, with a binomial recursion
and a variance estimate. A useful design principle is to duplicate
**only conditionally independent auxiliary coordinates** and preserve
the common target as a separate factor. Repeated inverse branches
sharing a low-bit source are not independent samples of the next color.
A real candidate must specify the finite parallel experiment and a
means to read the color from the auxiliary coordinates.

## 4. Digit carries and Gaussian identities

[AbcConjecture/Foundations/JetTheory/DigitChart/RemovingCarries](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AbcConjecture/Foundations/JetTheory/DigitChart/RemovingCarries.lean)
uses uniform residue coordinates in its linear chart comparison.
[BandMoments/DigitBandVariance](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AbcConjecture/Foundations/JetTheory/BandMoments/DigitBandVariance.lean)
treats a squared remainder, with a rotational invariance step.
[WittJets/ExactJets/DigitBandSums/SteinIdentity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AbcConjecture/Foundations/WittJets/ExactJets/DigitBandSums/SteinIdentity.lean)
uses copies to derive a Stein identity under $p\ge3$.
Uniform independent input digits and a single fixed positive integer
must be distinguished. This also guards against silently applying the
last lemma at the prime 2. [The diagonal argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AbcConjecture/Foundations/DiagonalArgument/Main.lean)
combines specific rated expansion and routing hypotheses into a
contradiction. I have no corresponding verified pair of estimates
on the nonuniform graph of Collatz predecessors.
