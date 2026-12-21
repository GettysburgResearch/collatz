# Finite dictionaries and the number of minima

**Research of 21 December 2026. PROPOSED written theorems for
independent review.** These two arguments leave open escape
with more general parity words and cycles with many minima.
The analytic arguments have not been formalized.

## 1. Repeated words at unrelated positions

[Dictionary](DICTIONARY.md) claims a uniform finite obstruction.
Given fixed $b,C$, take any $D$ consecutive blocks beginning at
the launch, of lengths between $h$ and $Ch$, in any order from
a dictionary of size $b$. For sufficiently large fixed $D$,
$h\ge D$ and launch $\le2^{Ch}$, a state must repeat. The proof
works with polynomials in the block multipliers. A valuation
argument turns the exact transport of intercepts into a formal
identity by weight. This recovers the actual state from a finite
suffix of the labels.

* [Exponential substitutions](MORPHIC.md) allows short images
  to have weight zero and uses repeated factors of unbounded
  weight. The application includes positive rationals with odd
  denominator. See §3 there for prior automatic and substitution
  results and limits.
* [Substring counts](FACTORS.md) gives a dichotomy between
  superlinear factor complexity and long periodic portions.
* [Circle rotations](ROTATION.md) excludes every single-interval
  coding, separating good rational approximations from the
  bounded powers case.

## 2. Cycle length and search

[Orbit](ORBIT.md) gives the proposed bound on the least positive
shortcut period $P$ in terms of the number $m$ of local minima,
$$
         P\le\exp\big(O(m(\log\log m/\log m)^2)\big)
$$
for large $m$. The same estimate bounds the time to list all such
cycles with at most $m$ minima. It also improves the lower bound
on mismatches on individual escaping paths. The constants are
too large for useful numerical exclusions.

1. [Eliminate](ELIMINATE.md) deletes many coordinates with
   cofactors until a gap occurs at an index of order at most
   the square root of the initial dimension. One long terminal
   piece suffices for the height proof.
2. [Wedge](WEDGE.md) builds a hyperplane from the gap, keeping
   track of the local forms and the sum of the log bounds.
3. [Grid](GRID.md) puts a different set of weights at every
   size in a single auxiliary polynomial. The grid lemma
   forces a nonzero derivative. The product formula rules it
   out when there are too many sizes.

## Verification boundary

Run `bash scales/check.sh` from the research directory with Lean
4.24.0 on PATH and compiled mathlib v4.24.0 and its dependencies
on LEAN_PATH. The script compiles in a temporary directory and
runs the standard-library Python checks.

* [Eliminate.lean](Eliminate.lean) proves the simultaneous row
  elimination, size and divisibility bounds given the nonsingular
  minor and selected rows. [Height.lean](Height.lean) proves the
  nonzero replacement and the primitive height bound given the
  determinant valuation bounds. The earlier [Cut](../flux/Cut.lean)
  proves the conversion from bounds on exceptional windows to
  switch counts. These are finite pieces of the second argument.
* [Exact arithmetic checks](check_exact.py) exercise cofactors,
  exterior coordinates at all three places, primitive normalization
  and the final boundary identity on the trivial cycle. They are
  small tests. They cannot check either Subspace Theorem argument
  or the limiting constructions.
