# Prime shifts, orbit series and the arithmetic tensor curve

**Explore · PROPOSED written proofs · 1 January 2027. Collatz remains open.**
This branch investigates the [OpenAI update of 31 December][update].
[Sources](Sources.md) separates direct applications of the preprints
from arguments suggested by them. The results below have no formal
certification or claim of priority.

Use the positive shortcut $T(x)=x/2$ for even $x$ and $(3x+1)/2$
for odd $x$. Fix one integer $x\ge1$ and put
$X_n=T^n(x)$, $e_n=X_n\bmod2$. A path with no repeated state
tends to infinity. We call this escape. A failure to reach 1
can also be entry into another cycle.

## Three results to check first

**1. The usual series has no continuation anywhere on its circle
if the orbit escapes.** Set
$$
        H_x(z)=\sum_{n\ge0}X_nz^n,\qquad
        p=\limsup_{n\to\infty}\frac{1}{n}\sum_{i<n}e_i.
$$
[Boundary B1](Boundary.md) gives the full natural boundary
$|z|=2\cdot3^{-p}$ even if the odd density never settles down.
On a repeating path the series is rational. The short argument
in §8 already excludes a linear differential equation on an
escape. [MovingPoles M1](MovingPoles.md) excludes even a
polynomial partial differential equation for the **all-start**
Berg–Meinardus series $\sum_{m,n\ge0} T^m(n)t^m u^n$.
It does this even if every start succeeds. These address the
two rationality questions at the [end of Bell–Lagarias][bell].
Neither argument assumes an OpenAI theorem.

**2. Even nonlinear differential equations distinguish repetition
when the entries are divided by factorials.** On an escape put
$$
       F_0(t)=\sum_{n\ge0}e_n\,t^n/n!,\qquad
       F_k(t)=\sum_{n\ge0}X_n^k\,t^n/n!\quad(k\ge1).
$$
[PrimePositions E7](PrimePositions.md) proposes that **all**
$D^aF_k$ for $a,k\ge0$ are algebraically independent, including
when the coefficients of the alleged relation can use arbitrary
ordinary integer series and complex constants. In particular
no equation over $\mathbb C(t)$ can mix the parity series, the
ordinary states in exponential generating functions and their
positive powers. Any eventual repetition gives linear equations
for every member. For just $F_1$, [Exponential E1](Exponential.md)
has a much shorter proof with an elementary option.

[Weighted L4](positivity/Weighted.md) extends E7 to all positive
integer factorial weights $1/(n!)^r$ simultaneously. It restricts
each prime comparison to fewer than $p$ rows, where the weighted
binomial identity still holds. The unweighted case $r=0$ for
positive integer powers remains a separate problem.
[Sampling](reciprocity/Sampling.md) treats the exponential series
for state powers observed on one fixed arithmetic progression of dates.

