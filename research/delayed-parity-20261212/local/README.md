# Local laws for parity words and terminal integers

**PROPOSED written arguments.** Use the shortcut Collatz map on
positive ordinary integers. The central odd count and the reciprocal
window are those of [SHORT_SUFFIX](../harmonic/SHORT_SUFFIX.md).
We also use ordinary uniform intervals without an odd count
condition. We assume the
[Tao comparison](../harmonic/TAO.md) and component density
arguments in [CURRENT](../harmonic/CURRENT.md). These are research
results awaiting review. The Collatz conjecture remains open.

* **[UNWEIGHTED](UNWEIGHTED.md)** is the simplest criterion
  here. Choose x uniformly in $1,\ldots,X$. Take the largest n
  with $4^n\le3^n X^2$. Test only whether $T^n x$ is odd.
  An upper bound of $1/2+o(1)$ on any unbounded sequence of X
  would imply convergence from every start. The proof gives
  a strict gap if any start fails. The exact threshold in an
  interval rearrangement uses the atomless correction law.
  [Finite controls](check_unweighted.py) check phase matching
  and finite exchanges of circle intervals.
* [GAP](GAP.md) bounds the lower limiting excess above $1/2$
  in that one-bit test by a positive constant times the 21st
  power of the failure density. A least failure m would force
  an excess $\gg 1/m^2$.
* [EARLIER](EARLIER.md) moves the test earlier by order
  $\sqrt{(\log X)\log\log X}$. Its comparison error is
  relative to a normal tail as small as any prescribed inverse
  power of n. A joint law covers growing suffixes and terminal
  congruences on the same sample.
* **[SEED_WINDOW](SEED_WINDOW.md)** gives a sharp normal
  transition for the fraction of all seed-word pairs
  yielding distinct outputs of exact denominator $2^n$,
  on the entire real line. At $\log(A/M)=\nu n+o(\sqrt n)$
  for M seeds through height A, the best fraction is
  $1/2+o(1)$ and a uniform subset attains it in probability.
* **[SPARSE_SEEDS](SPARSE_SEEDS.md)** gives matching upper
  and random-subset lower bounds when the number of
  selected seeds is exponentially smaller than the full
  interval. It sharpens the height cutoff for the portion
  of an ordinary simple path giving at most order
  $2^n/\sqrt n$ distinct dyadic outputs.
* **[ALL_SEEDS](ALL_SEEDS.md)** determines a sharp growth
  threshold for the union of exact-denominator affine outputs
  over all integer seeds through $e^{cn}$. Let $H(p_*)=p_*\log3$
  for binary entropy in nats and $c_*=\log2-p_*\log3$. Below
  this threshold the union size is asymptotic to
  $2^n/\sqrt{\pi n(1-c/c_*)}$. Above it the exponential
  rate gains $c-c_*$. At equality we have an upper bound
  $O(2^n/\sqrt{\log n})$ for this choice of seeds.
  [Checks](check_seeds.py) verify the tilted identity and
  the prefix and suffix argument.
* **[CORE](CORE.md)** identifies a decreasing family
  of sets of normalized Haar volume $1/\sqrt{\pi t}$
  asymptotically, carrying the entire stationary measure.
  It gives inverse moments and an almost sure $1/2$
  exponent of local density. [MEANDER](MEANDER.md)
  gives a Brownian meander process under normalized
  volume sampling on these sets, continued by stopped
  Brownian motion past the conditioning time.
* **[PROCESS](PROCESS.md)** gives a Bessel process limit
  for the local density of the stationary law at its
  own sample, divided by $2\sqrt n$. The effective time
  is $\min(m/\nu,2k)/n$ at real width $e^{-m}$ and trit
  depth k. The same limit holds for the mass per volume
  of arbitrary fixed subintervals and further trit cells
  after magnification. [BOXES](BOXES.md) gives the
  moment limits. The key computation in [BESSEL](BESSEL.md)
  launches binary trajectories at different dates with
  one shared endpoint and uses a two-particle kernel
  backward. [Finite tests](check_bessel.py) check those
  launch labels and a discrete interval duality.
* **[STATIONARY_ENTROPY](STATIONARY_ENTROPY.md)** proves
  entropy of order $\sqrt T$ for the normalized squared
  Fourier coefficients in either parity, including
  singly infinite windows and single central grades.
  Lists capturing all but a small fixed fraction have
  optimal size $2^{\Theta(\sqrt T)}$.
* **[MOVING_RESIDUES](MOVING_RESIDUES.md)** upgrades the
  residue law of LOCAL_ENERGY to total variation on any
  $o(T)$ binary digits where $T=\min(m,2\nu k)$. It also
  permits growing odd moduli, with an explicit tradeoff.
  A bounded-seed density approximates the stationary
  Fourier projection in relative second norm at the
  matching length. [Checks](check_moving.py) count
  coincidences in the covering spaces and verify the
  finite Fourier expansion.
