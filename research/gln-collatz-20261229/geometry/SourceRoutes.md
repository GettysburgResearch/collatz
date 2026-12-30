# From code congruences to orbit counting

**Explore · SOURCE-QUALIFIED reading, 29 December 2026.** All file links below point into
[constantterm/gln, 9924a353b78b2920c20fdf585ae0e302d6206451](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations).
These are statements and proof patterns observed in the source, without a Lean replay
or an audit of its definitions against the advertised conjectures. None of the Collatz
arguments in this directory assumes its RH or automorphy claims.

Use the Collatz shortcut $T(2n)=n$, $T(2n+1)=3n+2$ on positive integers. The actual
analogy of greatest interest concerns uniformity in *powers* of an observable.
An estimate for each fixed exponent, with the error allowed to depend on it,
can lose the entire conclusion when the relevant return goes to infinity.

## The chain of implications and which hypotheses matter

1. [Defs/Code](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/Code.lean) packages a flow $Z$ with a real position
   homomorphism, prime classes with positive escaping positions and a translated
   **equidistribution hypothesis**. The additional independence property rules out
   common positive powers of distinct classes. A code has a nonconstant, uniformly
   continuous family $A(z)$ of subobjects, height $O(\exp(\operatorname{pos} z))$,
   disjoint effective prime divisors of degree one, and a local congruence.
   Its strengthened Lipschitz bound is simultaneous for every base position $z$
   and **all** positive powers of the same prime once the prime is sufficiently far
   out. Faithfulness rules out an invisible element in the zero-position subgroup.
   In particular the code here is much richer than a dimension bound on matrices
   indexed by parity words.
2. [Defs/TensorSubobjectAxioms](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/TensorSubobjectAxioms.lean) defines
   disjoint supports using countable sets of sites and permutations. Independent
   tensor ranks multiply, and their degrees satisfy a Leibniz identity. The
   slope bound on quotient pieces also belongs to the world of hypotheses.
   The graph volume defines a local length. The normalized failure to add ranks
   defines the distance at a divisor. Replacing all these operations by cardinalities
   of unrelated residue classes would discard the very hypotheses used later.
3. [Theta/Defs](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/Defs.lean) uses Taylor jets at marked points, sections
   subject to marks, evaluation images and a Cauchy matrix. [Theta/Main](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/Main.lean)
   links the separation of marks and choice of scales to a faithful limiting code.
   [Statement/MainTheorems](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Statement/MainTheorems.lean) gives an abstract
   interface, including two stages of rescaled limits in Theorem B. The code and
   its graph estimates precede the orbit count. A translation-invariant limit
   in which the marks collapse has no such consequence.
4. [Orbits/Congruence](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/Congruence.lean), especially
   `Lipschitz.mean_le`, `le_mean` and `tendsto_dist`, is a good short path into the
   argument. The place distribution above $p$ is weighted by divisor order.
   The Lipschitz bound transfers to expressions and controls the mean distance
   to every prime-power translate. In the reverse estimate one uses translates
   by **inverse** powers. Their heights decrease exponentially in the position,
   as does the divisor scale. A Liouville inequality and the local triangle
   inequality give the opposite comparison as the scale goes to zero.
   Thus the random specializations almost preserve the distance between any
   two fixed global expressions. Concentration of the code under shifts and
   preservation of its ability to separate points are distinct requirements.
5. [Orbits/ExactReturn](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/ExactReturn.lean) converts those estimates
   into exact periodicity. Its lemma `measure_no_difference` turns small bad
   measure at each power into simultaneous availability of every lag as a
   difference of good powers, outside a small exceptional set. The difference
   operation eliminates the starting power. Absence of small subgroups and
   compactness of bounded position windows exclude short stabilizer elements.
   Nearest subgroup elements to successive powers then multiply consistently,
   and the same absence of small subgroups makes the residual error trivial.
   [Orbits/Primes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/Primes.lean) assembles this for the period
   subgroup of a place. Importantly the result there is an existence statement
   for a place for each sufficiently large prime. It does not say that an
   arbitrary previously fixed place receives exact returns.
6. [Orbits/Bezout](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/Bezout.lean) first bounds an excess rank.
   Two disjoint profiles with complementary total mass give section spaces
   intersecting in zero and having ranks summing to the available rank.
   Taking multiples at independent sites loses at most the sum of the heights.
   The same excess pays for independent local crossing tests on distinct
   closed orbits. The bump height bound contains a quadratic error, leading
   to a main term with the square of the bump integral.
7. [Orbits/WeilInequality](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/WeilInequality.lean) explains two
   different square-root effects. A small per-orbit loss in `Crossings`
   is recovered by first bounding total orbit mass in a compact window at
   scale $X$ by $O(X)$, then paying $O(X^{-1/2})$ per unit mass.
   Separately, a proper power at position at most $L$ comes from a primitive
   period of position at most $L/2$. Independence prevents multiple primes
   from charging the same primitive orbit, and the period count therefore
   makes this contribution sparse at scale $\exp(L/2)$.
   [Orbits/Theorems](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/Theorems.lean) combines the steps to
   deduce the one-sided smoothed prime bound. This is a weighted correlation
   at translated arguments, not an assertion of positive semidefiniteness
   of an arbitrary sum-index matrix.
8. [Orbits/Converse](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/Converse.lean) additionally assumes a
   smoothed Riemann-type error to control orbits or primes without a good
   match. Its use in `good_primes` is downstream of that extra input.
   [Assembly/CurveTheorems](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Assembly/CurveTheorems.lean) states the
   abstract code-to-curve interface. [Theta/WeilInequality](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/WeilInequality.lean)
   is a separate route from sufficient flow bounds back to number fields.

## What to transport and where the formal analogy fails

* **All-power control.** For multiplicative towers an ordinary comparison
  typically has error growing with the power. Multiplication by three on
  a 2-adic unit coset is equidistributed in a suitable subgroup, but
  a density-one statement about consecutive comparisons on that tower
  does not bound every lag by the same error. In addition, the additive
  group of 2-adic integers has arbitrarily small nontrivial subgroups.
  One could instead test every character in a separating family, keeping
  track of how the estimate deteriorates with the conductor.
* **Marking the source.** The ratio of slopes of two Collatz words is
  an element of the group generated by 2 and 3. The affine intercept is
  essential, since the two chronological orders 01 and 10 have the same
  slope but differ by $1/4$. The full affine group is noncommutative,
  and the height of an integral predecessor under an inverse branch
  need not decay. A path to an analogue of step 4 needs a genuinely
  contracting inverse coordinate and a proof that it retains the positive
  integer launch after the limit.
* **Independence.** Returning words that repeat a shorter word explain
  one loss of half the exponent, but this alone says nothing about
  primitive words of positive rational cycles. To transplant step 6
  one would need simultaneous local conditions, on the same words,
  known to be independent in one ambient space. Mixing the launch
  across two tests is insufficient.
* **Weights.** The positive prime sum is bounded from above by using
  a nonnegative bump. In the signed parity form of the companion
  Inertia note the Fourier polynomial appears squared without
  conjugation and its coefficients have phases. A direct application
  of the orbit bound to it is unsupported. An intermediate realization
  as a rank loss, or a separate sign argument, would be needed.

These observations do not assume any transfer of the GL statements to Collatz.
