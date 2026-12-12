# Local laws at a single odd count

**PROPOSED written arguments.** Use the shortcut Collatz map on
positive ordinary integers. The inputs, including the central
odd count and the reciprocal window, are those of
[SHORT_SUFFIX](../harmonic/SHORT_SUFFIX.md). We assume the
[Tao comparison](../harmonic/TAO.md) and component density
arguments in [CURRENT](../harmonic/CURRENT.md). These are research
results awaiting review. The Collatz conjecture remains open.

* [WORD_LOSS](WORD_LOSS.md) uses all words on **one central
  grade** and no later parity decisions. For each word ending
  above the standard pair sum the nonnegative difference of
  its input reciprocal and the reciprocal after the homogeneous
  correction. A vanishing lower limit would prove convergence.
  The note gives an additive sum-norm approximation on the
  entire terminal grid for the two measures separately.
* [ATOMS](ATOMS.md) detects escape by **one clipped square**
  on a central trit grid, including every address. Signed
  versions recover the joint list of two masses per escaping
  component. A separate maximum of ordinary reciprocal masses
  detects cycles alone. [Finite controls](check_loss.py)
  compare both stopped recursions, the two word calculations
  and the positive loss formula.
* [PEAK](PEAK.md) gives an escape criterion at **one peak on
  one trit grid**. For even n take grade $n/2$. Test terminal
  addresses between $\sqrt n$ and $\exp(\sqrt n/\log n)$ having
  no return within n steps. The maximum of the trit density at
  that grade divided by the address converges to a constant
  positive exactly in case of escape. The theorem also treats
  higher grades up to any diverging gap below $n\log_3 2$.
* [FIRST_HIT](FIRST_HIT.md) gives the underlying uniform
  Gaussian approximation for a first visit to any positive
  target y at date n and grade k. The parameter tending to
  infinity is $\log_3(y2^n3^{-k})$. The center uses the first
  visit from the least ancestor, even on a moving target.
  [Exact controls](check_first_hit.py) check both source
  recurrences and the subtraction of earlier visits on the
  trit grid.
* [TERMINALS](TERMINALS.md) gives a decomposition in sum norm
  on **all positive integer outputs at once**. One term is a much
  shorter run of the ordinary map from a reciprocal input law.
  The second is a sum of Gaussian-weighted path measures at
  component minima, including the standard pair. An intermediate
  formula with signed coefficients gives a quantitative error.
  For any modulus M with $\log M=o(\sqrt n)$ the first term
  has a universal limit law given by fair digits away from
  three and geometric gaps at three. The second retains all
  the possible bias of a counterexample.
* [Finite controls](check_terminals.py) compare the exact
  transport identity on all terminal atoms at once, retaining
  nonzero cutoff edges, and check the stationary residue law
  and one-step marked correction. Run with
  `python3 -B check_terminals.py` from this directory.
  They do not test any asymptotic assertion.