* **[LOCAL_ENERGY](LOCAL_ENERGY.md)** identifies the weak
  limit of the normalized squared Fourier projection on
  the joint compact quotient. It is the original stationary
  law. On odd frequencies their squared weights recover
  exactly the dyadic probability of [MASS](../trace/MASS.md)
  in the limit, independently of every fixed modulus prime
  to six. [Controls](check_local_energy.py) check dyadic
  translations and the intercept pair count.
* **[CORNER](CORNER.md)** treats simultaneous ternary depth
  k and real aperture $e^m$. On either parity class of
  numerators the corresponding stationary squared Fourier
  mass is asymptotic to $2\sqrt{\min(m/\nu,2k)/\pi}$.
  Each cutoff controls the other beyond a transition
  of square-root scale.
* **[APERTURE](APERTURE.md)** gives the exact growth
  $2\sqrt{m/(\pi\nu)}$ of the stationary squared Fourier
  sum up to real frequency $e^m$ with all ternary depths
  included, in the half-integer normalization of that note.
  It gives the same constant for a single central grade
  and strong square-sum convergence on fixed real windows.
  [Finite checks](check_aperture.py) verify the short
  suffix cut, the folded spacing and the box multiplier.
* **[EDGE](EDGE.md)** resolves the terminal Fourier spectrum
  at the end of the arcsine range. Up to frequencies
  $3^{n/2+w\sqrt n}$ the squared mass is asymptotic to an
  explicit function of w times $n^{-1/4}$. The same law holds
  for the mean square of parity averages over random translates
  of the critical interval. [Finite checks](check_edge.py)
  verify the diagonal kernel and Fourier normalization.
* **[MELLIN](MELLIN.md)** takes all starts through
  $(4/3)^{n/2}3^d$ with $d=\lfloor n^{3/4}\rfloor$, giving
  output y weight $y^{-s}$ with $s\sim 8d/(n\log3)$ as
  specified there. An upper bound of $1/2+o(1)$ on the
  weighted odd fraction on any subsequence suffices. The
  relative normalization is exponentially small in $\sqrt n$.
* **[UPPER_TAIL](UPPER_TAIL.md)** gives a relative binomial
  estimate for positive deviations of $d=\lfloor n^\kappa\rfloor$
  with any fixed $1/2<\kappa<1$. For example take all starts
  up to $(4/3)^{n/2}3^{d/2}$ and count $q_n\ge n/2+d$.
  For shorter initial intervals, a positive sum over paths of
  length $O(d)$ from inputs with $O(d^2/n)$ bits gives the
  extra term. The log rate then detects maximal growth from
  those short inputs. [Finite checks](check_upper.py) verify
  the cut and fair normalization.
* [TRIANGLES](TRIANGLES.md) derives the
  [Weaver–Wren](https://rstation.ai/problems/collatz/papers/48/v2)
  quantitative version of
  Tao's white-point bound with error $O(\exp(-c\log^2 n))$,
  including a truncated version. It gives a short proof of the
  black triangle geometry and an argument with nested covers
  of the random exit coordinate after a long crossing.
  [Exact checks](check_triangles.py) reconstruct the triangles
  on finite rectangles and check sample cover intersections.
* [PROGRESSIONS](PROGRESSIONS.md) gives the dependence on
  the odd modulus in the law of an exact grade and endpoint
  on any one prescribed class. It includes a growing vector
  of additive gap marks. [Exact checks](check_progressions.py)
  cover the inverse formula and mixed conductors.
* [PREFIX](PREFIX.md) gives the one-bit criterion on every
  individual class of modulus up to a small power of the
  population size. This includes arbitrary prescribed initial
  parity words, with a date adjustment for their odd count.
* [FIVE](FIVE.md) uses uniform inputs from one through
  $2^m$, after $5m$ steps. A vanishing lower limit of the
  Cesàro frequency of the terminal residue **8 modulo 9**
  would suffice for convergence. The proof gives a sum-norm
  estimate for all terminal observations.
* [SAMPLING](SAMPLING.md) gives a single-scale version at
  $X=(4/3)^{n/2}$ with comparison value $11/63$, plus
  general interval laws permitting an arbitrary last block
  of $o(\sqrt n)$ parity bits.
* [RECORDS](RECORDS.md) replaces that one residue by a sparse
  subset of a growing trit grid with comparison value zero.
  One version uses all words of the central grade on a
  complete binary period, with reciprocal weights.
  [Finite controls](check_sampling.py) check the exact
  sampling identity on both intervals, the small constants
  and the projection of record dates to the trit lists.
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