The same prime-shift idea gives a statement beyond Collatz.
[PolynomialGrowth E2](PolynomialGrowth.md) proposes that if
$a_n$ are polynomially bounded integers and $\sum a_n t^n/n!$
is differentially algebraic, then $\sum a_n t^n$ is rational
and $a_n$ is eventually quasipolynomial. This gives a special
case of [Pak–Yeliussizov's question][pak]. It uses a theorem
of Maynard. E7 does not require polynomial growth of the states.

**3. One actual least failure forces a signed imbalance.**
[Clock](positivity/Clock.md) answers the cumulative version of
the raw-clock question in [PR 267][raw]. For positive odd
launches $x$ take $B_n(x)$ to be the total number of divisions
by two in the first $n$ odd returns. At each $s$ sum
$((x\bmod3)-1)/x$ over odd $x<2^{s+1}$ with $B_n(x)=s$.
Let $D_n$ be the largest prefix sum through a cutoff at most
$1.6n$, allowing the empty sum. If $M$ is the least failure,
$$
        \liminf_{N\to\infty}N^{-1}\sum_{n<N}D_n>.002/M .
$$
If all inputs reach 1, $D_n\to0$. The proof uses a one-sided
walk estimate, a finite descent check and elementary trit
cancellation. The upper bound on these averages for actual
small starts remains open. This test also sees additional cycles.

## How the prime argument works

Differentiating a hypothetical equation $p$ times modulo $p$
kills the cross terms in the product rule. In divided powers,
that differentiation advances the time index by precisely $p$.
So one fixed linearized equation constrains the true trajectories
seen from prime dates. Several prime dates in a bounded interval
share almost all their parity history to the right. Their possible
outputs are polynomial in just the date offset and one initial
state. This forces a constant-coefficient recurrence for at least
one of the corresponding predictions. Combining many such primes
forces the actual parity word into boundedly many periodic pieces
on each late interval $[N,2N)$. [Octave](Octave.md) rules this
out on an escape using the classical Subspace Theorem.

For a detailed review of the strongest version use this order.

| Step | What to verify |
|---|---|
| [Recognition E6](Recognition.md) | The first disagreement of the selected linear forms must be a root of a fixed polynomial modulo the prime. Test the finite row spanning argument at the largest degree in the moving date. |
| [PrimePositions §§1–3](PrimePositions.md) | The linear forms have independent evaluated gradients. Lifts are in characteristic zero. The aligned dimension bound only uses fixed prefixes, including the terms with negative shifts. |
| [Shadows](reciprocity/Shadows.md) | A coefficient matrix minor smaller than the product of the primes forces a common algebraic state. Specialization at the actual date must be handled before deducing a polynomial identity. |
| [PrimePositions §§4–6](PrimePositions.md) | A comparison can be lost only a bounded number of times per periodic piece. The second group of primes uses the original recurrence. This is the main propagation step to audit. |
| [Octave](Octave.md) or [SparseEGF](positivity/SparseEGF.md) | The first is a short qualitative argument. The second uses the first-denominator lemma in [Joint](Joint.md) as an alternative to the Subspace Theorem. |

The prime-shift results do not supply an equation on a given
orbit. In particular the product $e_nX_n$ in the dynamics is
entrywise multiplication. The product of the corresponding
exponential series uses binomial convolution. Confusing the
two would give a false proof of Collatz.

## Direct uses of the new preprints

All statements using preprint theorems are conditional on their
explicit inputs. We have not certified the claimed reciprocity,
zero or period theorems.

* [Curves](Curves.md) takes the square of the multiplicative
  correction $1+1/(3x)$ as the $j$-invariant of an elliptic curve.
  The local parameter at three separates its geometric isogeny
  class for distinct inputs prime to three. Under VII and VIII,
  [Signs](Signs.md) obtains near-independent trace signs using a
  single prime on a growing list.
* [TimeAverage](TimeAverage.md) combines this with the proposed
  local limit laws of PR 237. For starts up to $X$, one random
  prime of size polynomial in $\log X$ suffices for a statistic
  of the endpoint residues at dates from $6\log_2X$ to
  $7\log_2 X$. Its limits distinguish universal success, escape
  without extra cycles and the presence of an extra cycle.
  Prime averaging retains the contribution from equal endpoints.
  We lack the upper estimate that would make it vanish.
* [Jets](Jets.md) uses XXIX to detect escaping components from
  coefficients of logarithmic derivatives of Euler products.
  [Quartic](positivity/Quartic.md) uses XX and a single-fold
  representation theorem to make the least failure determine
  the location of a natural boundary for a height zeta function.
  Its graph is constructed for the purpose. Smoothness does
  not imply the continuation that would prove convergence.
* [Twists](Twists.md) adds prime characters under extra hypotheses.
  [Powers](positivity/Powers.md) treats rational exponents without
  Schanuel and arbitrary real exponents and logs with that additional
  preprint assumption.

## Further results and dependencies

| Question | Notes |
|---|---|
| Which independent analytic checks survive averaging or restriction? | [EveryArc](EveryArc.md) gives Fourier energy on every open arc in high finite strings and cycles. [Slices](Slices.md) locates dyadic singularities of the all-start series for fixed time weight. [SmoothPowers](reciprocity/SmoothPowers.md) treats differential equations for ordinary positive powers in a restricted growth regime. |
| Can rational coefficients separate disjoint escapes? | [Reciprocal](Reciprocal.md) treats a single inverse power. [Joint](Joint.md) gives simultaneous independence of all inverse powers. [Components](Components.md) counts escaping components by the differential transcendence degree of rational-coefficient observables $(X_n^2+d)^{-k}$. [ComponentPowers](positivity/ComponentPowers.md) extends this to radicals. |
| Can one vary the exponent? | [Mellin](positivity/Mellin.md) treats the two-variable series with coefficients $X_n^{-s}$. [LargePowers](positivity/LargePowers.md) excludes equations of bounded complexity at sufficiently large integer exponents, even at fixed finite truncation for a given complexity. |
| Are there independent intermediate proofs for exponential series? | [Sieve](positivity/Sieve.md) supplies an elementary alternative for E1. [IntegralBase](IntegralBase.md) treats coefficient fields and finite complex alphabets. [Polynomial](reciprocity/Polynomial.md), [Lacunary](positivity/Lacunary.md) and [Moments](reciprocity/Moments.md) give separate approaches to polynomial observations and algebraic independence. |
| How much can the prime factorizations of different visits overlap? | [Dilation](Dilation.md), [Sparse](Sparse.md), [Overlap](Overlap.md), [Robust](Robust.md) and [Pencils](Pencils.md) lead to [Forecast](Forecast.md), which rules out prediction of a state’s prime exponents by real linear combinations on growing grids of future visits at a positive fraction of dates. [Rank](reciprocity/Rank.md) and [Spectrum](reciprocity/Spectrum.md) give additional constraints on multiplicative rank and cyclic Fourier support. |
| Can Fourier tests see fixed failures? | [Slice](reciprocity/Slice.md) constructs finite matrices whose ordered eigenvalues recover reciprocal squares of odd failed starts. [Towers](positivity/Towers.md), [Edge](positivity/Edge.md) and [Profile](positivity/Profile.md) treat marked trit cancellation, conditioning on the raw clock and the transition at the critical drift. |
| What carries over from earlier determinant and mixing work? | [Columns](reciprocity/Columns.md), [Aligned](reciprocity/Aligned.md) and [Rows](reciprocity/Rows.md) sharpen multiscale bounds. [Window](Window.md) combines them with PR 248 to approach the threshold for forgetting initial trits in total variation on most dyadic scales. These notes identify their earlier proof inputs. |

## Reproduce the finite checks

Run the following in this directory with Python 3.11 or newer,
NumPy, SymPy and a C++17 compiler. Use the CXX environment
variable to select a compiler if needed. The script uses a
temporary directory for its binary.

~~~sh
sh replay.sh
~~~

The scripts test finite identities, examples and the first-descent
floor used in Clock. This does not test a hypothetical escape.
Run the repository's separate integrity and regression command
from the checkout root.

~~~sh
python -X utf8 -B tools/validate.py --regressions
~~~

[update]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/history.md#december-31-2026
[bell]: https://www.impan.pl/shop/publication/transaction/download/product/82190#page=19
[pak]: https://www.math.ucla.edu/~pak/papers/ICM-paper9.pdf#page=8
[raw]: https://github.com/GettysburgResearch/collatz/blob/88472494c5b017a54eb5ae72f1de1162deead7ed/research/gln-collatz-20261229/geometry/Attempts.md
