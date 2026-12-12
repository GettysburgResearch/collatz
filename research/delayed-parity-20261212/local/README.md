# Local laws at a single odd count

**PROPOSED written arguments.** Use the shortcut Collatz map on
positive ordinary integers. The inputs, including the central
odd count and the reciprocal window, are those of
[SHORT_SUFFIX](../harmonic/SHORT_SUFFIX.md). We assume the
[Tao comparison](../harmonic/TAO.md) and component density
arguments in [CURRENT](../harmonic/CURRENT.md). These are research
results awaiting review. The Collatz conjecture remains open.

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
