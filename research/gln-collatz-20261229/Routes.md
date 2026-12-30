# Reuse the source readings and the negative results

**Explore · handoff.** See the [first reading](first-pass/Source.md),
[separating codes](geometry/SourceRoutes.md),
[the three shtuka constructions](intersections/SourceMap.md) and
[the digit-matrix reading](independent/GLSources.md). These are
four views of the same pinned source, with links to the relevant
definitions. No part of the argument below depends on the correctness
of an announced theorem in that repository.

## What was tried

* The [diagonal argument][diag] has two explicit hypotheses,
  [crossing expansion and Cayley routing][rated]. In Collatz one
  would have to prove both estimates for the **same** finite set
  of observations. A routing that preserves the final trit while
  shifting the integer or elapsed clock generally changes the
  summands of [Binary](counts/Binary.md). The
  [chain reading][chain] also suggests testing each source after
  the previous observations have been supplied. The relevant
  new-information estimate here is conditional on the selected
  parity path. It is missing.
* Counting simultaneous constraints led to
  [the lattice bound](intersections/Lattice.md). A row
  on a second orbit or a rotation of the same orbit cannot simply
  be charged again. In particular, for equal-length, equal-weight
  halves the two determinants $2^t-3^k$ and $2^t+3^k$ are coprime,
  but [Pairs](first-pass/Pairs.md) permits exceptional agreement
  with one condition. Conditioning on the first must leave enough
  information in the second. [Five](first-pass/Five.md) is a control
  for any argument using recurrence degree alone.
* Solenoid coding, local scenery at zero and hereditary parity
  boundaries were considered. [PR 252][sol] and [PR 265][tape]
  already handle tape recovery, while [PR 263][overlap] distinguishes
  almost-everywhere affine overlaps from ordinary exact coding.
  [PR 229][scenery] obtains a Haar contribution on failure and
  [PR 239][drift] studies a change of angular scale. Proving a
  singularity for the ambient law alone does not control the
  particular tangent at zero. [PR 226][hered] and [PR 228][period]
  already have strict dimension and periodic-pattern obstructions
  on hereditary cuts. A nonempty set can still satisfy both.
* Exact height controls are needed even for tiny words. For instance,
  if one starts at 1 after allowing unrestricted
  prescribed forward gaps, $(1,3)$ gives $7/8$ and $(4,1)$ gives
  $7/8$. Neither is a legal gap sequence from the odd integer 1.
  Formal rational endpoints do not justify an integer collision.
* The one-step inverse sums of the odd multipliers at exponent s
  on the three trits are $0,3^s/(4^s-1),6^s/(4^s-1)$.
  Their uniform mean is $3^{s-1}/(2^s-1)$, equal to one for
  $s=1,2$ and above one for $s=3$. Raising the power is not a
  free contraction. [OneTrit](individual/OneTrit.md) instead uses
  a shifted harmonic difference and [Scalar](geometry/Scalar.md)
  exploits the drift conditional on the trit.
* A second floor estimate using bins of length $3\cdot2^n$ was
  explored. Each parity word has two representatives prime to three, and
  for a fixed odd count q the images occupy an interval of length
  at most $3^{q+1}+(3/2)^n$. This can bound the occupation of a
  simple trajectory recursively, with a cost for the final n
  terms. Replacing the image length by $2^q$ would give a false
  saving. We used [Peak §5](winners/Peak.md) and the explicit
  survival count of [Binary §4](counts/Binary.md) instead.
* [Further](intersections/Further.md), [Attempts](geometry/Attempts.md)
  and [Paths](independent/Paths.md) retain unsuccessful tests,
  alternative parameters, conditional extensions and obstructions
  found in the separate explorations.

## What would actually suffice

The most direct estimate is the one-sided upper on the path
maximum in [Path §1](counts/Path.md). Equivalently one can work
separately on the two sides of [Split](counts/Split.md).
For reproducible finite experiments the recursion is
$$
 F_0(0)=L_0(0),\quad
 F_t(k)=L_t(k)+\max(F_{t-1}(k),F_{t-1}(k-1))
$$
on allowed states, assigning minus infinity to missing states.
Then $NV_N=\max_k F_{N-1}(k)$. A useful upper would be a family
of explicit supersolutions for this recursion, with terminal
maximum $o(N)$ along even a subsequence. A fixed slope estimate
does not dominate the maximum. The tails in (12) of Binary
dispose of large starts uniformly. The remaining issue is a
coherent bias on the small representatives, including at high
parity counts. Taking an independent random starting integer
loses exactly those representatives.

The maximum always has $\liminf V_N\ge0$. On the all-ones
path $h_t=t$, at $t\ge1$ the only contributing integer is
$2^t-1$, whose residue is 0 or 1 modulo three. The absolute
cost summed over all dates, including t=0, is at most 3.
This path can be inserted as a baseline in a comparison proof.
[check_path.py](counts/check_path.py) compares the recursion
against all 226 admissible paths through t=12 and gives
$V_{13}\approx-0.181024$. This example gives no bound at
later depths.

[diag]: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AbcConjecture/Foundations/DiagonalArgument/Main.lean
[rated]: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AbcConjecture/Foundations/DiagonalArgument/RatedStatements.lean
[chain]: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AbcConjecture/Foundations/Places/VariableEntropy/Chain/Reading.lean
[sol]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SOLENOID.md
[tape]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/critical/supply/AffineCoding.md
[overlap]: https://github.com/GettysburgResearch/collatz/blob/8a2043b029187672a57af94408e5a5afb8490d0d/research/ordinary-dec26/Boundary.md
[scenery]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/weights/SCENERY.md
[drift]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/DRIFT.md
[hered]: https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-closure-20261130/explorer_a/HEREDITARY_COMPONENT_BOUNDARIES.md
[period]: https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/creative/PERIODIC_ACCUMULATION.md

## A direct cancellation attempt on the upper bound

Fix one date and one cutoff in Path. Every selected y congruent
to 2 modulo three has a smaller selected predecessor
$x=(2y-1)/3$. Indeed $Q_t(x)=1+Q_{t-1}(y)\ge Q_t(y)$
for $t\ge1$. Iterating stops at an integer a in residue zero
or one. This partitions the selected set into initial segments
of chains
$$
      y_j=(3/2)^j(a+1)-1,\quad
        0\le j\le l(a)\le v_2(a+1).
$$
Each step departs from an odd integer. The formula follows by
adding one before multiplying, and membership can only be lost
as j grows. The cap $2^t$ also cuts out an initial segment.
The exact contribution is
$$
               -1/a+2\sum_{j=1}^{l(a)}1/y_j .
$$
It is already positive at length one when $a>1$ because
$y_1=(3a+1)/2<2a$. Thus the elementary injection fails to
give a termwise upper. A proof by grouping these chains would
need enough selected singletons, or a comparison across dates.
For example at $t=4,h=3$, $a=7$ and $y_1=11$ are both
selected, and the chain has positive contribution. The example
only tests local cancellation.
