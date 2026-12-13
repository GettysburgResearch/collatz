# Sparse forcing and effective bounds

All files here are proposed written mathematics. The shortcut is
$T(2u)=u$, $T(2u+1)=3u+2$. Universal convergence is open.

* [Actual endpoints](ENDPOINTS.md) gives the applications. For
  example, take a prefix with b odd departures, a bounded number
  of repeated words of total underlying length $o(b)$, and an
  initial value with $O(b)$ bits. Either a word gives a loop
  on its first copy or the endpoint is at least $3^{b-o(b)}$.
  This asymptotic uses the classical Subspace Theorem.
* [Sparse carries](CARRIES.md) gives the more general recurrence
  result. The binary exponents on the forcing terms can be
  arbitrarily large, even relative to the window length.
* [Parity periods](PERIODS.md) treats a computable last possible
  exception, including starts whose outside radical is small.
  All effectivity assertions here assume the indicated external
  input. We give no practical numerical cutoff.
* [Polynomial precision](PRECISION.md) counts dyadic scales with
  unusually accurate polynomial predictions, by the quantitative
  Subspace Theorem. For a hypothetical exponentially escaping
  orbit with algebraic corrected height of degree d it gives a
  logarithmic improvement to the extra-halving bound of PR 233
  outside a set of dyadic scales of density zero. Locating the
  exceptions effectively uses an additional preprint assumption.
* [Joint cancellation](PLACES.md) is the arithmetic tool. Its
  last section gives a classical proof with outside prime
  multiplicities charged in full and ineffective constants.
* [One free summand](ONE_FREE.md) supplies the method for the
  stronger radical and computability assertions, conditional
  on Theorem A in the cited OpenAI preprint. We have not
  independently verified that preprint or its tensor comparison.
* [Short tangent vectors and the Subspace Theorem](../cycles/TANGENT.md)
  uses a separate theorem in that preprint. The proposed derivation
  computes rational exceptional subspaces, allows algebraic linear
  forms, and gives a truncated outside-prime charge with explicit
  multiplicities.

## Finite checks

[Blocks.lean](Blocks.lean) proves the cleared sum formula for any
list of repeated parity words with specified valid centers, and
the implication from a zero prefix to the first-copy return. It
does not construct the common denominator or formalize any
Diophantine input. Using the [same Lean environment](../probe/README.md)
as the shared-input checks, run

~~~sh
lean -DwarningAsError=true Blocks.lean
python -B check_periods.py
~~~

The two Lean theorems report only propext, Classical.choice and
Quot.sound. The [Python replay](check_periods.py) tested 5,748
decompositions with 13,634 prefixes, including 680 first-copy
returns and 2,316 repeated blocks. It also checked 82,400 odd
prefixes and 69,435 interruptions. These checks do not estimate
the constants in any asymptotic statement.
