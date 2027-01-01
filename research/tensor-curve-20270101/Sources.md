# Reading the 31 December release against the Collatz problem

**Explore · source reading.** The starting revisions are
[openai/math at a2bbc6f](https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185)
and [Collatz at ab7a62c](https://github.com/GettysburgResearch/collatz/tree/ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a).
[The update](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/history.md#december-31-2026)
calls the series *The arithmetic tensor curve*, family 389. Its sources are
dated December 30. The papers are preprints at varying stages of verification.
This exploration does not certify their proofs. The labels **conditional**
and **inspiration** distinguish two ways of using the series.

## A concrete use of both reciprocity and the zero theorem

Our map is $T(2x)=x$, $T(2x+1)=3x+2$. On odd states write
$2^{a_i}x_{i+1}=3x_i+1$, with $x_{i+1}$ odd. After the first
such step every state is a unit at three. The real correction
$r_i=2^{a_i}x_{i+1}/(3x_i)$ is close to one on a high path.
Precisely the same quotient is large at three. Use $r_i^2$ as
an elliptic $j$-invariant. At three the Tate parameter has valuation
two and fixed leading unit. This separates all distinct states up
to geometric isogeny. A common prime can now test many states.

* [VI, §3](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VI/paper.tex#L1110-L1186)
  explains why the mean of a tensor trace should count trivial
  constituents after centering. That estimate allows constants
  depending on the entire fixed list. On an orbit even the curves
  in one pair may change with the observation time.
* [VIII, Theorem 18.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L5814-L5855)
  is the proposed input for the simultaneous tensor products,
  including compatibility at bad primes. [VII, Theorems 1.1 and 1.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.tex#L174-L211)
  put the zeros on the critical line and control Euler roots.
  The application has to track conductor, rank and all discarded primes.
  No identification of the Collatz map itself as a Hecke action is used.
* Compare [PR 237, Fields](https://github.com/GettysburgResearch/collatz/tree/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/fields).
  Random multiplicative characters test multiplicative relations.
  Here the observable is the point count of a curve assigned to an edge,
  without a second random choice of character. Geometric distinctness
  is required even for multiplicatively dependent states.

## Questions suggested by the proofs

The [reading guide](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex)
is useful for finding the steps at which information can disappear.

1. In II, independent placements remove the excess of the individual
   height over the squared norm of its common projection. In a forward
   average on a simple path every date can be different. Dividing the
   sum by the number of dates loses the entire diagonal energy of that
   path. Keeping its squared norm at the appropriate scale is essential.
2. In VII, a family of trace equations uses one common function, with
   a determinant identity at one place. A density at each date or a
   compatible sequence of binary residues cannot replace a single
   ordinary launch. Check the common integer before averaging the traces.
3. In XVIII, the motion of a zero and the projections of a particular
   point on its branches contain different information. For the
   dynamical application test the state vectors themselves. A repeated
   cycle and an escaping path can both have zero correlation with
   the state at one.
4. In XX, a single point count packages many spectral lines. The
   encoding is constructed with prior spectral data. Encoding
   convergence in the input coefficients would be circular here.
   Each curve above only needs one step of the ordinary dynamics.

The work in [PR 267](https://github.com/GettysburgResearch/collatz/tree/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229)
concerns a separate source, constantterm/gln. Its proposed Collatz
arguments have their own dependencies. A similar theorem name in
the two releases does not transfer a proof between them.

## What made it into the proofs

| Input or design choice | Where the argument uses it | What is still needed |
|---|---|---|
| VII and VIII on the tensor products in C2 | [Signs](Signs.md) controls correlations including repeated states. [TimeAverage](TimeAverage.md) combines this with the local limits of PR 237 to distinguish three possible fates by a single random prime. | A bound on the actual orbit sums that beats the diagonal contribution. |
| XXIX, Theorem 9.2, Theorem 131.1 and Corollary 131.2 | [Jets](Jets.md) takes a good Euler product for each state and uses its logarithmic derivative in the domain of absolute convergence. | The exact period identifications in the source are assumed. Any fixed finite list of primes loses the required independence. |
| XX, integral quartic graphs, and the earlier single-fold representation preprint | [Quartic](positivity/Quartic.md) encodes two finite witness counts. The positive-frequency kernel forces a natural boundary at a line determined by the least failed input. | Continuation does not follow merely from the graph being smooth or isomorphic to affine space. |
| I, the limiting loss, and VIII and XIX on positive tests and boundary terms | [Clock](positivity/Clock.md) uses loss of a monotone test at future minima. [Slice](reciprocity/Slice.md) recovers the ordered reciprocal squares of failed inputs from one side of a Fourier spectrum. | Bounds on the full signed test at fixed starts. Neither proof assumes an OpenAI theorem. |
| VII, separate slots of an alternating tensor | [Columns](reciprocity/Columns.md) and [Rows](reciprocity/Rows.md) control simultaneous determinant estimates in the arithmetic of PR 268. | Their quantitative consequences require the earlier estimates cited there. The qualitative conclusion in [Octave](Octave.md) has a separate proof. |
| One equation visible at many places | [Exponential](Exponential.md) uses the prime derivative in the divided power ring. [PrimePositions](PrimePositions.md) combines overlaps of many prime shifts with a finite-dimensional linearization. | These are independent arguments. No functor from ordinary Collatz trajectories to the objects of VII or VIII has been constructed. |

The earlier OpenAI Schanuel and abc sources used in
[Powers](positivity/Powers.md) and [Twists](Twists.md) are
separate from the December 31 update. The precise additional
hypotheses are stated at their uses. In particular the moving
binary-form estimate in Twists needs its own justification.

## Why the two different kinds of prime matter

In the elliptic tests the trajectory is held fixed while one
samples a large prime. The term that remains in a second moment
is the probability of encountering the same state twice in
the chosen experiment. An additional cancellation theorem about
primes alone cannot remove this term.

In the differential argument the prime also chooses the **date**.
The relation at the launch is differentiated $p$ times and then
reduced modulo $p$. The same equation controls the tail at date
$p$ at all sufficiently large primes. This makes the overlap of
two or more such tails meaningful without any conjecture about
random parities. It also explains the limitation: this second
argument needs an equation on an individual trajectory to start.
