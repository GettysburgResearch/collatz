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
